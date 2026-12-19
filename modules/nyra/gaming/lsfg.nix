{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.modules.homeManager = {
    gaming.imports = [ self.modules.homeManager.lsfg ];

    lsfg = {
      options.nyra.gaming.lsfg = {
        enable = lib.mkEnableOption "LSFG-VK";
      };
    };
  };

  flake.modules.nixos = {
    gaming.imports = [ self.modules.nixos.lsfg ];

    lsfg =
      { hmConfig, host, ... }:

      let
        cfg = hmConfig.nyra.gaming.lsfg;
      in
      {
        config = lib.mkIf (cfg.enable) {
          environment.systemPackages = with inputs.lsfg-vk.packages.${host.system}; [
            lsfg-vk
            lsfg-vk-ui
          ];
        };
      };
  };
}
