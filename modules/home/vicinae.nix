{ self, inputs, ... }: {
  flake.homeModules.vicinae = { pkgs, config, lib, ... }: {
    programs.vicinae = {
      enable = true;
      settings = {
        telemetry = {
          system_info = false;
        };

        updates = {
          show_notice = false;
        };

        launcher_window = {
          opacity = lib.mkForce config.stylix.opacity.popups;
          blur.enabled = true;
          material = "liquid_glass";

          compact_mode.enabled = true;
        };

        providers = {
          ai.enabled = false;
          browser-extension.enabled = false;
          snippets.enabled = false;
          dictation.enabled = false;
          font.enabled = false;
          media.enabled = false;
        };
      };
    };
  };
}
