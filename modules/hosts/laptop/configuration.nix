{ self, inputs, ... }: {

  flake.nixosModules.laptopConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.laptopHardware
      self.nixosModules.features
      self.nixosModules.users
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    module.boot.enableS = true;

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
