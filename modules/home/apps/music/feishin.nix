{ self, ... }: {

  flake.homeModules.feishin = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.music.feishin;
  in {
    options.module.app.music.feishin = {
      enable = mkEnableOption "Enable Feishin";
    };

    config = mkIf cfg.enable {
      home.packages = with pkgs; [
        feishin
      ];
    };
  };
}
