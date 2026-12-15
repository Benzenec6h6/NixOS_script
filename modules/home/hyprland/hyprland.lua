package.path = os.getenv("HOME") .. "/.config/hypr/?.lua;"
            .. os.getenv("HOME") .. "/.config/hypr/?/init.lua;"
            .. package.path

local vars = require("vars")
local keybinds = require("keybinds")

-- 1. モニター設定
hl.monitor({
  output = vars.monitor.output,
  mode = vars.monitor.mode,
  position = vars.monitor.position,
  scale = vars.monitor.scale,
})

-- 2. 一般・装飾・入力設定
hl.config({
  input = {
    kb_layout = vars.locale.kbLayout,
    kb_variant = "",
    kb_model = "",
    kb_options = "ctrl:nocaps",
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
      natural_scroll = true,
      scroll_factor = 1.0,
    },
  },
  general = {
    gaps_in = 5,
    gaps_out = 5,
    border_size = 2,
  },
  decoration = {
    rounding = 10,
    blur = {
      enabled = true,
      size = 8,
      passes = 2,
    },
  },
})

-- 3. ウィンドウルール
hl.window_rule({
  match = { class = "^(Alacritty|kitty|kitty-dropterm|ghostty|ghostty-dropterm)$" },
  tag = "+terminal",
})

hl.window_rule({
  match = { class = "^(.*[Cc]alc.*|speedcrunch)$" },
  float = true,
  size = { 400, 600 },
  center = true,
})

hl.window_rule({
  match = { class = "^(mpv-wallpaper)$" },
  float = true,
  fullscreen = true,
  no_focus = true,
  no_initial_focus = true,
  no_blur = true,
  opacity = "1.0 1.0",
})

-- 4. キーバインド適用
keybinds.setup(vars)
