{ self, ... }: {
  flake.homeModules.default = { pkgs, lib, ... }: {
    imports = [
      self.homeModules.apps
      self.homeModules.ssh
      self.homeModules.zen
    ];

    # Java
    programs.java = {
      enable = true;
      package = pkgs.openjdk25;
    };

    home.packages = with pkgs; [
      # Java specific versions for minecraft
      (lib.hiPrio openjdk25) 
      (lib.lowPrio openjdk21)
      (lib.lowPrio openjdk8)
    ];

    # XDG
    xdg = {
      enable = true;
      userDirs = {
        enable = true;
        createDirectories = true;
      };
    };

    services.mpris-proxy.enable = true; # Bluetooth device media control
  };
}
