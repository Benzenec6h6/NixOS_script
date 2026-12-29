{...}: {
  programs.nh = {
    enable = true;
    flake = "/home/teto/Documents/nixproject/nixos_parts/NixOS_script";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 7d --keep 5 --no-direnv";
    };
  };
}
