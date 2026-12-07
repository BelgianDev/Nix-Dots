{ self, inputs, ... }: {

  flake.homeModules.apps = { config, lib, ... }: with lib; {
    imports = [
      self.homeModules.alacritty
      self.homeModules.obsidian

      # Social
      self.homeModules.elementDesktop
    ];

    module.app = {
      obsidian.enable = mkDefault true;
      alacritty.enable = mkDefault true;

      social = {
        element.enable = mkDefault true;
      };
    };

    module.rclone.enable = mkDefault true; # TODO: Change sync method
  };
}
