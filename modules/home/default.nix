{ self, ... }: {
  flake.homeModules.default = { pkgs, config, ... }: {
    imports = [
      self.homeModules.ssh
      self.homeModules.zen
    ];
  };
}
