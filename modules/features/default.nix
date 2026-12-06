{ self, ... }: {

  flake.nixosModules.features = { config, lib, ... }: {
    imports = [
      self.nixosModules.apps
      self.nixosModules.homeManager
      self.nixosModules.niri
    ];
  };
}
