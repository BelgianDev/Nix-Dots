{ self, ... }: {

  flake.nixosModules.features = { ... }: {
    imports = [
      self.nixosModules.bootLoader
      self.nixosModules.niri
      self.nixosModules.displayManager
    ];
  };
}
