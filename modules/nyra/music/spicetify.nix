{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.modules.homeManager = {
    music.imports = [ self.modules.homeManager.spicetify ];

    spicetify =
      {
        config,
        wayland,
        host,
        ...
      }:

      let
        cfg = config.nyra.music.spicetify;
        spicePkgs = inputs.spicetify.legacyPackages.${host.system};
      in
      {
        imports = [ inputs.spicetify.homeManagerModules.spicetify ];

        options.nyra.music.spicetify = {
          enable = lib.mkEnableOption "Spicetify";
        };

        config = lib.mkIf (cfg.enable) {
          programs.spicetify = {
            enable = true;
            wayland = wayland.enable;
            windowManagerPatch = true;
            enabledCustomApps = with spicePkgs.apps; [
              newReleases
              marketplace
              ncsVisualizer
            ];
            enabledExtensions = with spicePkgs.extensions; [
              autoSkipVideo
              # autoVolume
              adblockify
              fullAppDisplay
              hidePodcasts
              showQueueDuration
              savePlaylists
              volumePercentage
              beautifulLyrics
              aiBandBlocker
            ];
          };

          xdg.configFile."pipewire/pipewire-pulse.conf.d/99-spotify-block-volume.conf".text = ''
            pulse.rules = [
              {
                matches = [
                  { application.name = "~[Ss]potify.*" }
                  { application.process.binary = "spotify" }
                ]
                actions = {
                  quirks = [ block-sink-volume ]
                }
              }
            ]
          '';
        };
      };
  };
}
