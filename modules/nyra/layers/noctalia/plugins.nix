{ lib, ... }:
{
  flake.modules.homeManager.noctalia =
    {
      config,
      user,
      host,
      ...
    }:
    lib.mkIf (config.nyra.layers.noctalia.enable) {
      programs.noctalia.settings = {
        plugins.enabled = [
          "dmopp/nixos-updates"
        ];

        plugin_settings = {
          "dmopp/nixos-updates" = {
            check_flatpak = false;
            check_interval_hours = 1;
            cleanup_button = false;
            flake_dir = user.dotfiles;
            github_token_file = config.sops.secrets."noctalia/plugins/nixos-updates".path;
            nixos_configuration = host.name;
            notify = false;
            store_size = false;
            update_command = "nyra update";
          };
        };
      };

      sops.secrets = {
        "noctalia/plugins/nixos-updates" = { };
      };
    };
}
