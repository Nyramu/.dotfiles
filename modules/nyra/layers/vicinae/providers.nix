{ ... }:
{
  flake.modules.homeManager.vicinae =
    { ... }:
    {
      programs.vicinae = {
        settings = {
          providers = {
            ai.enabled = false;
            applications = {
              entrypoints = {
                auto-cpufreq-gtk.enabled = false;
                cups.enabled = false;
                kvantummanager.enabled = false;
                nixos-manual.enabled = false;
                nvim.enabled = false;
                qt5ct.enabled = false;
                qt6ct.enabled = false;
                rmpc.enabled = false;
                vicinae.enabled = false;
                xterm.enabled = false;
                blueman-manager.enabled = false;
                protontricks.enabled = false;
                Helix.enabled = false;
                yazi.enabled = false;
                btop.enabled = false;
                tetro-tui.enabled = false;
              };
            };
            calculator.entrypoints = {
              history.enabled = false;
              refresh-rates.enabled = false;
            };
            clipboard = {
              entrypoints = {
                history = {
                  enabled = false;
                  alias = ":";
                };
                clear.enabled = false;
                clear-history.enabled = false;
              };
            };
            core = {
              entrypoints = {
                about.enabled = false;
                documentation.enabled = false;
                inspect-local-storage.enabled = false;
                keybind-settings.enabled = false;
                manage-fallback.enabled = false;
                oauth-token-store.enabled = false;
                open-config-file.enabled = false;
                open-default-config.enabled = false;
                prune-memory.enabled = false;
                refresh-apps.enabled = false;
                reload-scripts.enabled = false;
                report-bug.enabled = false;
                search-builtin-icons.enabled = false;
                search-emojis.enabled = false;
                search-tray.enabled = false;
                settings.enabled = false;
                show-logs.enabled = false;
                sponsor.enabled = false;
              };
            };

            dictation.enabled = false;

            media = {
              enabled = false;
              entrypoints = {
                toggle-mute.enabled = false;
                volume-0.enabled = false;
                volume-25.enabled = false;
                volume-50.enabled = false;
                volume-75.enabled = false;
                volume-100.enabled = false;
                volume-down.enabled = false;
                volume-up.enabled = false;
              };
            };

            files = {
              enabled = false;
              preferences = {
                autoIndexing = false;
              };
            };
            system = {
              enabled = false;
              entrypoints = {
                browse-apps.enabled = false;
                run = {
                  enabled = false;
                  alias = ">";
                  preferences = {
                    default-action = "run-in-terminal-hold";
                  };
                };
              };
            };
            font.enabled = false;
            manage-shortcuts.enabled = false;
            power.enabled = false;
            developer.enabled = false;
            theme.enabled = false;
            browser-extension.enabled = false;
            raycast-compat.enabled = false;
            shortcuts.enabled = false;
            snippets.enabled = false;
            scripts.enabled = false;
            wm.enabled = false;
          };
        };
      };
    };
}
