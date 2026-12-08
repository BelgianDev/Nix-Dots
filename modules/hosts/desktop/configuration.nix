{ self, inputs, ... }: {

  flake.nixosModules.desktopConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.desktopHardware
      self.nixosModules.features
      self.nixosModules.system
      self.nixosModules.users
    ];

    module = {
      boot.enable = true;
      docker.enable = true;
      
      secrets = {
        ssh-key = "desktop";
      };

      networking = {
        hostname = "desktop";
        wireguard = {
          enable = false;
        };
      };
    };

    home-manager.users.raftdev = { ... }: {
      imports = [
        self.homeModules.raftdev
      ];

      module.app = {
        social.discord.enable = true;
        music.spotify.enable = true;

        gaming = {
          minecraft.enable = true;
          steam.enable = true;
        };
      };
    };

    system.stateVersion = "26.11";
  };
}
