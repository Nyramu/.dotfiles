{ self, ... }:
{
  flake.modules.nixos = {
    core.imports = [ self.modules.nixos.user ];

    user =
      {
        config,
        user,
        shell,
        pkgs,
        ...
      }:
      {
        users.users.${user.name} = {
          isNormalUser = true;
          description = "${user.description}";
          extraGroups = [ "wheel" ];

          hashedPasswordFile = config.sops.secrets."user/password".path;
        };

        users.mutableUsers = false;
        users.defaultUserShell = pkgs.${shell};

        sops.secrets."user/password".neededForUsers = true;

        programs.${shell}.enable = true;
      };
  };
}
