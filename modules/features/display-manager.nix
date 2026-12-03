{ self, inputs, ...}: {

  flake.nixosConfigurations.displayManager = { pkgs, lib, ... }: {
    services.sddm.enable = true;
  };
}
