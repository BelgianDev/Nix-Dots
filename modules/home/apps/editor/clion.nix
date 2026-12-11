{ self, ... }: {

  flake.homeModules.clion = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.editor.clion;
  in {
    options.module.app.editor.clion = {
      enable = mkEnableOption "Enable Clion";
    };

    config = mkIf cfg.enable {
      home.packages = with pkgs; [
        clion
      ];
    };
  };
}
