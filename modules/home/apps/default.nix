{ self, inputs, ... }: {

  flake.homeModules.apps = { config, lib, ... }: with lib; {
    imports = [
      self.homeModules.alacritty
      self.homeModules.obsidian

      # Computer Assisted Design software
      self.homeModules.kicad

      # Dev
      self.homeModules.c
      self.homeModules.kubernetes

      # Editors
      self.homeModules.clion
      self.homeModules.intelij
      self.homeModules.neovim
      self.homeModules.zed

      # Games
      self.homeModules.gaming

      # Music
      self.homeModules.feishin
      self.homeModules.spotify

      # Social
      self.homeModules.matrix
      self.homeModules.discord
      self.homeModules.teams
    ];

    module.app = {
      obsidian.enable = mkDefault true;
      alacritty.enable = mkDefault true;

      cad = {
        kicad.enable = mkDefault true;
      };

      editor = {
        clion.enable = mkDefault true;
        intelij.enable = mkDefault true;
        zed.enable = mkDefault true;
        neovim.enable = mkDefault true;
      };

      dev = {
        c.enable = mkDefault true;
        kubernetes.enable = mkDefault true;
      };

      gaming = {
        minecraft.enable = mkDefault true;
        steam.enable = mkDefault false;
        switch.enable = mkDefault false;
      };

      music = {
        feishin.enable = mkDefault true;
        spotify.enable = mkDefault false;
      };

      social = {
        matrix.enable = mkDefault true;
        discord.enable = mkDefault false;
        teams.enable = mkDefault true;
      };
    };

    module.rclone.enable = mkDefault true; # TODO: Change sync method
  };
}
