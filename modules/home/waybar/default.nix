{pkgs, ...}: {
  imports = [
    ./settings.nix
    ./style.nix
  ];

  programs.waybar = {
    enable = true;
    package = pkgs.waybar;
    systemd = {
      enable = true;
      # targets はデフォルトで [ config.wayland.systemd.target ] (graphical-session.target) になるので省略可
    };
  };

  # PipeWire が立ち上がってから起動するように依存関係だけマージする
  systemd.user.services.waybar = {
    Unit = {
      After = ["pipewire.service"];
      Wants = ["pipewire.service"];
    };
  };
}
