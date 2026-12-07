{ self, inputs, ... }: {

  flake.nixosModules.noctalia = { pkgs, lib, config, ... }: {
    programs.noctalia = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia;
    };

    environment.systemPackages = [ # TODO: Change this to something more native instead of hijacking a script
      (pkgs.writeShellScriptBin "wallpaper-init"
        "${lib.getExe pkgs.swaybg} -i ${config.stylix.image} -m fill")
    ];
  };

  perSystem = { pkgs, lib, config, ... }: {
    packages.noctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
      inherit pkgs;

      settings = {
        calendar.enabled = false;
        hot_corners.enabled = false;
        wallpaper.enabled = false;
        backdrop.enabled = false;

        accessibility = {
          high_contrast = false;
          ui_scale = 1.0;
        };

        audio = {
          enable_notification_sounds = true;
          enable_overdrive = true;
          enable_power_sounds = true;
          enable_screenshot_sounds = true;
          enable_sounds = true;
          sound_theme = "freedesktop";
          sound_volume = 1;
        };

        battery = {
          warning_threshold = 10;
        };

        brightness = {
          enable_ddcutil = false;
          ignore_mmids = [];
          minimum_brightness = 0.0;
          sync_all_monitors = false;
        };

        control_center = {
          hidden_tabs = [ "screen-time" ];
          show_session_button = true;
          show_shortcut_labels = false;
          sidebar = "compact";
          sidebar_section = "compact";
          width = 700;

          calendar = {
            show_events_card = true;
            show_week_numbers = true;
          };
        };

        notification = {
          background_opacity = 1;
          border = false;
          enable_daemon = true;
          history_retention_hours = 3;
          position = "bottom_right";
          show_app_name = true;
          show_actions = false;
          max_visible = 2;
        };

        bar = {
          order = [ "widgets" ];

          widgets = {
            auto_hide = false;
            auto_hide_delay_ms = 0;
            background_opacity = 0.75;
            border = "outline_variant";
            border_width = 0.0;
            capsule = false;
            capsule_border_width = 1.0;
            capsule_fill = "surface_container";
            capsule_group = [];
            capsule_opacity = 1.0;
            capsule_padding = 6.0;
            capsule_thickness = 0.76;
            center = [ "audio_visualizer" ];
            compositor_blur = true;
            concave_edge_corners = true;
            contact_shadow = false;
            enabled = true;
            end = [ "notifications" "network" "bluetooth" "control-center" "session" ];
            font_family = "JetBrainsMono NF";
            font_scale = 1.0;
            font_weight = 500;
            hover_highlight = true;
            layer = "top";
            margin_edge = 7;
            margin_ends = 100;
            margin_opposite_edge = 0;
            padding = 18;
            panel_overlap = 1;
            position = "left";
            radius = 12;
            radius_bottom_left = 12;
            radius_bottom_right = 12;
            radius_top_left = 12;
            radius_top_right = 12;
            reserve_space = true;
            scale = 1.0;
            shadow = true;
            show_on_workspace_switch = true;
            show_tooltip = true;
            smart_auto_hide = false;
            start = [ "clock" "battery" "cpu" "ram" "temp" ];
            thickness = 44;
            widget_spacing = 17;

            dead_zone = {};
          };
        };

        widget = {
          audio_visualizer = {
            bands = 50;
            capsule = true;
            capsule_padding = 15;
            capsule_radius = "auto";
            color_2 = "secondary";
            show_when_idle = true;
            type = "audio_visualizer";
            width = 300;

            actions = {
              left = "panel-toggle control-center media";
            };
          };

          date = {
            format = "{:%a %d %b}";
            type = "clock";
          };

          cpu.show_value = false;
          ram.show_value = false;
          temp.show_value = false;
          network.show_label = false;
        };

        desktop_widgets = {
          enabled = true;
          widget_order = [ "clock_dp3" "date_dp3" "clock_hdmi_a_1" "date_hdmi_a_1" "clock_edp_1" "date_edp_1"];

          grid = {
            cell_size = 16;
            major_interval = 4;
            visible = true;
          };

          widget = {
            clock_dp3 = {
              box_height = 144.0;
              box_width = 288.0;
              cx = 960.0;
              cy = 140.0;
              output = "DP-3";
              placement_height = 1080.0;
              placement_width = 1920.0;
              rotation = 0.0;
              type = "clock";

              settings = {
                background = false;
                clock_style = "digital";
              };
            };

            date_dp3 = {
              box_height = 32.0;
              box_width = 304.0;
              cx = 960.0;
              cy = 204.0;
              output = "DP-3";
              placement_height = 1080.0;
              placement_width = 1920.0;
              rotation = 0.0;
              type = "clock";
              
              settings = {
                background = false;
                color = "on_surface_variant";
                format = "{:%d/%m/%Y}";
              };
            };

            clock_hdmi_a_1 = {
              box_height = 144.0;
              box_width = 288.0;
              cx = 960.0;
              cy = 140.0;
              output = "HDMI-A-1";
              placement_height = 1080.0;
              placement_width = 1920.0;
              rotation = 0.0;
              type = "clock";

              settings = {
                background = false;
                clock_style = "digital";
              };
            };

            date_hdmi_a_1 = {
              box_height = 32.0;
              box_width = 304.0;
              cx = 960.0;
              cy = 204.0;
              output = "HDMI-A-1";
              placement_height = 1080.0;
              placement_width = 1920.0;
              rotation = 0.0;
              type = "clock";
              
              settings = {
                background = false;
                color = "on_surface_variant";
                format = "{:%d/%m/%Y}";
              };
            };

            clock_edp_1 = {
              box_height = 144.0;
              box_width = 288.0;
              cx = 960.0;
              cy = 140.0;
              output = "eDP-1";
              placement_height = 1080.0;
              placement_width = 1920.0;
              rotation = 0.0;
              type = "clock";

              settings = {
                background = false;
                clock_style = "digital";
              };
            };

            date_edp_1 = {
              box_height = 32.0;
              box_width = 304.0;
              cx = 960.0;
              cy = 204.0;
              output = "eDP-1";
              placement_height = 1080.0;
              placement_width = 1920.0;
              rotation = 0.0;
              type = "clock";
              
              settings = {
                background = false;
                color = "on_surface_variant";
                format = "{:%d/%m/%Y}";
              };
            };
          };
        };

        location = {
          address = "Brussels, Belgium";
          auto_locate = false;
          custom_schedule = false;
        };

        shell = {
          avatar_path = ./../../assets/avatar.jpg;
          screen_time_enabled = false;
          clipboard_enabled = false;
          telemetry_enabled = false;
          time_format = "{:%H:%M}";
          date_format = "%x, %A";

          animation = {
            enabled = true;
            speed = 1.0;
          };

          panel = {
            border_color = "outline_variant";
            border_width = 1.0;
            borders = true;
            clipboard_placement = "floating";
            clipboard_position = "center";
            control_center_placement = "attached";
            control_center_position = "auto";
            floating_layer = "overlay";
            floating_offset = 8;
            launcher_placement = "floating";
            launcher_position = "center";
            list_item_background = false;
            open_near_click_clipboard = false;
            open_near_click_control_center = true;
            open_near_click_launcher = false;
            open_near_click_session = false;
            open_near_click_wallpaper = false;
            polkit_placement = "floating";
            polkit_position = "center";
            session_placement = "attached";
            session_position = "auto";
            shadow = true;
            transparency_mode = "glass";
            wallpaper_placement = "attached";
            wallpaper_position = "auto";
            wallpaper_show_names = true;
          };
        };

        theme = {
          builtin = "Catppuccin";
          mode = "dark";
          pure_black_dark = true;
        };
      };
    };
  };
}