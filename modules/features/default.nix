{ self, ... }: {

  flake.nixosModules.features = { config, lib, ... }: {
    imports = [
      self.nixosModules.niri
    ];
  };
}
