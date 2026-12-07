{ self, ... }: {

  flake.homeModules.teams = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.social.teams;
  in {
    options.module.app.social.teams = {
      enable = mkEnableOption "Enable the Microslop Teams";
    };

    config = mkIf cfg.enable {
      home.packages = with pkgs; [ teams-for-linux ];
    };
  };
}
