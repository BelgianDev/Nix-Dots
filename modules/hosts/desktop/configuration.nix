{ self, inputs, ... }: {

  flake.nixosModules.desktopConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.desktopHardware
      self.nixosModules.features
      self.nixosModules.users
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    module.boot = {
      enable = true;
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
