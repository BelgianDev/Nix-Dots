{ self, ... }: {

  flake.homeModules.gamingCommon = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.gaming;
  in {
    imports = [
      self.homeModules.minecraft
      self.homeModules.steam
    ];

    options.module.app.gaming = {
      enable = mkEnableOption "Enable Gaming common tools";
    };

    config = mkIf cfg.enable {
      programs.mangohud = {
        enable = true;
        settings = {
          gpu_stats = true;
          gpu_temp = true;
          gpu_power = true;
          vram = true;
          
          cpu_stats = true;
          cpu_temp = true;
          cpu_power = true;
        };
      };

      programs.gamemode.enable = true;
      programs.gamescope.enable = true;

      environment.systemPackages = with pkgs; [
        protonplus
      ];
    };
  };
}
