{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, lib, ... }: {
    services.sddm.enable = true;
  };
}
