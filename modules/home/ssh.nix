{ self, inputs, ... }: {
  flake.homeModules.ssh = { pkgs, config, ... }: {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings."*" = {
        addKeysToAgent = "yes";
        setEnv = {
          TERM = "xterm-256color";
        };
      };
    };
  };
}
