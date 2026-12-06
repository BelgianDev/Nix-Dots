{ self, inputs, ... }: {

  flake.nixosModules.laptopConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.laptopHardware
      self.nixosModules.features
      self.nixosModules.system
      self.nixosModules.users
    ];

    module = {
      boot.enable = true;
      
      secrets = {
        wireguard = "laptop";
        ssh-key = "laptop";
      };

      networking = {
        hostname = "laptop";
        wireguard = {
          enable = true;
          address = "10.10.2.3/32";
        };
      };
    };

    home-manager.users.raftdev = {pkgs, ... }: {
      imports = [
        self.homeModules.raftdev
      ];

      module.apps = {
        obsidian.enable = true;
      };
    };

    environment.systemPackages = with pkgs; [
      nano
      git
    ];

    services.openssh.enable = true;
    system.stateVersion = "26.11";
  };
}
