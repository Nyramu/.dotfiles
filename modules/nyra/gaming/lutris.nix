{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.modules.homeManager = {
    gaming.imports = [ self.modules.homeManager.lutris ];

    lutris =
      {
        osConfig,
        config,
        pkgs,
        host,
        ...
      }:

      let
        cfg = config.nyra.gaming.lutris;
        cemu = config.nyra.gaming.cemu;
        steam = osConfig.programs.steam;
        proton = inputs.chaotic.packages.${host.system}.proton-ge-bin_edge or pkgs.proton-ge-bin;
      in
      {
        options.nyra.gaming.lutris = {
          enable = lib.mkEnableOption "Lutris";
        };

        config = lib.mkIf (cfg.enable) {
          programs.lutris = {
            enable = true;
            steamPackage = lib.optional (steam.enable) steam.package;
            protonPackages = [ proton ];
            winePackages = [ pkgs.wineWow64Packages.full ];
            extraPackages = with pkgs; [
              winetricks
              gamemode
              umu-launcher
            ];
            runners = {
              cemu.package = lib.optional (cemu.enable) cemu.package;
            };
          };
        };
      };
  };
}
