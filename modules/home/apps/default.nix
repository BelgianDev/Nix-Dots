{ self, inputs, ... }: {

  flake.homeModules.apps = { config, lib, ... }: with lib; {
    imports = [
      inputs.stylix.homeModules.stylix

      self.homeModules.alacritty
      self.homeModules.obsidian
    ];

    module.app = {
      obsidian.enable = mkDefault true;
      alacritty.enable = mkDefault true;
    };

    module.rclone.enable = mkDefault true; # TODO: Change sync method
  };
}
