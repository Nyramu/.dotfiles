{ ... }:

{
  hosts.main = {
    system = "x86_64-linux";
    boot.splash = "hexagon_dots";

    cpu.vendor = "amd";
    gpu.integrated.vendor = "amd";

    bluetooth = {
      enable = true;
      useDongleOnly = true;
    };
    audio = "pipewire";

    user = {
      name = "nyramu";
      description = "Nyramu";
      email = "nyramu@noreply.codeberg.org";
    };
    shell = "zsh";

    localization = {
      keyboard = {
        layout = "it";
        keyMap = "it2";
      };

      time.zone = "Europe/Rome";
    };

    theme = "rain";

    home =
      { pkgs, user, ... }:
      {
        nyra.desktops = {
          default = "hyprland";
          hyprland = {
            monitors = [
              {
                output = "eDP-1";
                mode = "1920x1200@60";
                position = "auto";
                scale = 1;
              }
            ];
          };
        };

        nyra.socials = {
          telegram.enable = true;
          # discord.enable = true;
        };

        nyra.terminals = {
          default = "kitty";
        };

        nyra.browsers.default = "zen-twilight";
        nyra.files.default = "yazi";

        nyra.editors = {
          default = "helix";
          helix = {
            unstable = true;
          };
          # nvf.enable = true;
          # idea.enable = true;
        };

        nyra.productivity = {
          # blanket.enable = true;
          # gimp.enable = true;
        };

        nyra.music = {
          spicetify.enable = true;
          rmpc.enable = true;
          spotiflac.enable = true;
        };

        nyra.gaming = {
          steam.enable = true;
          eden.enable = true;
          cemu = {
            # enable = true;
            # ukmm.enable = true;
          };
          minecraft.enable = true;
          gamemode.enable = true;
          gamescope.enable = true;
          lsfg.enable = true;
        };

        nyra.miscellaneous = {
          btop = {
            enable = true;
            gpu-name = "Radeon 780M";
          };
          fastfetch = {
            enable = true;
            logo = "burrito-ascii";
          };
        };

        nyra.services.hypridle.enable = false;

        home.packages = with pkgs; [
          qbittorrent
          hyprpicker
          croc
          android-tools
          fontfor
          # figlet
          tetro-tui
          cbonsai
          pipes-rs
          oxipng
          pngquant # pngquant is the best to drop below 1 MB
          wev
        ];

        programs.vscode.enable = true;
        programs.gcc.enable = true;

        sops.secrets = {
          "ssh/priv".path = "/home/${user.name}/.ssh/id_ed25519";
          "ssh/pub".path = "/home/${user.name}/.ssh/id_ed25519.pub";
        };
      };

    nixos =
      { pkgs, ... }:

      {
        nyra.miscellaneous = {
          bashmount.enable = true;
        };

        environment.systemPackages = with pkgs; [
          unsloth-desktop
        ];

        # Enable fingerprints support, register one running
        # fprintd-enroll <user>
        nyra.services.fprint.enable = true;

        # Use CachyOS latest Zen4 LTO kernel.
        boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-lto-zen4;

        # iGPU can take up to 20 GB of shared memory (default: 15.3 GB)
        boot.kernelParams = [ "ttm.pages_limit=5242880" ];

        # Fix for Copilot button on Dell Inspiron
        services.keyd = {
          enable = true;
          keyboards = {
            dell-wmi = {
              ids = [ "*" ];
              settings = {
                main = {
                  "leftmeta+leftshift+f23" = "rightmeta";
                };
              };
            };
          };
        };
      };
  };
}
