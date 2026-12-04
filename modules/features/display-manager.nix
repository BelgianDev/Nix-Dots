{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, lib, ... }: 
    
  let 
    sddm-astronaut = (pkgs.sddm-astronaut.override {
      embeddedTheme = "pixel_sakura_static";
      themeConfig = {
        HeaderTextColor = "#ffffff";
        Background = "Backgrounds/bg.png";
      };
    }).overrideAttrs (oldAttrs: {
      installPhase = oldAttrs.installPhase + ''
        chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/
        cp ${./../../assets/pixel-galaxy.png} \
          $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/bg.png
      '';
    });
  in 
  {
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;

      theme = "sddm-astronaut-theme";
      package = pkgs.kdePackages.sddm;

      extraPackages = with pkgs.kdePackages; [ qtmultimedia ];
    };

    environment.systemPackages = [ sddm-astronaut ];
  };
}
