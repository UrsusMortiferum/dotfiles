{
  config,
  pkgs,
  lib,
  inputs,
  outputs,
  hostName,
  ...
}:
{
  imports = [
    ./modules/features/locale.nix
    ./modules/features/nh.nix
    ./modules/features/nix.nix
    ./modules/hosts/default.nix
    ./modules/features/gaming.nix
    ./modules/features/emacs.nix
    ./modules/features/secret-service.nix
    ./modules/features/vpn.nix
    ./modules/features/desktop/hyprland.nix
    ./modules/features/desktop/greeter.nix
    ./modules/features/desktop/shell.nix
  ];

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = hostName;

  # Enable networking
  networking.networkmanager.enable = true;

  environment.systemPackages = with pkgs; [
    wget
    curl
    ghostty
    wl-clipboard
    wl-screenrec
    docker-compose
    quickshell
    clang
    signal-desktop
    lazygit
    ripgrep
    fd
    fzf
    rustup
    nixfmt
    pavucontrol
    tree
    discord
    bootdev-cli
    hyprpaper
    brightnessctl # for gpd brightness adjustment
    quickemu
    bat
    obsidian
    # screenshots
    grim
    slurp
    swappy
    pcmanfm
    awscli2
    kubectl
    minikube
    mpv
    fuzzel
    vivaldi
  ];

  fonts.packages = with pkgs; [
    nerd-fonts._0xproto
    font-awesome
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  programs.nano.enable = false;

  # List services that you want to enable:
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.udev.enable = true;

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  programs.ssh.startAgent = true;

  services.dbus = {
    enable = true;
    packages = [ pkgs.dunst ];
  };

  # TODO: Consider moving to gaming.nix/hardware.nix
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      mesa
    ];
    extraPackages32 = with pkgs; [
      driversi686Linux.mesa
    ];
  };
  hardware.enableRedistributableFirmware = true;
  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
    flags = [ "--cmd cd" ];
  };

  virtualisation.docker = {
    enable = true;
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
    autoPrune.enable = true;
  };
}
