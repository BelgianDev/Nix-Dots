{ self, ... }: {

  flake.homeModules.kubernetes = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.dev.kubernetes;
  in {
    options.module.app.dev.kubernetes = {
      enable = mkEnableOption "Enable kubernetes tools";
    };

    config = mkIf cfg.enable {
      home.packages = with pkgs; [
        kubectl
        fluxcd
        kustomize
        cilium-cli
      ];
    };
  };
}
