{ ... }: {

  flake.nixosModules.bootLoader = {lib, config, pkgs, ... }: 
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
            theme = "deus_ex";
            themePackages = with pkgs; [
              (adi1090x-plymouth-themes.override {
                selected_themes = [ "deus_ex" ];
              })
            ];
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
