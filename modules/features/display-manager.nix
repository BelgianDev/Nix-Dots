{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, lib, ... }: {
    services.displayManager.ly = {
      enable = true;
    };
  };
}
