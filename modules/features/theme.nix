{ self, inputs, ... }: {

  flake.nixosModules.theme = { pkgs, lib, ... }: {
    imports = [
      inputs.stylix.nixosModules.stylix
    ];

    stylix = {
      enable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
      image = ./../../assets/pixel-galaxy.png;
      stylix.polarity = "dark";     
    };
  };
}