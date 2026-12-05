{ self, inputs, ...}: {

  flake.nixosModules.displayManager = { pkgs, stylixColors, ... }: 
    
  let 
    
    sddm-astronaut = (pkgs.sddm-astronaut.override {
      embeddedTheme = "japanese_aesthetic";
      themeConfig = {
        Background = "Backgrounds/bg.png";
        HideLoginButton = "true";
    
        TimeTextColor = stylixColors.base04;
        DateTextColor = stylixColors.base03;

        FormBackgroundColor = stylixColors.base00;
        BackgroundColor = stylixColors.base00;
        DimBackgroundColor = stylixColors.base00;

        LoginFieldBackgroundColor = stylixColors.base00;
        PasswordFieldBackgroundColor = stylixColors.base00;
        LoginFieldTextColor = stylixColors.base04;
        PasswordFieldTextColor = stylixColors.base04;
        UserIconColor = stylixColors.base04;
        PasswordIconColor = stylixColors.base04;

        LoginButtonTextColor = stylixColors.base04;
        LoginButtonBackgroundColor = stylixColors.base00;
        SystemButtonsIconsColor = stylixColors.base01;
        SessionButtonTextColor = stylixColors.base01;
        VirtualKeyboardButtonTextColor = stylixColors.base04;

        PlaceholderTextColor = stylixColors.base03;
        WarningColor = stylixColors.base08;

        DropdownTextColor = stylixColors.base04;
        DropdownSelectedBackgroundColor = stylixColors.base01;
        DropdownBackgroundColor = stylixColors.base00;

        HighlightTextColor = stylixColors.base05;
        HighlightBackgroundColor = stylixColors.base00;
        HighlightBorderColor = "transparent";

        HoverUserIconColor = stylixColors.base04;
        HoverPasswordIconColor = stylixColors.base04;
        HoverSystemButtonsIconsColor = stylixColors.base04;
        HoverSessionButtonTextColor = stylixColors.base04;
        HoverVirtualKeyboardButtonTextColor = stylixColors.base04;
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
