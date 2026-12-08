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
      docker.enable = true;
      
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

    home-manager.users.raftdev = { ... }: {
      imports = [
        self.homeModules.raftdev
      ];

      module.app = {
        # Declare which app should be active or not.
      };
    };

    system.stateVersion = "26.11";
  };
}
