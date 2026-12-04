{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, lib, ... }: {
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;

      theme = "sddm-astronaut-theme";
      package = pkgs.kdePackages.sddm;
    };

    environment.systemPackages = [
      (pkgs.sddm-astronaut.override {
        embeddedTheme = "pixel_sakura";
      }).overrideAttrs (oldAttrs: {
        installPhase = oldAttrs.installPhase + ''
          chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/
          cp ${./../../assets/pixel-galaxy.png} \
            $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/background.png
        '';
      })
    ];
  };
}
