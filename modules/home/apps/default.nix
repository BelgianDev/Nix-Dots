{ self, ... }: {

  flake.homeModules.apps = { config, lib, ... }: with lib; {
    imports = [
      self.homeModules.obsidian
    ];

    module.app = {
      obsidian.enable = mkDefault false;
    };
  };
}
