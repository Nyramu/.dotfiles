{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.modules.homeManager = {
    gaming.imports = [ self.modules.homeManager.cemu ];

    cemu =
      {
        config,
        pkgs,
        host,
        ...
      }:

      let
        cfg = config.nyra.gaming.cemu;
        cemu = inputs.cemu.packages.${host.system}.default or pkgs.cemu;
      in
      {
        options.nyra.gaming.cemu = {
          enable = lib.mkEnableOption "Cemu Emulator";
          package = lib.mkOption {
            type = lib.types.package;
            default = cemu;
            description = "The cemu package to use";
          };
          ukmm.enable = lib.mkEnableOption "UKMM (BoTW Mod Manager)";
        };

        config = lib.mkMerge [
          (lib.mkIf cfg.enable {
            home.packages = [ cfg.package ] ++ lib.optional (cfg.ukmm.enable) pkgs.ukmm;
          })

          {
            assertions = [
              {
                assertion = cfg.ukmm.enable -> cfg.enable;
                message = "You cannot enable UKMM without enabling Cemu first.";
              }
            ];
          }
        ];
      };
  };
}
