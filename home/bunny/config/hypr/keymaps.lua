local globals = require "globals".programs
local mainMod = "SUPER"

-- Screenshots
hl.bind("CTRL + SHIFT + Print", hl.dsp.exec_cmd "hyprshot --freeze -m region --clipboard-only", { locked = true })
hl.bind("Print", hl.dsp.exec_cmd "hyprshot -m active -m output --clipboard-only", { locked = true })

-- Apps
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(globals.fileManager))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(globals.terminal))
-- Launcher: quickshell's (prefix modes: / actions · = maths · : emoji ·
-- ; clipboard · $ shell · ? web), rofi when quickshell isn't running.
-- Super+= and Super+. open it straight into maths and emoji.
local qsLauncher = "qs -p ~/.config/quickshell ipc call launcher "
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(qsLauncher .. "toggle || " .. globals.appLauncher))
hl.bind(mainMod .. " + equal", hl.dsp.exec_cmd(qsLauncher .. [[openWith "=" || rofi -show calc -modes calc -display-calc "]] .. "\u{F00EC}" .. [[ " -no-show-match -no-sort -eh 1 -calc-command "printf '%s' '{result}' | wl-copy"]]))
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd(qsLauncher .. [[openWith ":" || rofi -show emoji -modes emoji -eh 1]]))

-- Media keys, routed through quickshell so its OSD shows the change
local qsIpc = "qs -p ~/.config/quickshell ipc call "
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(qsIpc .. "audio up"), { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(qsIpc .. "audio down"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(qsIpc .. "audio mute"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(qsIpc .. "media playPause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(qsIpc .. "media next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(qsIpc .. "media previous"), { locked = true })

-- Toggle Cloudflare WARP (OSD shows the resulting state)
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(qsIpc .. "warp toggle"))

-- Clipboard history and screen recording (quickshell panels)
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd(qsIpc .. "clipboard toggle"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd(qsIpc .. "recorder region"))
hl.bind(mainMod .. " + ALT + R", hl.dsp.exec_cmd(qsIpc .. "recorder screen"))
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd(qsIpc .. "overview toggle"))

-- Session screen and lock (hyprlock if quickshell isn't running)
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd(qsIpc .. "session toggle"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(qsIpc .. "lock lock || hyprlock"))

-- Window management
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + J", hl.dsp.layout "togglesplit")
hl.bind(mainMod .. " + V", hl.dsp.window.float { action = "toggle" })
hl.bind(mainMod .. " + P", hl.dsp.window.pin { action = "set" })

-- Move focus (WASD)
hl.bind(mainMod .. " + A", hl.dsp.focus { direction = "left" })
hl.bind(mainMod .. " + D", hl.dsp.focus { direction = "right" })
hl.bind(mainMod .. " + W", hl.dsp.focus { direction = "up" })
hl.bind(mainMod .. " + S", hl.dsp.focus { direction = "down" })

-- Move windows (arrow keys)
hl.bind(mainMod .. " + left", hl.dsp.window.move { direction = "left" })
hl.bind(mainMod .. " + right", hl.dsp.window.move { direction = "right" })
hl.bind(mainMod .. " + up", hl.dsp.window.move { direction = "up" })
hl.bind(mainMod .. " + down", hl.dsp.window.move { direction = "down" })

-- Switch / move to workspaces
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus { workspace = i })
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move { workspace = i })
end

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus { workspace = "e+1" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus { workspace = "e-1" })

-- Move/resize with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Lid switch
hl.bind("switch:Lid Switch", hl.dsp.exec_cmd "", { locked = true })
hl.bind(mainMod .. " + KP_END", hl.dsp.exec_cmd "pkill quickshell && hyprctl dispatch \"hl.dsp.exec_raw('quickshell')\"")
hl.bind(mainMod .. " + KP_Down", hl.dsp.exec_cmd "setxkbmap -layout br")
