{
  pkgs,
  lib,
  vars,
  ...
}: {
  system.autoUpgrade = {
    enable = true;
    flake = "github:Benzenec6h6/NixOS_script";
    dates = "daily";
    persistent = true;
    randomizedDelaySec = "20min";
    upgrade = false;
    flags = [
      "--no-write-lock-file"
    ];
  };

  systemd.services.nixos-upgrade = {
    # path を直接指定することで、全スクリプト（pre/post）で利用可能になります
    path = with pkgs; [
      nix
      gawk
      coreutils
      libnotify
      sudo
      systemd
    ];

    # アップグレード前の世代番号を記録
    preStart = lib.mkAfter ''
      # パスをフルパスで指定するか、上記の 'path' 設定に頼る
      nix-env -p /nix/var/nix/profiles/system --list-generations \
        | ${pkgs.coreutils}/bin/tail -n 1 \
        | ${pkgs.gawk}/bin/awk '{print $1}' \
        > /run/nixos-upgrade-before-gen
    '';

    postStop = lib.mkAfter ''
      BEFORE_GEN=$(cat /run/nixos-upgrade-before-gen 2>/dev/null || echo "0")
      rm -f /run/nixos-upgrade-before-gen

      TARGET_USER="${vars.user.name}"
      USER_ID=$(id -u "$TARGET_USER")

      notify() {
        local urgency="$1"
        local title="$2"
        local body="$3"
        systemd-run \
          --uid="$USER_ID" \
          --setenv="DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$USER_ID/bus" \
          --setenv="DISPLAY=:0" \
          -- \
          notify-send \
            --urgency="$urgency" \
            --icon=system-software-update \
            "$title" \
            "$body" \
          || echo "Failed to send desktop notification." >&2
      }

      if [ "$SERVICE_RESULT" != "success" ]; then
        echo "Upgrade did not succeed (result: $SERVICE_RESULT)." >&2
        notify critical "System Upgrade Failed" "Result: $SERVICE_RESULT (check: journalctl -u nixos-upgrade)"
        exit 0
      fi

      AFTER_GEN=$(nix-env -p /nix/var/nix/profiles/system --list-generations | tail -n 1 | awk '{print $1}')

      if [ "$BEFORE_GEN" = "$AFTER_GEN" ]; then
        echo "No new generation (still at $BEFORE_GEN). Skipping notification."
        exit 0
      fi

      notify normal "System Upgrade Complete" "System updated to Generation $AFTER_GEN."
    '';
  };
}
