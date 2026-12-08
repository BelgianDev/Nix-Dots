{ ... }: {

  flake.homeModules.spotify = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.music.spotify;
  in {
    options.module.app.music.spotify = {
      enable = mkEnableOption "Enable Spotify";
    };

    config = mkIf cfg.enable {
      programs.spicetify = {
        enable = true;
      };
    };
  };
}
