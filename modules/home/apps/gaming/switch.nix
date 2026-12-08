{ self, ... }: {

  flake.homeModules.switch= { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.gaming.switch;
  in {
    options.module.app.gaming.switch = {
      enable = mkEnableOption "Enable switch emulation / game tools";
    };

    config = mkIf cfg.enable {
      module.app.gaming.enable = mkDefault true; # Activate the common game module

      home.packages = with pkgs; [
        eden
        ryubing
      ];
    };
  };
}
