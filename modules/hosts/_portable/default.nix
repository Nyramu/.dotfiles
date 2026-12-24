{ lib, ... }:

{
  hosts.portable = {
    system = "x86_64-linux";
    cpu.generic = true;
    gpu.generic = true;
    bluetooth.enable = true;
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
      { pkgs, ... }:
      {
        nyra.desktops = {
          default = "hyprland";
          hyprland = {
            monitors = [
              {
                output = "eDP-1";
                mode = "1920x1080@60";
                position = "auto";
                scale = 1;
              }
            ];
          };
        };

        nyra.terminals.default = "kitty";
        nyra.browsers.default = "zen-twilight";
        nyra.files.default = "yazi";

        nyra.editors = {
          default = "helix";
          helix = {
            unstable = true;
          };
          # idea.enable = true;
        };

        nyra.music = {
          spicetify.enable = true;
        };

        nyra.miscellaneous = {
          btop = {
            enable = true;
          };
          fastfetch = {
            enable = true;
            logo = "burrito-ascii";
          };
        };

        home.packages = with pkgs; [
          hyprpicker
          croc
          android-tools
          fontfor
          cbonsai
          pipes-rs
          oxipng
          pngquant # pngquant is the best to drop below 1 MB
          wev
        ];

        programs.gcc.enable = true;
      };

    nixos =
      { pkgs, ... }:

      {
        nyra.desktops.default = "hyprland";

        nyra.miscellaneous = {
          bashmount.enable = true;
        };

        hardware.nvidia.open = false;

        # Specific bootloader settings for this host
        boot.loader.efi.canTouchEfiVariables = false;

        # Use CachyOS latest kernel.
        boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto;

        # Fix partitions
        fileSystems."/" = lib.mkForce {
          device = "/dev/disk/by-uuid/cb4cf1f8-ca2b-4386-ba10-04ad4c079d17";
          fsType = "ext4";
        };
        fileSystems."/boot" = lib.mkForce {
          device = "/dev/disk/by-uuid/11AA-A19A";
          fsType = "vfat";
          options = [ "umask=0077" ];
        };
        boot.initrd.availableKernelModules = [
          "usb_storage"
          "uas"
        ];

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
