{ self, ... }: {

  flake.homeModules.zed = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.editor.zed;
  in {
    options.module.app.editor.zed = {
      enable = mkEnableOption "Enable Zeditor";
    };

    config = mkIf cfg.enable {
      programs.zed-editor = {
        enable = true;
        enableMcpIntegration = false;

        extensions = [
          "nix"
          "toml"
        ];

        extraPackages = with pkgs; [
          nixd
          alejandra
        ];

        userSettings = {
          telemetry = {
            diagnostics = false;
            metrics = false;
          };

          languages = {
            Nix = {
              language_servers = [ "nixd" "!nil" ];
              formatter = {
                external = {
                  command = "alejandra";
                  arguments = [ "--quiet" "--" ];
                };
              };
            };
          };
        };

        userKeymaps = [
          {
            bindings = {
              "ctrl-t" = "editor::Format";
            };
          }
        ];
      };
    };
  };
}
