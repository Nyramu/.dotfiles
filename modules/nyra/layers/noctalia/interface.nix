{
  flake.modules.homeManager = {
    noctalia = {
      programs.noctalia = {
        settings = {
          shell.animation.speed = 1.1;
          shell.panel = {
            session_placement = "floating";
            transparency_mode = "glass";
          };
          shell.mpris.blacklist = [ "zen-twilight" ];

          control_center = {
            hidden_tabs = [
              "media"
              "monitor"
              "system"
              "power"
              "calendar"
              "screen-time"
            ];
            media.show_visualizer = false;
            shortcuts = [
              {
                type = "wifi";
              }
              {
                type = "bluetooth";
              }
            ];
          };

          notification = {
            enable_daemon = false;
            newest_on_edge = true;
          };
          osd = {
            hide_delay_ms = 700;
            kinds = {
              bluetooth = false;
              caffeine = false;
              custom = false;
              dnd = false;
              keyboard_backlight = false;
              keyboard_layout = false;
              media = false;
              media_volume = false;
              nightlight = false;
              power_profile = false;
              privacy = false;
              wifi = false;
            };
          };

          desktop_widgets.enabled = false;
          wallpaper.enabled = false;
          theme.templates = {
            enable_builtin_templates = false;
            enable_community_templates = false;
          };
        };
      };
    };
  };
}
