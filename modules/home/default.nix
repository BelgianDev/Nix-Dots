{ self, ... }: {
  flake.homeModules.default = { pkgs, config, ... }: {
    imports = [
      self.homeModules.apps
      self.homeModules.ssh
      self.homeModules.zen
    ];

    programs.java = {
      enable = true;
      package = pkgs.openjdk25;
    };

    services.mpris-proxy.enable = true; # Bluetooth device media control
  };
}
