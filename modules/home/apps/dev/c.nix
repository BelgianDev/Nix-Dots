{ self, ... }: {

  flake.homeModules.c = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.dev.c;
  in {
    options.module.app.dev.c = {
      enable = mkEnableOption "Enable C tools and toolchains";
    };

    config = mkIf cfg.enable {
      home.packages = with pkgs; [
        platformio-core
      ];
    };
  };
}
