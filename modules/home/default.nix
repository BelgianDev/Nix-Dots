{ self, ... }: {
  flake.homeModules.default = { pkgs, config, ... }: {
    imports = [
      self.homeModules.zen
    ];
  };
}
