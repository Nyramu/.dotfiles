{ self, ... }:
{
  flake.modules.homeManager = {
    core.imports = [ self.modules.homeManager.packages ];

    packages =
      { dotpkgs, ... }:

      {
        home.packages = with dotpkgs; [
          nyra
          screen-shot
          screen-record
        ];
      };
  };
}
