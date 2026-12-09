{ self, ... }: {
  flake.homeModules.default = { pkgs, lib, ... }: {
    imports = [
      self.homeModules.apps
      self.homeModules.ssh
      self.homeModules.zen
    ];

    # Home Manager
    home-manager.backupFileExtension = "bak";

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

      mimeApps = {
        enable = true;
        defaultApplications = {
          "text/html" = "zen-beta.desktop";
          "x-scheme-handler/http" = "zen-beta.desktop";
          "x-scheme-handler/https" = "zen-beta.desktop";
          "application/pdf" = "zen-beta.desktop";
        };
      };
    };

    services.mpris-proxy.enable = true; # Bluetooth device media control
  };
}
