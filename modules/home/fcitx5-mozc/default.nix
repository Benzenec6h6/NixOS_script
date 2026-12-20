{pkgs, ...}: {
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      addons = with pkgs; [
        kdePackages.fcitx5-configtool
        kdePackages.fcitx5-qt
        fcitx5-mozc-ut
        fcitx5-gtk
      ];
      waylandFrontend = true;

      # Home Manager 側では systemd.enable = true がデフォルト。
      # 内部でラップ済みの fcitx5-with-addons を使った fcitx5-daemon.service を作ってくれます。
      systemd.enable = true;

      # ~/.config/fcitx5/profile として書き出される
      settings.inputMethod = {
        GroupOrder."0" = "Default";
        "Groups/0" = {
          Name = "Default";
          "Default Layout" = "jp";
          DefaultIM = "mozc";
        };
        "Groups/0/Items/0".Name = "keyboard-jp";
        "Groups/0/Items/1".Name = "mozc";
      };
    };
  };

  # 【重要】起動経路を一本化する
  # systemd.enable = true を使う場合、DE/WM の XDG Autostart 側が
  # app-org.fcitx.Fcitx5@autostart.service を作って競合するのを防ぐ
  xdg.configFile."autostart/org.fcitx.Fcitx5.desktop".text = ''
    [Desktop Entry]
    Hidden=true
  '';

  home.packages = [
    (pkgs.runCommand "fcitx5-custom-icons" {} ''
      mkdir -p $out/share/icons/hicolor/scalable/status
      cp ${./input-keyboard-symbolic-svgrepo-com.svg} \
         $out/share/icons/hicolor/scalable/status/input-keyboard-symbolic.svg
      cp ${./mozc-svgrepo-com.svg} \
         $out/share/icons/hicolor/scalable/status/mozc.svg
    '')
  ];
}
