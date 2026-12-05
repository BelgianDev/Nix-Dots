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
        boot = {
          plymouth = {
            enable = true;
          };

          consoleLogLevel = 3;
          kernelParams = [
            "quiet"
            "rd.udev.log_level=3"
            "rd.systemd.show_status=auto"
          ];
          
          loader = {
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
    };
}
