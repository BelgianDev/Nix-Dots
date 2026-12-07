{ self, ... }: {

  flake.homeModules.elementDesktop = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.social.element;
  in {
    options.module.app.social.element = {
      enable = mkEnableOption "Enable element desktop";
    };

    config = mkIf cfg.enable {
      programs.element-desktop = {
        enable = true;
        
        # Required to force element to use gnome's keyring
        package = (pkgs.symlinkJoin {
          name = "element-desktop-wrapped";
          paths = [ pkgs.element-desktop ];
          nativeBuildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/element-desktop \
              --add-flags '--password-store="gnome-libsecret"'
          '';
        });


        settings = {
          brand = "Matrix";
          default_theme = "dark";
          disable_guests = true;
          force_verification = false;

          default_server_config = {
            "m.homeserver" = {
              base_url = "https://matrix.raftdev.com";
              server_name = "raftdev.com";
            };
          };
        };
      };
    };
  };
}
