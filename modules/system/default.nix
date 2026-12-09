{ self, ... }: {

  flake.nixosModules.system = { config, lib, ... }: {
    imports = [
      self.nixosModules.bluetooth
      self.nixosModules.bootLoader
      self.nixosModules.disks
      self.nixosModules.displayManager
      self.nixosModules.docker
      self.nixosModules.kernel
      self.nixosModules.keyring
      self.nixosModules.networking
      self.nixosModules.nix
      self.nixosModules.secrets
      self.nixosModules.shell
      self.nixosModules.theme
      self.nixosModules.virtualisation
    ];

    # Useful tools
    programs.gamescope.enable = true;
    programs.gamemode.enable = true;

    services.upower = {
      enable = true;
    };

    time.timeZone = "Europe/Brussels";

    i18n = {
      defaultLocale = "en_US.UTF-8";
      extraLocaleSettings = {
        LC_ADDRESS = "fr_BE.UTF-8";
        LC_IDENTIFICATION = "fr_BE.UTF-8";
        LC_MEASUREMENT = "fr_BE.UTF-8";
        LC_MONETARY = "fr_BE.UTF-8";
        LC_NAME = "fr_BE.UTF-8";
        LC_NUMERIC = "fr_BE.UTF-8";
        LC_PAPER = "fr_BE.UTF-8";
        LC_TELEPHONE = "fr_BE.UTF-8";
        LC_TIME = "fr_BE.UTF-8";
      };
    };

    services.xserver.xkb = {
      layout = "be";
      variant = "";
    };

    console.keyMap = "be-latin1";
  };
}
