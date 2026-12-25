{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.modules.homeManager = {
    gaming.imports = [ self.modules.homeManager.steam ];

    steam =
      { config, ... }:

      let
        cfg = config.nyra.gaming.steam;
      in
      {
        options.nyra.gaming.steam = {
          enable = lib.mkEnableOption "Steam";
        };

        config = lib.mkIf (cfg.enable) {
          hyprnix.settings = lib.mkIf (config.nyra.desktops.hyprland.enable) {
            bind = {
              "SUPER + S".dispatcher.exec_cmd = "steam";
            };
          };
        };
      };
  };

  flake.modules.nixos = {
    gaming.imports = [ self.modules.nixos.steam ];

    steam =
      {
        hmConfig,
        pkgs,
        host,
        ...
      }:

      let
        cfg = hmConfig.nyra.gaming.steam;
        proton = inputs.chaotic.packages.${host.system}.proton-ge-bin_edge or pkgs.proton-ge-bin;
      in
      {
        imports = [ inputs.steam-config.nixosModules.default ];

        config = lib.mkIf (cfg.enable) {
          boot.kernelModules = [ "ntsync" ];
          programs.steam = {
            enable = true;
            config = {
              enable = true;
              onSteamRunning = "close";
              defaultCompatTool = proton;
              displayRatesAsBits = false;
            };
            gamescopeSession = {
              enable = hmConfig.nyra.gaming.gamescope.enable;
            };
            protontricks.enable = true;
            extest.enable = true;
            extraPackages = with pkgs; [
              xdg-utils
              desktop-file-utils
            ];
          };

          hardware.steam-hardware.enable = true;
          hardware.xpadneo.enable = true;

          preservation.preserveAt."/persistent" = {
            directories = [ "/var/lib/steam-config-nix" ];
          };
        };
      };
  };
}
