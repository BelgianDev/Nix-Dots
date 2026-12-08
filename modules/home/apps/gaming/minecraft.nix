{ self, ... }: {

  flake.homeModules.minecraft = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.gaming.minecraft;
  in {
    options.module.app.gaming.minecraft = {
      enable = mkEnableOption "Enable Minecraft launchers and tool";
    };

    config = mkIf cfg.enable {
      module.app.gaming.enable = mkDefault true; # Activate the common game module

      programs.prismLauncher = {
        enable = true;
        package = (pkgs.prismlauncher.override {
          textToSpeechSupport = false; # Disable the annoying narrator
        });

        settings = {
          ApplicationTheme = "system";
          CatFit = "fit";
          CatOpacity = "100";

          IconTheme = "flat";

          ShowConsole = true;
          EnableMangoHud = config.programs.mangohud.enable;

          MinMemAlloc = 512;
          MaxMemAlloc= 10240; # Over 8Gb, even with heavy modded packs performance usually starts to worsen.
        };
      };
    };
  };
}
