{ self, ... }: {

  flake.homeModules.intelij = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.dev.intelij;
  in {
    options.module.app.dev.intelij = {
      enable = mkEnableOption "Enable Intelij Utltimate";
    };

    config = mkIf cfg.enable {
      home.packages = with pkgs; [
        jetbrains.idea
      ];
    };
  };
}
