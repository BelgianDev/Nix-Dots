{ self, inputs, ... }: {

  flake.nixosModules.laptopConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.laptopHardware
      self.nixosModules.features
      self.nixosModules.users
    ];

    module = {
      boot.enable = true;
      secrets = {
        wireguard = "laptop";
        ssh-key = "laptop";
      };

    };

    networking = {
      hostName = "laptop";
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
