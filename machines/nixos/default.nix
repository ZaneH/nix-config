{
  modules,
  host,
  home-manager,
  plasma-manager,
  hex,
  username,
  ...
}:

{
  imports = [
    modules.universal
    modules.linux
    modules.appimage
    modules.desktop
    modules.fonts
    modules.nvidiaPassthrough
    modules.virtualisation
    modules.networkDrives
    modules.tailscale
    modules.sops
    modules.gaming
    modules.flatpak
    modules.backup
    modules.gpuScreenRecorder
    modules.printers
    modules.printing3d
    modules.openVpn
    modules.amdProfiling
    modules.calibreWeb
    modules.colorProfiles
    home-manager.nixosModules.home-manager
    ./hardware-configuration.nix
    ../../users/me.nix
    /home/${username}/.config/nix/private.nix
  ];

  networking.hostName = host;

  # Add plasma-manager to home-manager sharedModules for this machine
  home-manager.sharedModules = [
    plasma-manager.homeModules.plasma-manager
    modules.aiTools
    hex.homeManagerModules.hex
    ../../modules/hex.nix
  ];

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  #programs.amdProfiling.enable = true;
  #programs.amdProfiling.enableUprof = true;

  system.stateVersion = "25.05";
}
