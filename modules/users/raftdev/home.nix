{ ... }: {
  flake.homeModules.raftdev = { pkgs, config, ... }: {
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
