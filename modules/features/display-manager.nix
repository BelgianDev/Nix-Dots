{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, lib, ... }: {
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;

      theme = "pixie";
      package = pkgs.kdePackages.sddm;

      extraPackages = with pkgs.kdePackages; [
        qtsvg
        qtdeclarative
        qt5compat
      ];
    };

    environment.systemPackages = [
      (inputs.pixie-sddm.packages.${pkgs.stdenv.hostPlatform.system}.pixie-sddm.override {
        background = ./../../assets/pixel-galaxy.png;
        avatar = ./../../assets/avatar.jpg;
        autoColor = true;
        fontFamily = "JetBrains Mono";
      })
    ];
  };
}
