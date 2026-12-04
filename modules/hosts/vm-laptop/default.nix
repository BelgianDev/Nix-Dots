{ self, inputs, ...}: {

  flake.nixosConfigurations.vmLaptop = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.vmLaptopConfiguration
    ];
  };

}
