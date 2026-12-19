{ lib, ... }:

{
  flake.modules = {
    homeManager.desktops =
      { config, nyralib, ... }:

      let
        desktop = config.nyra.desktops.default;
      in
      {
        options.nyra.desktops.default = nyralib.mkDefaultOption "DE or WM" ./.;

        config = {

        };
      };

    nixos.desktops =
      { hmConfig, ... }:

      {
        services.displayManager.defaultSession = lib.mkDefault hmConfig.nyra.desktops.default;
      };
  };
}
