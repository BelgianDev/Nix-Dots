{ self, ... }: {

  flake.nixosModules.virtualisation = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.virtualisation;
  in {
    options.module.virtualisation = {
      enable = mkEnableOption "Enable Virtualisation tools";
    };

    config = mkIf cfg.enable {
      virtualisation.libvirtd.enable = true;
      programs.virt-manager.enable = true;

      services.qemuGuest.enable = true;
      services.spice-vdagentd.enable = true;
    };
  };
}
