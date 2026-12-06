{ self, inputs, ... }: {

  flake.nixosModules.theme = { pkgs, config, ... }: {
    imports = [
      inputs.stylix.nixosModules.stylix
    ];

    stylix = {
      enable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
      image = ./../../assets/pixel-galaxy.png;
      polarity = "dark";     

      targets = {
        console.enable = false;
        plymouth.enable = false;
      };

      cursor = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Original-Ice";
        size = 24;
      };
    };

    _module.args.stylixColors = config.lib.stylix.colors.withHashtag;
  };
}