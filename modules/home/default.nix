{
  vars,
  lib,
  ...
}: {
  imports =
    [
      ./fastfetch
      ./fcitx5-mozc
      ./hyprland
      ./mpv
      ./neovim
      ./rofi
      ./quickshell
      ./scripts
      ./starship
      ./waybar
      #./waybar/waybar-JaKooLit.nix
      ./wlogout
      ./apps.nix
      ./audio.nix
      #./brave.nix
      ./cava.nix
      ./cli-tools.nix
      #./firefox.nix
      ./fonts.nix
      ./gh.nix
      ./git.nix
      ./hypridle.nix
      ./impermanence.nix
      ./keepassxc.nix
      #./ladybird.nix
      ./lazygit.nix
      #./niri.nix
      #./qutebrowser.nix
      ./rclone.nix
      ./stylix.nix
      ./swaync.nix
      #./themes.nix
      ./xdg.nix
      ./yazi.nix
      #./zellij.nix
      ./zsh.nix
    ]
    ++ (lib.optionals (vars.user.terminal == "kitty") [./kitty.nix])
    ++ (lib.optionals (vars.user.terminal == "ghostty") [./ghostty.nix])
    ++ (lib.optionals (vars.user.terminal == "foot") [./foot.nix])
    ++ (lib.optionals (vars.host == "laptop") [./ollama.nix]);

  programs.home-manager.enable = true;

  home.file.".config/hypr/hyprlock".source = ./hyprlock;
}
