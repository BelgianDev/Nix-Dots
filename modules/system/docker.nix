{ self, ... }: {

  flake.nixosModules.docker = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.docker;
  in {
    options.module.docker = {
      enable = mkEnableOption "Enable Docker and its tools";
    };

    # Only used for local dev, spinning up a few databases for developpement
    config = mkIf cfg.enable {
      virtualisation.docker = { 
        enable = true;
      };

      virtualisation.oci-containers.backend = "docker";
    };
  };
}
