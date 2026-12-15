{ self, ... }:
{
  flake.modules.homeManager = {
    core.imports = [ self.modules.homeManager.trash ];

    trash =
      { config, ... }:
      {
        home.file."Trash".source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.dataHome}/Trash/files";

        systemd.user.tmpfiles.rules = [
          "e %h/.local/share/Trash/files - - - 7d"
          "e %h/.local/share/Trash/info - - - 7d"
        ];
      };
  };
}
