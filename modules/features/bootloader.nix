{ ... }: {

  flake.nixosModules.bootLoader = {lib, config, ... }: 
    with lib;

    let
      cfg = config.module.boot;
    in {
      options.module.boot = {
        enable = mkEnableOption "Enable Limine module";
      };

      config = mkIf cfg.enable {
        boot.loader = {
          limine = {
            enable = true;  
            style.interface = {
              branding = "NixOS - ${config.networking.hostName}";
            };
          };

          efi = {
            canTouchEfiVariables = true;
            efiSysMountPoint = "/boot";
          };

          systemd-boot.enable = false;
          grub.enable = false;
        };
      };
    };
}
