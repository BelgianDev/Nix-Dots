{ self, ... }: {
  flake.homeModules.raftdev = { ... }: {
    imports = [
      self.homeModules.default
    ];

    home = {
      homeDirectory = "/home/raftdev";
      stateVersion = "26.11";

      sessionVariables = {
        EDITOR = "nano";
      };
    };

    programs.home-manager.enable = true;
  };
}
