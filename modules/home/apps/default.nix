{ self, ... }: {

  flake.homeModules.apps = { config, lib, ... }: {
    imports = [
      self.homeModules.obsidian
    ];

    module.app = {
      obsidian.enable = false;
    };
  };
}
