{ self, ... }: {

  flake.homeModules.obsidian = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.obsidian;
  in {
    options.module.app.obsidian = {
      enable = mkEnableOption "Enable Obsidian.";
    };

    config = mkIf cfg.enable {
      programs.obsidian = {
        enable = true;
        defaultSettings = {
          communityPlugins = {
            enable = true;
          };
        };
      };
    };
  };
}
