{ self, ... }: {

  flake.homeModules.elementDesktop = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.social.element;
  in {
    options.module.app.social.element = {
      enable = mkEnableOption "Enable element desktop";
    };

    config = mkIf cfg.enable {
      programs.element-desktop = {
        enable = true;
        settings = {
          brand = "Matrix";
        };
      };
    };
  };
}
