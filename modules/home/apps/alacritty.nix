{ self, ... }: {

  flake.homeModules.alacritty = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.alacritty;
  in {
    options.module.app.alacritty = {
      enable = mkEnableOption "Enable Alacritty.";
    };

    config = mkIf cfg.enable {
      programs.alacritty = {
        enable = true;
      };
    };
  };
}
