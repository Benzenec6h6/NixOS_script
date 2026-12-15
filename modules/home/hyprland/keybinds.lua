local M = {}

local function exec_uwsm(cmd)
  if string.find(cmd, "^uwsm app %-%-") then
    return hl.dsp.exec_cmd(cmd)
  end
  return hl.dsp.exec_cmd("uwsm app -- " .. cmd)
end

function M.setup(vars)
  local terminal = vars.user.terminal

  -- 1. アプリ起動・システム操作
  local binds = {
    { mod = "SUPER",         key = "Return", dsp = exec_uwsm(terminal) },
    { mod = "SUPER",         key = "B",      dsp = exec_uwsm("zen") },
    { mod = "SUPER",         key = "Q",      dsp = hl.dsp.window.close() },
    { mod = "SUPER",         key = "P",      dsp = exec_uwsm("wlogout -p layer-shell") },
    { mod = "SUPER",         key = "E",      dsp = exec_uwsm("thunar") },
    { mod = "SUPER + SHIFT", key = "F",      dsp = hl.dsp.window.fullscreen({ mode = 0 }) },
    { mod = "SUPER + CTRL",  key = "F",      dsp = hl.dsp.window.fullscreen({ mode = 1 }) },
    { mod = "SUPER",         key = "V",      dsp = hl.dsp.window.float({ action = "toggle" }) },
    { mod = "SUPER + ALT",   key = "SPACE",  dsp = hl.dsp.exec_cmd("hyprctl dispatch workspaceopt allfloat") },
    { mod = "SUPER + SHIFT", key = "Return", dsp = exec_uwsm("drop-terminal " .. terminal) },
    { mod = "SUPER + CTRL + ALT", key = "B", dsp = hl.dsp.exec_cmd("pkill -SIGUSR1 waybar") },
    { mod = "SUPER",         key = "H",      dsp = exec_uwsm("keybind-menu") },
    { mod = "SUPER",         key = "D",      dsp = exec_uwsm("rofi -show drun") },
    { mod = "SUPER",         key = "A",      dsp = hl.dsp.global("quickshell:overviewToggle") },
    { mod = "",              key = "Print",  dsp = exec_uwsm("screenshot --area") },
    { mod = "",              key = "XF86Calculator", dsp = exec_uwsm("qalculate-gtk") },
    { mod = "SUPER + CTRL",  key = "right",  dsp = hl.dsp.focus({ workspace = "e+1" }) },
    { mod = "SUPER + CTRL",  key = "left",   dsp = hl.dsp.focus({ workspace = "e-1" }) },
    { mod = "SUPER + SHIFT", key = "SPACE",  dsp = hl.dsp.window.move({ workspace = "special" }) },
    { mod = "SUPER",         key = "SPACE",  dsp = hl.dsp.workspace.toggle_special() },
  }

  for _, b in ipairs(binds) do
    local combo = (b.mod ~= "") and (b.mod .. " + " .. b.key) or b.key
    hl.bind(combo, b.dsp)
  end

  -- 2. 方向キー（フォーカス移動 & ウィンドウ入れ替え）
  local directions = { left = "l", right = "r", up = "u", down = "d" }
  for key, dir in pairs(directions) do
    hl.bind("SUPER + " .. key, hl.dsp.focus({ direction = dir }))
    hl.bind("SUPER + ALT + " .. key, hl.dsp.window.swap({ direction = dir }))
  end

  -- 3. ワークスペース 1〜10
  for i = 1, 10 do
    local key = (i == 10) and "0" or tostring(i)
    local ws = tostring(i)
    hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = ws }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = ws }))
  end

  -- 4. 音量・輝度・メディアキー（locked = true）
  local locked_binds = {
    { mod = "",      key = "XF86AudioRaiseVolume", cmd = "volume --inc" },
    { mod = "",      key = "XF86AudioLowerVolume", cmd = "volume --dec" },
    { mod = "SHIFT", key = "XF86AudioRaiseVolume", cmd = "volume --inc-fine" },
    { mod = "SHIFT", key = "XF86AudioLowerVolume", cmd = "volume --dec-fine" },
    { mod = "",      key = "XF86MonBrightnessDown", cmd = "brightness --dec" },
    { mod = "",      key = "XF86MonBrightnessUp",   cmd = "brightness --inc" },
    { mod = "SHIFT", key = "XF86MonBrightnessDown", cmd = "brightness --dec-fine" },
    { mod = "SHIFT", key = "XF86MonBrightnessUp",   cmd = "brightness --inc-fine" },
    { mod = "",      key = "XF86AudioMute", cmd = "volume --toggle" },
    { mod = "",      key = "XF86AudioPlay", cmd = "playerctl play-pause" },
    { mod = "",      key = "XF86AudioPause", cmd = "playerctl play-pause" },
    { mod = "",      key = "XF86AudioNext", cmd = "playerctl next" },
    { mod = "",      key = "XF86AudioPrev", cmd = "playerctl previous" },
  }

  for _, b in ipairs(locked_binds) do
    local combo = (b.mod ~= "") and (b.mod .. " + " .. b.key) or b.key
    hl.bind(combo, exec_uwsm(b.cmd), { locked = true })
  end

  -- 5. TTY切り替え (chvt)
  for tty = 3, 9 do
    hl.bind("CTRL + ALT + F" .. tty, hl.dsp.exec_raw("sudo chvt " .. tty), { locked = true })
  end
end

return M
