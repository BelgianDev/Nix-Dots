{ self, ... }: {

  flake.homeModules.apps = { config, lib, ... }: {
    imports = [
      self.homeModules.obsidian
    ];

    module.apps = {
      obsidian.enable = false;
    };
  };
}
