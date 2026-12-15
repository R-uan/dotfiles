pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire

// Audio state for the shell, backed by Quickshell's native PipeWire binding
// rather than shelling out to pactl, so everything here is live and writable.
// Port/route switching is the one exception: Quickshell exposes Nodes but not
// the underlying Device's output routes, so for that we shell out to pw-cli.
Singleton {
  id: root

  readonly property bool ready: Pipewire.ready

  // ── Default devices ───────────────────────────────────────────────
  readonly property PwNode sink: Pipewire.defaultAudioSink
  readonly property PwNode source: Pipewire.defaultAudioSource

  // Volume is exposed as 0-100 so no caller has to deal in floats.
  readonly property int  volume:    sink && sink.audio ? Math.round(sink.audio.volume * 100) : 0
  readonly property bool muted:     sink && sink.audio ? sink.audio.muted : true
  readonly property int  micVolume: source && source.audio ? Math.round(source.audio.volume * 100) : 0
  readonly property bool micMuted:  source && source.audio ? source.audio.muted : true

  readonly property string sinkName:   nodeLabel(sink)
  readonly property string sourceName: nodeLabel(source)

  // ── Device and stream lists ───────────────────────────────────────
  // node.type is a bitmask: Audio=1, Video=2, Stream=4, Source=8, Sink=16.
  // Masking on Audio is what keeps V4L2 webcams out of the input list.
  readonly property var sinks: (Pipewire.nodes.values || []).filter(n =>
    n && n.isSink && !n.isStream && (n.type & PwNodeType.Audio))
  readonly property var sources: (Pipewire.nodes.values || []).filter(n =>
    n && !n.isSink && !n.isStream && (n.type & PwNodeType.Audio))
  readonly property var streams: (Pipewire.nodes.values || []).filter(n =>
    n && n.isStream && n.isSink && (n.type & PwNodeType.Audio))

  // PipeWire only publishes live volume/mute data for nodes that something is
  // holding open, so bind every node the UI is able to show.
  PwObjectTracker {
    objects: root.sinks.concat(root.sources, root.streams)
  }

  readonly property string icon: {
    if (!sink || muted || volume <= 0) return "󰝟";
    if (volume < 34) return "󰕿";
    if (volume < 67) return "󰖀";
    return "󰕾";
  }

  readonly property string micIcon: micMuted ? "󰍭" : "󰍬"

  function nodeLabel(node) {
    if (!node) return "None";
    if (node.isStream) {
      const app = node.properties ? node.properties["application.name"] : "";
      return app || node.name || "Unknown";
    }
    return node.nickname || node.description || node.name || "Unknown";
  }

  // Rough device class from the node name — PipeWire keeps the form factor on
  // the device object, not on the node we get handed here.
  function nodeIcon(node) {
    if (!node) return "󰓃";
    const n = (node.name || "").toLowerCase();
    if (n.includes("bluez") || n.includes("headset") || n.includes("headphone"))
      return "󰋋";
    if (n.includes("hdmi") || n.includes("displayport"))
      return "󰍹";
    return "󰓃";
  }

  // ── Mutations ─────────────────────────────────────────────────────
  function _applyVolume(node, pct) {
    if (!node || !node.audio) return;
    node.audio.volume = Math.max(0, Math.min(1, pct / 100));
  }

  function setVolume(pct)             { _applyVolume(root.sink, pct); }
  function setMicVolume(pct)          { _applyVolume(root.source, pct); }
  function setStreamVolume(node, pct) { _applyVolume(node, pct); }

  // Turning the volume up while muted should be audible — matches what every
  // other desktop does with media keys and scroll wheels.
  function stepVolume(delta) {
    if (!root.sink || !root.sink.audio) return;
    if (delta > 0 && root.sink.audio.muted) root.sink.audio.muted = false;
    setVolume(root.volume + delta);
  }

  function toggleMute() {
    if (root.sink && root.sink.audio) root.sink.audio.muted = !root.sink.audio.muted;
  }
  function toggleMicMute() {
    if (root.source && root.source.audio) root.source.audio.muted = !root.source.audio.muted;
  }
  function toggleStreamMute(node) {
    if (node && node.audio) node.audio.muted = !node.audio.muted;
  }

  function setSink(node)   { if (node) Pipewire.preferredDefaultAudioSink = node; }
  function setSource(node) { if (node) Pipewire.preferredDefaultAudioSource = node; }

  // ── Output port routing ───────────────────────────────────────────
  // ALC897-style codecs expose a single stereo sink but several output ports
  // on the Device object (front Headphones vs rear Line Out). Switching
  // between them is a route change on the Device, not a node swap, and the
  // Quickshell PipeWire binding does not expose Device routes — so we read
  // and write them with pw-dump / pw-cli.
  //
  // Each entry: { index, name, description, device, active }.
  property var sinkPorts: []

  readonly property int _sinkDeviceId: {
    const p = sink && sink.properties;
    if (!p) return -1;
    const id = parseInt(p["device.id"]);
    return isNaN(id) ? -1 : id;
  }

  function portIcon(port) {
    const n = (port && port.name || "").toLowerCase();
    if (n.includes("headphone") || n.includes("headset")) return "󰋋";
    if (n.includes("hdmi") || n.includes("displayport"))  return "󰍹";
    if (n.includes("speaker") || n.includes("lineout"))   return "󰓃";
    return "󰓃";
  }

  function refreshPorts() {
    if (_sinkDeviceId < 0) { sinkPorts = []; return; }
    portDumpProc.command = ["pw-dump", String(_sinkDeviceId)];
    portDumpProc.running = true;
  }

  function setSinkPort(port) {
    if (!port || _sinkDeviceId < 0) return;
    portSetProc.command = ["pw-cli", "set-param", String(_sinkDeviceId), "Route",
      `{ index: ${port.index}, device: ${port.device}, save: true }`];
    portSetProc.running = true;
  }

  onReadyChanged: if (ready) refreshPorts()
  on_SinkDeviceIdChanged: refreshPorts()

  Process {
    id: portDumpProc
    stdout: StdioCollector {
      onStreamFinished: {
        let list = [];
        try {
          const data = JSON.parse(text);
          // pw-dump <id> may return several objects (the device plus related
          // ports), in any order, so pick the Device explicitly instead of
          // trusting data[0].
          const entry = Array.isArray(data)
            ? data.find(o => o && o.type === "PipeWire:Interface:Device")
            : data;
          const params = entry && entry.info && entry.info.params;
          const activeByDev = {};
          (params && params.Route || []).forEach(r => {
            if (r && r.direction === "Output" && r.device !== undefined)
              activeByDev[r.device] = r.index;
          });
          list = (params && params.EnumRoute || [])
            .filter(r => r && r.direction === "Output" && r.available !== "no")
            .map(r => {
              const dev = (r.devices && r.devices.length > 0) ? r.devices[0] : 0;
              return {
                index: r.index,
                name: r.name || "",
                description: r.description || r.name || "Output",
                device: dev,
                active: activeByDev[dev] === r.index,
              };
            });
        } catch (e) {
          list = [];
        }
        root.sinkPorts = list;
      }
    }
  }

  Process {
    id: portSetProc
    onExited: portSettleTimer.restart()
  }

  // pw-cli returns before the daemon has published the new active Route, so
  // give it a beat before re-reading or the UI flips back to the old port.
  Timer {
    id: portSettleTimer
    interval: 200
    onTriggered: root.refreshPorts()
  }

  // External port changes (pavucontrol, a plug event) aren't pushed to us, so
  // keep a slow heartbeat so the UI eventually catches up.
  Timer {
    interval: 5000
    running: root.ready && root._sinkDeviceId >= 0
    repeat: true
    onTriggered: root.refreshPorts()
  }
}
