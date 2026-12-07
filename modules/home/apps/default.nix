{ self, inputs, ... }: {

  flake.homeModules.apps = { config, lib, ... }: with lib; {
    imports = [
      self.homeModules.alacritty
      self.homeModules.obsidian

      # Social
      self.homeModules.matrix
      self.homeModules.discord
      self.homeModules.teams
    ];

    module.app = {
      obsidian.enable = mkDefault true;
      alacritty.enable = mkDefault true;

      social = {
        matrix.enable = mkDefault true;
        discord.enable = mkDefault false;
        teams.enable = mkDefault true;
      };
    };

    module.rclone.enable = mkDefault true; # TODO: Change sync method
  };
}
