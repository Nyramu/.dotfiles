{ self, inputs, ... }:
{
  flake.modules.nixos = {
    core.imports = [ self.modules.nixos.sops ];

    sops =
      {
        config,
        lib,
        pkgs,
        host,
        user,
        ...
      }:

      let
        ageKeyFile = "/persistent/sops/age/keys.txt";
        ageKeyPermissions = [
          "z /persistent/sops 0755 root root -"
          "z /persistent/sops/age 0755 root root -"
          "z ${ageKeyFile} 0600 ${user.name} ${config.users.users.${user.name}.group} -"
        ];
      in
      {
        imports = [ inputs.sops-nix.nixosModules.sops ];

        environment.systemPackages = [ pkgs.sops ];

        sops = {
          defaultSopsFile = self.outPath + "/secrets/${host.name}.yaml";
          defaultSopsFormat = "yaml";
          # an ephemeral root cannot read a key from /home during activation
          age.keyFile = ageKeyFile;
        };

        # The live installer writes the key as root. Fix ownership after
        # creating users and before Home Manager starts.
        system.activationScripts.persistentAgeKey = lib.stringAfter [ "users" ] ''
          ${config.systemd.package}/bin/systemd-tmpfiles --create --inline ${lib.escapeShellArgs ageKeyPermissions}
        '';
      };
  };
}
