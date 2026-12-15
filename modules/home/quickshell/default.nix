{...}: {
  programs.quickshell = {
    enable = true;

    # 1. 使用する設定の選択
    # configs で指定したキー名を指定すると、起動時に --config my-shell が付与されます
    activeConfig = null;

    # 2. systemdによる自動起動
    systemd = {
      enable = true;
      # どのターゲットで起動するか（Hyprlandなら hyprland-session.target など）
      # デフォルトで config.wayland.systemd.target になっているので、
      # HMでHyprland等を使っていれば設定不要な場合が多いです。
    };
  };
  xdg.configFile."quickshell".source = ./.;
}
