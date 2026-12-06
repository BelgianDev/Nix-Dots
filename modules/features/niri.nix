{ self, inputs, ... }: {

  flake.nixosModules.niri = { pkgs, lib, ... }: {
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
    };
  };

  perSystem = { pkgs, lib, config, ... }: {
    packages.wallpaper-init = pkgs.writeShellScriptBin "wallpaper-init" ''
        #!${pkgs.runtimeShell}
        set -euo pipefail

        img="''${1:-}"
        if [ -z "$img" ]; then
          echo "wallpaper-init: missing image path argument" >&2
          exit 1
        fi

        if ! ${pkgs.awww}/bin/awww query >/dev/null 2>&1; then
          ${pkgs.awww}/bin/awww-daemon &
          sleep 0.5
        fi

        ${pkgs.awww}/bin/awww img "$img" --transition-type fade
      '';

    packages.niri = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;
      inherit config;

      "config.kdl".content = ''
        spawn-at-startup "${lib.getExe pkgs.vicinae}" "server"
        spawn-at-startup "${lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.wallpaper-init}" "${config.stylix.image}"
        //spawn-at-startup "noctalia"

        prefer-no-csd
        screenshot-path "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png"

        input {
          focus-follows-mouse max-scroll-amount="0%"

          keyboard {
            numlock
            xkb {
              layout "be"
              model "pc104"
              options "terminate:ctrl_alt_bksp"
            }
          }

          touchpad {
            natural-scroll
            accel-speed 0.4
          }
        }

        hotkey-overlay {
          skip-at-startup
        }

        binds {

          // System Level
          Mod+Shift+L { quit; }
          Mod+Q { close-window; }
          Mod+Tab repeat=false { toggle-overview; }
          Mod+Return repeat=false { spawn "${lib.getExe pkgs.vicinae}" "toggle"; }   
          Mod+Shift+S { screenshot; }
 
          // F- keys
          XF86AudioRaiseVolume  allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05+ -l 1.0"; }
          XF86AudioLowerVolume  allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05-"; }
          XF86AudioMute         allow-when-locked=true { spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"; }
          XF86AudioMicMute      allow-when-locked=true { spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"; }

          XF86AudioPlay         allow-when-locked=true { spawn-sh "playerctl play-pause"; }
          XF86AudioPause        allow-when-locked=true { spawn-sh "playerctl play-pause"; }
          XF86AudioStop         allow-when-locked=true { spawn-sh "playerctl stop"; }
          XF86AudioPrev         allow-when-locked=true { spawn-sh "playerctl previous"; }
          XF86AudioNext         allow-when-locked=true { spawn-sh "playerctl next"; }

          XF86MonBrightnessUp   allow-when-locked=true { spawn "brightnessctl" "--class=backlight" "set" "+10%"; }
          XF86MonBrightnessDown allow-when-locked=true { spawn "brightnessctl" "--class=backlight" "set" "10%-"; }

          // Movement
          Mod+Right { focus-column-right; }
          Mod+Left { focus-column-left; }
          Mod+Down { focus-window-or-workspace-down; }
          Mod+Up { focus-window-or-workspace-up; }

          Mod+Ctrl+Right { focus-monitor-right; }
          Mod+Ctrl+Left { focus-monitor-left; }
          Mod+Ctrl+Down { focus-monitor-down; }
          Mod+Ctrl+Up { focus-monitor-up; }

          // Window Management
          Mod+F { maximize-column; }
          Mod+Shift+F { fullscreen-window; }

          Mod+Minus { set-column-width "-10%"; }
          Mod+Equal { set-column-width "+10%"; }

          // Apps
          Mod+R repeat=false { spawn "${lib.getExe pkgs.alacritty}"; }
          //Mod+W repeat=false { spawn "zen-beta"; }
          //Mod+E repeat=false { spawn "nautilus"; }
        }

        output "DP-3" {
          scale 1
          focus-at-startup
          position x=0 y=0

          hot-corners {
            off
          }
        }
      
        output "HDMI-A-1" {
          scale 1
          position x=1920 y=0

          hot-corners {
            off
          }
        }

        output "eDP-1" {
          scale 1
          focus-at-startup
          position x=0 y=0
          
          hot-corners {
            off
          }
        }

        layout {
          gaps 10

          border {
            off
          }

          focus-ring {
            width 3
          
            active-gradient from="#fca7ea" to="#c8d3f5" angle=45
          }

          shadow {
            on
            softness 30
            spread 5
            offset x=5 y=5 
          }
        }

        // Global Windows - Applies to all of them
        window-rule {
          draw-border-with-background false

          geometry-corner-radius 12
          clip-to-geometry true
        }

        window-rule {
          match app-id="^Alacritty$"

          background-effect {
            blur true
          }
        }

        window-rule {
          match app-id="kicad" is-floating=true
          default-column-width { proportion 0.7; }
          default-window-height { proportion 0.75; }
          // Optional: prevents stubborn dialogs from shrinking smaller than this
          min-width 900
          min-height 650
        }
      '';
    };
  };
}