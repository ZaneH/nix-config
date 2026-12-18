{ pkgs, ... }:
{
  environment.systemPackages = [
    # Backport nixpkgs#557126: avoid a static C++ runtime conflicting with the Bambu plugin.
    (pkgs.orca-slicer.overrideAttrs (old: {
      buildInputs = pkgs.lib.remove pkgs.gcc-unwrapped old.buildInputs;
    }))
  ];
}
