{ self, ... }: {

  flake.homeModules.kubernetes = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.dev.kubernetes;
  in {
    options.module.app.dev.kubernetes = {
      enable = mkEnableOption "Enable C tools and toolchains";
    };

    config = mkIf cfg.enable {
      home.packages = with pkgs; [
        kubectl
        flux
        kustomize
        cilium-cli
      ];
    };
  };
}
