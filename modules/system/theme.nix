{ self, inputs, ... }: {

  flake.nixosModules.theme = { pkgs, config, ... }: {
    imports = [
      inputs.stylix.nixosModules.stylix
    ];

    stylix = {
      enable = true;
      enableReleaseChecks = false;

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

      stylix.opacity = {
        applications = 1.0;
        terminal = 0.7;
        desktop = 1.0;
        popups = 1.0;
      };

      stylix.fonts = {
        sizes = {
          applications = 10;
          terminal = 10;
          desktop = 10;
          popups = 10;
        };

        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrains Mono Nerd Font";
        };
      };
    };

    _module.args.stylixColors = config.lib.stylix.colors.withHashtag;
  };
}