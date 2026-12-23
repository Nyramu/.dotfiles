{ self, inputs, ... }:
{
  flake.modules.homeManager = {
    core.imports = [ self.modules.homeManager.sops ];

    sops =
      {
        config,
        lib,
        host,
        osConfig,
        user,
        ...
      }:
      let
        systemAgeKey = osConfig.sops.age.keyFile or null;
        shareAgeKey =
          (osConfig.fileSystems ? "/persistent")
          && systemAgeKey != null
          && lib.hasPrefix "/persistent/" systemAgeKey;
      in
      {
        imports = [ inputs.sops-nix.homeManagerModules.sops ];

        sops = {
          defaultSopsFile = self.outPath + "/secrets/${host.name}.yaml";
          defaultSopsFormat = "yaml";
          age.keyFile = lib.mkDefault (
            if shareAgeKey then systemAgeKey else "/home/${user.name}/.config/sops/age/keys.txt"
          );
        };

        home.sessionVariables.SOPS_AGE_KEY_FILE = lib.mkIf shareAgeKey config.sops.age.keyFile;
      };
  };
}
