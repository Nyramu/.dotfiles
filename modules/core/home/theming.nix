{ self, lib, ... }:
{
  flake.modules.homeManager = {
    core.imports = [ self.modules.homeManager.theming ];

    theming =
      { theme, ... }:
      {
        imports = lib.optionals (theme != null) [ self.modules.homeManager."theme-${theme}" ];

        stylix.targets = {
          qt.enable = lib.mkDefault false;
          gtksourceview.enable = lib.mkDefault false;
        };
      };
  };
}
