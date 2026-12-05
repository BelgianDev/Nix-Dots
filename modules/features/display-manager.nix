{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, config, ... }: 
    
  let 
    sddm-astronaut = (pkgs.sddm-astronaut.override {
      embeddedTheme = "pixel_sakura_static";
      themeConfig = {
        FormBackgroundColor = "#ff0505";
        Background = "Backgrounds/bg.png";
        
        FullBlur = "true";
        BlurMax = "64";
        Blur = "1.0";
      };
    }).overrideAttrs (oldAttrs: {
      installPhase = oldAttrs.installPhase + ''
        chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/
        cp ${./../../assets/lock.png} \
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
