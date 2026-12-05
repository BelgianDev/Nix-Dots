{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, stylixColors, ... }: 
    
  let 
    
    sddm-astronaut = (pkgs.sddm-astronaut.override {
      embeddedTheme = "japanese_aesthetic";
      themeConfig = {
        Background = "Backgrounds/bg.png";
    
        TimeTextColor = stylixColors.base04;
        DateTextColor = stylixColors.base03;

        SystemButtonsIconColor = stylixColors.base01;
        SessionButtonTextColor = stylixColors.base01;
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
