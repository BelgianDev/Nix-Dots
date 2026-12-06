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

    programs.git = {
      enable = true;
      settings.user = {
        name = "RaftDev";
        email = "theraft08@gmail.com";
      };

      signing = {
        format = "ssh";
        key = "~/.ssh/id_ed25519";
        signByDefault = true;
      };

      extraConfig = {
        url."git@github.com:".insteadOf = [
          "https://github.com/"
          "http://github.com/"
        ];
      };
    };

    programs.home-manager.enable = true;
  };
}
