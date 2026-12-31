{ pkgs, lib, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ./audio.nix
    ./bluetooth.nix
    ./boot.nix
    ./fonts.nix
    ./locale.nix
    ./network.nix
    ./niri.nix
    ./power.nix
  ];

  security.sudo.wheelNeedsPassword = true;
  users.users.timo = {
    isNormalUser = true;
    description = "Tim";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.fish;
    packages = with pkgs; [
      adwaita-icon-theme
      alacritty
      bacon
      cargo-tarpaulin
      colima
      devenv
      docker
      docker-buildx
      docker-compose
      dockerfile-language-server
      dust
      eza
      fastfetch
      fzf
      gcc
      gh
      gitui
      gleam
      gnome-system-monitor
      google-chrome
      helix
      jq
      nautilus
      nil
      noctalia
      prek
      ripgrep
      starship
      stow
      typst
      tinymist
      unzip
      usage
      uv
      wl-clipboard
      xwayland-satellite
      zellij
      zip
    ];
  };

  programs.bat.enable = true;
  programs.fish = {
    enable = true;
    shellAliases = lib.mkForce { };
  };
  programs.git.enable = true;
  programs.steam.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
