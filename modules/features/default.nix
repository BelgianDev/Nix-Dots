{ self, ... }: {

  flake.nixosModules.features = { config, lib, ... }: {
    imports = [
      self.nixosModules.homeManager
      self.nixosModules.niri
    ];
  };
}
