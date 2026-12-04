{ self, inputs, ... }: {

  flake.nixosModules.vmLaptopConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.vmLaptopHardware
      
      self.nixosModules.niri
      self.nixosModules.displayManager
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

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

    time.timeZone = "Europe/Brussels";
    i18n.defaultLocale = "en_US.UTF-8";
    services.xserver.xkb = {
      layout = "be";
      variant = "";
    };

    console.keyMap = "be-latin1";
    users.users."raftdev" = {
      isNormalUser = true;
      description = "RaftDev";
      extraGroups = [ "networkmanager" "wheel" ];
      packages = with pkgs; [];
    };

    environment.systemPackages = with pkgs; [
      nano
      git
    ];

    services.openssh.enable = true;
    system.stateVersion = "26.11";
  };
}
