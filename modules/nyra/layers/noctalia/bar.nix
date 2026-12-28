{
  flake.modules.homeManager = {
    noctalia = { config, ... }: {
      programs.noctalia = {
        settings = {
          bar.default = {
            background_opacity = config.stylix.opacity.desktop;
            center = [ "media" ];
            color = "primary";
            end = [
              "updates"
              "cpu"
              "volume"
              "network"
              "bluetooth"
              "clock"
            ];
            font_weight = 400;
            icon_color = "secondary";
            margin_ends = 0;
            padding = 20;
            radius = 0;
            scale = 1.5;
            start = [
              "battery"
              "workspaces"
              "tray"
              "privacy"
            ];
            thickness = 50;
            widget_spacing = 10;

            dead_zone.actions = {
              middle = "color-pick";
              scroll_down = "workspace-switch next";
              scroll_up = "workspace-switch prev";
            };
          };

          widget = {
            audio_visualizer.color_1 = "on_secondary_container";
            clock = {
              color = "on_secondary_container";
              format = "{:%T}";
            };
            cpu = {
              stat = "cpu_temp";
              visualization = "none";
            };
            media = {
              art_size = 20;
              hide_artist = false;
              hide_when_no_media = true;
              max_length = 400;
              rotate_album_art = true;
              title_scroll = "on_hover";
              actions = {
                scroll_down = "media next";
                scroll_up = "media previous";
              };
            };
            privacy = {
              active_color = "on_secondary_container";
              hide_inactive = true;
              icon_spacing = 6;
              inactive_color = "surface_container_high";
              scale = 0.90;
            };
            tray = {
              hidden = [ "vicinae" ];
              icon_type = "desktop";
              match_adjacent_spacing = true;
              peek = true;
              pinned = [
                "spotify"
                "telegramdesktop"
              ];
            };
            updates = {
              glyph = "snowflake";
              type = "dmopp/nixos-updates:updates";
              highlight_color = "on_secondary_container";
            };
            workspaces.empty_color = "primary_container";
          };
        };
      };
    };
  };
}
