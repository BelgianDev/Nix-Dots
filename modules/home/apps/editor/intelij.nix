{ self, ... }: {

  flake.homeModules.intelij = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.editor.intelij;
  in {
    options.module.app.editor.intelij = {
      enable = mkEnableOption "Enable Intelij Utltimate";
    };

    config = mkIf cfg.enable {
      home.packages = with pkgs; [
        jetbrains.idea
      ];
    };
  };
}
