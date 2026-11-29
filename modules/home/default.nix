{ flake, pkgs, ... }:
let
  inherit (flake) inputs;
in

{
  imports = [
    inputs.nix-index-database.homeModules.nix-index
    ./fish
    ./git
    ./jujutsu
    ./sops
    ./ssh
    ./direnv
    ./nvim
    ./rclone
    ./bacon
    ./ripgrep
  ];

  home.packages = with pkgs; [
    bashInteractive
    xz
    bat
    repgrep
    fzf
    file
    fd
    which
    tree
    gnused
    gnutar
    gawk
    jq
    zstd
    gnupg
    nix-output-monitor
    iotop
    iftop
    strace
    lsof
    sysstat
    lm_sensors
    ethtool
    pciutils
    usbutils
    just
    bottom
    fastfetch
    dasel
    bitwarden-cli
    age
    sqlite
    distrobox
    sops
    python3
    claude
  ];

  programs = {
    home-manager.enable = true;
    nix-index-database.comma.enable = true;
  };
}
