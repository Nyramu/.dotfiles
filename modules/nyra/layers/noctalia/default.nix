{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.modules.homeManager = {
    layers.imports = [ self.modules.homeManager.noctalia ];

    noctalia =
      {
        config,
        nyralib,
        ...
      }:

      let
        cfg = config.nyra.layers.noctalia;
      in
      {
        imports = [
          inputs.noctalia.homeModules.default
        ];

        options.nyra.layers.noctalia = {
          enable = nyralib.mkEnabledOption "Noctalia";
        };

        config = lib.mkIf (cfg.enable) {
          programs.noctalia = {
            enable = true;
            systemd.enable = true;
          };

          hyprnix.settings = lib.mkIf (config.nyra.desktops.hyprland.enable) {
            bind = {
              # Restart Noctalia
              "SUPER + SHIFT + W".dispatcher.exec_cmd = "systemctl --user restart noctalia.service";
            };

            layer_rule = {
              "noctalia-blur" = {
                blur = true;
                blur_popups = true;
                ignore_alpha = 0;
                match.namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$";
              };
            };
          };
        };
      };
  };
}
