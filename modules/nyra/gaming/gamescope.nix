{ self, lib, ... }:
{
  flake.modules.homeManager = {
    gaming.imports = [ self.modules.homeManager.gamescope ];

    gamescope = {
      options.nyra.gaming.gamescope = {
        enable = lib.mkEnableOption "GameScope";
      };
    };
  };

  flake.modules.nixos = {
    gaming.imports = [ self.modules.nixos.gamescope ];

    gamescope =
      {
        hmConfig,
        config,
        wayland,
        ...
      }:

      let
        cfg = hmConfig.nyra.gaming.gamescope;
      in
      {
        config = lib.mkIf (cfg.enable) {
          programs.gamescope = {
            enable = true;
            enableWsi = wayland.enable;
            capSysNice = true;
            env = {
              "XKB_DEFAULT_LAYOUT" = config.services.xserver.xkb.layout;
            };
            args = [
              "-f"
              "--force-windows-fullscreen"
            ]
            ++ lib.optional wayland.enable "--expose-wayland";
          };

          assertions = [
            {
              assertion = hmConfig.nyra.gaming.steam.enable;
              message = "You cannot enable GameScope without enabling Steam.";
            }
          ];
        };
      };
  };
}
