{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, lib, ... }: {
    modules = [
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
