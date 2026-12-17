pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Status for the FFXIV WARP tunnel (wgcf-generated WireGuard profile, run
// via wg-quick-warp.service). Reads interface state from sysfs and the
// unit state from systemd — neither needs CAP_NET_ADMIN, so no sudo. The
// toggle starts/stops the unit via polkit (see modules/system/networking.nix).
Singleton {
  id: root

  // "Connected" | "Connecting" | "Disconnected" | "Failed" | "Unknown"
  property string statusText: "Unknown"
  property bool busy: false

  property real bytesRx: 0
  property real bytesTx: 0

  readonly property bool connected: statusText === "Connected"
  readonly property bool transitioning: statusText === "Connecting"
  readonly property string icon: {
    if (transitioning) return "󰌙";
    return connected ? "󰦝" : "󰦞";
  }
  readonly property string shortLabel: {
    if (transitioning) return "connecting";
    return connected ? "warp on" : "warp off";
  }

  function _fmtBytes(n) {
    if (n < 1024) return n + " B";
    if (n < 1024 * 1024) return (n / 1024).toFixed(1) + " KB";
    if (n < 1024 * 1024 * 1024) return (n / 1048576).toFixed(1) + " MB";
    return (n / 1073741824).toFixed(2) + " GB";
  }
  readonly property string rxText: _fmtBytes(bytesRx)
  readonly property string txText: _fmtBytes(bytesTx)

  function toggle() {
    if (busy || transitioning) return;
    busy = true;
    // Polkit rule in modules/system/networking.nix permits bunny to manage
    // this unit without sudo.
    toggleProc.command = ["systemctl", connected ? "stop" : "start", "wg-quick-warp.service"];
    toggleProc.running = true;
  }

  function refresh() {
    unitProc.running = true;
    statsProc.running = true;
  }

  // systemctl is-active prints one of: active | inactive | activating |
  // deactivating | failed | unknown — plus a matching exit code. We use
  // stdout because the exit code is swallowed by Quickshell's Process.
  Process {
    id: unitProc
    running: true
    command: ["systemctl", "is-active", "wg-quick-warp.service"]
    stdout: StdioCollector {
      onStreamFinished: {
        const s = text.trim();
        if (s === "active")           root.statusText = "Connected";
        else if (s === "activating")  root.statusText = "Connecting";
        else if (s === "deactivating")root.statusText = "Connecting";
        else if (s === "failed")      root.statusText = "Failed";
        else                          root.statusText = "Disconnected";
      }
    }
  }

  // sysfs byte counters: unprivileged and updated by the kernel in real
  // time. `cat` is cheap enough at 3 s and keeps the service single-shot.
  Process {
    id: statsProc
    running: true
    command: ["sh", "-c",
      "cat /sys/class/net/warp/statistics/rx_bytes /sys/class/net/warp/statistics/tx_bytes 2>/dev/null || echo 0 0"]
    stdout: StdioCollector {
      onStreamFinished: {
        const parts = text.trim().split(/\s+/);
        const rx = parseInt(parts[0]);
        const tx = parseInt(parts[1]);
        root.bytesRx = isNaN(rx) ? 0 : rx;
        root.bytesTx = isNaN(tx) ? 0 : tx;
      }
    }
  }

  Process {
    id: toggleProc
    running: false
    onExited: {
      root.busy = false;
      settleTimer.restart();
    }
  }

  Timer {
    id: settleTimer
    interval: 400
    repeat: true
    property int ticks: 0
    onTriggered: {
      root.refresh();
      ticks += 1;
      if (ticks >= 6 && !root.transitioning) { ticks = 0; stop(); }
      if (ticks >= 12) { ticks = 0; stop(); }
    }
    onRunningChanged: if (!running) ticks = 0
  }

  // Background heartbeat so byte counters stay fresh and the card reflects
  // state changes (another terminal, another user, autostart at boot).
  Timer {
    interval: 3000
    running: true
    repeat: true
    onTriggered: root.refresh()
  }
}
