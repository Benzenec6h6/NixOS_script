{
  config,
  pkgs,
  lib,
  vars,
  ...
}: let
  hostMonitors = {
    laptop = {
      output = "eDP-1";
      mode = "1920x1080";
      position = "0x0";
      scale = 1.0;
    };
    vm = {
      output = "Virtual-1";
      mode = "1280x720@60";
      position = "0x0";
      scale = 1.0;
    };
  };

  varsLua = pkgs.writeText "vars.lua" ''
    return ${lib.generators.toLua {} (vars
      // {
        monitor = hostMonitors.${vars.host};
      })}
  '';
in {
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    systemd = {
      enable = false;
      variables = ["--all"];
    };

    # ここで hyprland.lua を読み込ませる（これで警告が綺麗に消えます！）
    extraConfig = builtins.readFile ./hyprland.lua;
  };

  # 分割ファイル（vars と keybinds）のみ配置
  xdg.configFile = {
    "hypr/vars.lua".source = varsLua;
    "hypr/keybinds.lua".source = ./keybinds.lua;
    "hypr/keybinds.json".text = "[]";
  };
}
