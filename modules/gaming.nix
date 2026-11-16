{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      # For AMD + DaVinci Resove
      rocmPackages.clr.icd
    ];
  };

  programs.steam.enable = true;
  programs.steam.gamescopeSession.enable = true;
  # Remote Play
  programs.steam.remotePlay.openFirewall = true;
  services.xserver.enableTCP = true;

  services.xserver.videoDrivers = [ "amdgpu" ];
  programs.gamemode.enable = true;
  environment.systemPackages = with pkgs; [
    protonup-ng
    r2modman
    moonlight-qt
  ];
}
