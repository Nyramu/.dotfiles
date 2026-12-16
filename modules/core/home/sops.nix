{
  self,
  lib,
  inputs,
  ...
}:
{
  flake.modules.homeManager = {
    core.imports = [ self.modules.homeManager.sops ];

    sops =
      {
        config,
        host,
        user,
        ...
      }:
      {
        imports = [ inputs.sops-nix.homeManagerModules.sops ];

        sops = {
          defaultSopsFile = self.outPath + "/secrets/${host.name}.yaml";
          defaultSopsFormat = "yaml";
          age.keyFile = lib.mkDefault "/home/${user.name}/.config/sops/age/keys.txt";
        };

        home.sessionVariables.SOPS_AGE_KEY_FILE = config.sops.age.keyFile;
      };
  };
}
