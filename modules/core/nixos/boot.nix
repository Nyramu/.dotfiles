{ self, lib, ... }:
{
  flake.modules.nixos = {
    core.imports = [ self.modules.nixos.boot ];

    boot =
      { pkgs, boot, ... }:

      {
        boot = {
          loader = {
            systemd-boot = {
              enable = lib.mkDefault true;
              bootCounting.enable = lib.mkDefault true;
            };
            efi.canTouchEfiVariables = lib.mkDefault true;
          };
          supportedFilesystems = [ "ntfs" ];

          kernelParams =
            lib.optionals (boot.silent) [
              "quiet"
              "udev.log_level=3"
            ]
            ++ lib.optional (boot.splash != null) "plymouth.use-simpledrm";

          consoleLogLevel = lib.mkIf (boot.silent) 0;

          plymouth = lib.mkIf (boot.splash != null) {
            enable = true;
            theme = boot.splash;
            themePackages = [
              (pkgs.adi1090x-plymouth-themes.override {
                selected_themes = [
                  boot.splash
                  # "lone"
                  # "connect"
                  # "dna"
                ];
              })
            ];
          };
        };

        systemd = {
          enableEmergencyMode = true;
        };

        stylix.targets.plymouth.enable = (boot.splash == null);
      };
  };
}
