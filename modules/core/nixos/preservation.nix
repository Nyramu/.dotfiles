{
  self,
  inputs,
  lib,
  ...
}:

let
  inherit (lib) optional;
in
{
  flake.modules.nixos = {
    core.imports = [ self.modules.nixos.preservation ];

    preservation =
      { config, ... }:
      let
        # state every NixOS install needs to keep its identity across boots
        baseDirectories = [
          {
            directory = "/var/lib/nixos";
            inInitrd = true;
          }
          # /tmp on disk, not in RAM.
          {
            directory = "/tmp";
            mode = "1777";
          }
        ]
        ++ optional (!(config.fileSystems ? "/var/log")) "/var/log/journal";

        baseFiles = [
          {
            file = "/etc/machine-id";
            inInitrd = true;
          }
        ];
      in
      {
        imports = [ inputs.preservation.nixosModules.default ];

        config = {
          boot.tmp.cleanOnBoot = true;

          # a journal that grows without bound is the only state this setup
          # accumulates on its own
          services.journald.settings.Journal.SystemMaxUse = "1G";

          # /etc/machine-id is bind-mounted from the persistent volume, so the
          # unit that saves an initrd-generated transient id has nothing to do
          # and fails ("/etc/machine-id is not on a temporary file system"),
          # leaving systemd degraded on every boot
          systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ];

          preservation = {
            enable = true;

            preserveAt."/persistent" = {
              directories = baseDirectories;
              files = baseFiles;
            };
          };
        };
      };
  };
}
