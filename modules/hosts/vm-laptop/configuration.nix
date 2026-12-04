{ self, inputs, ... }: {

  flake.nixosModules.vmLaptopConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.vmLaptopHardware
      self.nixosModules.features
      self.nixosModules.users
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    module.boot.enable = false;

    boot.loader = {
      grub = {
        enable = true;
        device = "/dev/vda";
        useOSProber = true;
        fsIdentifier = "provided";
      };
    };

    networking = {
      hostName = "virtual";
      networkmanager.enable = true;
    };

    environment.systemPackages = with pkgs; [
      nano
      git
    ];

    services.openssh.enable = true;
    system.stateVersion = "26.11";
  };
}
