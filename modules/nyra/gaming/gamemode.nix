{ self, lib, ... }:
{
  flake.modules.homeManager = {
    gaming.imports = [ self.modules.homeManager.gamemode ];
    
    gamemode = {
      options.nyra.gaming.gamemode = {
        enable = lib.mkEnableOption "Gamemode";
      };
    };
  };

  flake.modules.nixos = {
    gaming.imports = [ self.modules.nixos.gamemode ];

    gamemode =
      { hmConfig, user, ... }:

      let
        cfg = hmConfig.nyra.gaming.gamemode;
      in
      {
        config = lib.mkIf (cfg.enable) {
          programs.gamemode = {
            enable = true;
            enableRenice = true;
            settings = {
              general = {
                renice = 10;
              };
            };
          };
          # Needed to make the renice setting work
          users.users.${user.name}.extraGroups = [ "gamemode" ];
        };
      };
  };
}
