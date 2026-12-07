{ self, ... }: {
  flake.homeModules.default = { pkgs, config, ... }: {
    imports = [
      self.homeModules.apps
      self.homeModules.ssh
      self.homeModules.zen
    ];

    services.mpris-proxy.enable = true; # Bluetooth device media control
  };
}
