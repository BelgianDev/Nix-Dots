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

        backdrop = {
          blur_intensity = 0.5;
          enable = false;
          tint_intensity = 0.3;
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

        calendar = {
          enable = false;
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

        bar = {
          order = [ "widgets" ];

          widgets = {
            auto_hide = false;
            auto_hide_delay_ms = 0;
            background_opacity = 0.75;
            border = "outline";
            border_width = 0.0;
            capsule = false;
            capsule_border_width = 1.0;
            capsule_fill = "surface_variant";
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

        shell = {
          app_icon_colorize = false;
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
        };

        wallpaper.enable = false;

        theme = {
          builtin = "Catppuccin";
          mode = "dark";
          pure_black_dark = true;
        };
      };
    };
  };
}