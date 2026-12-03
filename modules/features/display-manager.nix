{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, lib, ... }: {
    imports = [
      inputs.qylock.nixosModules.default
    ];

    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
      
      programs.qylock = {
        enable = true;
        theme = "field";
      };
    };
  };
}
