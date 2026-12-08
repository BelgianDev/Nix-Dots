{ self, ... }: {

  flake.homeModules.steam = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.gaming.steam;
  in {
    options.module.app.gaming.steam = {
      enable = mkEnableOption "Enable Steam";
    };

    config = mkIf cfg.enable {
      module.app.gaming.enable = mkDefault true; # Activate the common game module

      home.packages = with pkgs; [
        steam
      ];
    };
  };
}
