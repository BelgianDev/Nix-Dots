{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, lib, ... }: {
    services.displayManager.sddm = {
      enable = true;
      wayland.enable =  true;
    };
  };
}
