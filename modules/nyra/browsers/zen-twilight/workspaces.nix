{ ... }:
{
  flake.modules.homeManager.zen-twilight =
    { user, ... }:
    {
      programs.zen-browser = {
        profiles.${user.name} = {
          spacesForce = true;
          spaces = {
            "Personal" = {
              position = 1000;
              icon = "🏠";
              container = 1;
              pins = {
                "My dotfiles" = {
                  url = "https://codeberg.org/Nyramu/.dotfiles";
                  position = 100;
                };
                "GitHub" = {
                  url = "https://github.com/Nyramu";
                  position = 101;
                };
                "Claude" = {
                  url = "https://claude.ai/new";
                  position = 102;
                };
                "Gemini" = {
                  url = "https://gemini.google.com/app";
                  position = 103;
                };
              };
            };
            "Study" = {
              position = 2000;
              icon = "💼";
              container = 2;
              pins = {
                "UniTrento" = {
                  url = "https://www.unitn.it/it/news";
                  position = 200;
                };
                "Esse3" = {
                  url = "https://www.esse3.unitn.it";
                  position = 201;
                };
                "GitHub" = {
                  url = "https://github.com/Nyramu/ProgrammazioneUni";
                  position = 202;
                };
                "Claude" = {
                  url = "https://claude.ai/new";
                  position = 203;
                };
                "Gemini" = {
                  url = "https://gemini.google.com/app";
                  position = 204;
                };
              };
            };
            "Giveaway" = {
              position = 3000;
              icon = "💸";
              container = 3;
              pins = {
                "Instant Gaming" = {
                  url = "https://www.instant-gaming.com/it";
                  position = 301;
                };
              };
            };
          };

          containersForce = true;
          containers = {
            Personal = {
              color = "purple";
              icon = "chill";
              id = 1;
            };
            Study = {
              color = "red";
              icon = "briefcase";
              id = 2;
            };
            Giveaway = {
              color = "orange";
              icon = "dollar";
              id = 3;
            };
          };
        };
      };
    };
}
