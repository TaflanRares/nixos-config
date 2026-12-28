{ inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
    inputs.umbriel.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    settings = {

      # Plugins
      plugins = {
        enabled = [
          "noctalia/mpvpaper"
          "prponkshe/umbriel-displays"
        ];
      };

      plugin_settings."noctalia/mpvpaper" = {
        video_directory = "/home/rares/Pictures/Wallpapers/animatedWallpapers";
      };

      # Accessibility
      accessibility = {
        ui_scale = 1.05;
      };

      # Bar
      bar.default = {
        position = "top";
        thickness = 22;
        margin_ends = 0;
        margin_edge = 0;
        margin_opposite_edge = 0;
        padding = 8;
        widget_spacing = 4;
        radius = 0;
        background_opacity = 0.78;
        capsule = false;

        start = [
          "mpvpaper"
          "left_side_spacer"
          "tray"
          "left_spacer"
          "workspaces"
        ];

        center = [
          "clock"
        ];

        end = [
          "group:g1"
          "right_spacer"
          "ram"
          "right_spacer_2"
          "battery"
          "right_side_spacer"
        ];

        capsule_group = [
          {
            id = "g1";
            enabled = true;
            accordion = false;
            accordion_direction = "end";
            fill = "surface_container";
            members = [
              "audio_visualizer"
              "volume"
            ];
            opacity = 0.25;
            padding = 6;
          }
        ];
      };

      # Control Center
      control_center = {
        hidden_tabs = [
          "media"
          "screen-time"
        ];

        calendar = {
          show_events_card = false;
        };

        shortcuts = [
          { type = "wifi"; }
          { type = "bluetooth"; }
          { type = "notification"; }
          { type = "mic_mute"; }
          { type = "clipboard"; }
        ];
      };

      # Power profile Hooks
      hooks = {
        battery_charging = "powerprofilesctl set balanced";
        battery_plugged = "powerprofilesctl set balanced";
        battery_discharging = "powerprofilesctl set power-saver";
      };

      # Idle
      idle = {
        behavior_order = [
          "lock"
          "screen-off"
          "lock-and-suspend"
        ];

        behavior.lock = {
          action = "lock";
          enabled = true;
          timeout = 900;
        };

        behavior.screen-off = {
          action = "screen_off";
          enabled = true;
          timeout = 300;
        };

        behavior.lock-and-suspend = {
          action = "lock_and_suspend";
          enabled = true;
          timeout = 1800;
        };
      };

      # Lockscreen
      lockscreen = {
        blur_intensity = 0.45;
        fingerprint = false;
      };

      lockscreen_widgets = {
        enabled = false;
        schema_version = 2;
        widget_order = [
          "lockscreen-login-box@eDP-1"
        ];

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        widget."lockscreen-login-box@eDP-1" = {
          box_height = 196;
          box_width = 810;
          cx = 960;
          cy = 898;
          output = "eDP-1";
          placement_height = 1080;
          placement_width = 1920;
          rotation = 0;
          type = "login_box";

          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
        };
      };

      # Shell
      shell = {
        avatar_path = "/home/rares/Pictures/Fastfetch/KlimtGarden.jpg";

        corner_radius_scale = 0.0;

        font_family = "JetBrainsMono Nerd Font Mono";

        polkit_agent = true;

        settings_window_translucent = true;

        animation = {
          speed = 1.5;
        };

        greeter_sync = {
          auto_sync = true;
        };

        launcher = {
          compact = true;

          pinned = [
            "zen-beta"
            "steam"
            "kitty"
          ];
        };

        panel = {
          clipboard_placement = "attached";
          open_near_click_clipboard = true;
          transparency_mode = "glass";
        };

        screenshot = {
          directory = "/home/rares/Pictures/screenshots";
        };

        session.actions = [
          {
            action = "lock";
            countdown_seconds = 0;
            enabled = true;
            shortcut = "1";
            variant = "default";
          }

          {
            action = "logout";
            countdown_seconds = 0;
            enabled = false;
            shortcut = "2";
            variant = "default";
          }

          {
            action = "lock_and_suspend";
            countdown_seconds = 0;
            enabled = true;
            shortcut = "3";
            variant = "default";
          }

          {
            action = "reboot";
            countdown_seconds = 0;
            enabled = true;
            shortcut = "4";
            variant = "default";
          }

          {
            action = "shutdown";
            countdown_seconds = 0;
            enabled = true;
            shortcut = "5";
            variant = "destructive";
          }
        ];
      };

      # Theme
      theme = {
        source = "community";
        community_palette = "Vesper";
        mode = "dark";
        templates = {
          enable_builtin_templates = true;
          builtin_ids = [ "umbriel" ];
        };
      };

      # Widgets
      widget.active_window = {
        display = "icon_only";
        icon_color = "secondary";
        icon_size = 18;
        max_length = 40;
        min_length = 0;
        show_empty_label = true;
      };

      widget.audio_visualizer = {
        bands = 10;
        color_2 = "secondary";
        width = 50;

        actions.left = "panel-toggle control-center audio";
      };

      widget.clock.actions.left =
        "panel-toggle control-center home";

      widget.left_side_spacer = {
        length = 10;
        type = "spacer";
      };

      widget.left_spacer = {
        length = 10;
        type = "spacer";
      };

      widget.mpvpaper = {
        type = "noctalia/mpvpaper:mpvpaper";
      };

      widget.ram = {
        stat = "ram_pct";
        visualization = "none";
      };

      widget.right_side_spacer = {
        length = 10;
        type = "spacer";
      };

      widget.right_spacer = {
        length = 8;
        type = "spacer";
      };

      widget.right_spacer_2 = {
        length = 11;
        type = "spacer";
      };

      widget.tray = {
        drawer = true;
      };
    };
  };

  programs.umbriel = let
    defaultKeybinds = (builtins.fromTOML (builtins.readFile "${inputs.umbriel}/examples/config.toml")).keybinds;
  in {
    enable = true;
    settings = {
      general.autostart = [ "noctalia" ];
      input.touchpad.natural_scroll = true;
      appearance = {
        border_width = 1;
        corner_radius = 0;
        blur = {
          enabled = true;
          optimized = true;
          passes = 4;
          radius = 12;
          noise = 0.05;
          brightness = 0.9;
          contrast = 0.9;
          saturation = 1.1;
        };
      };

      layer_rule = [
        {
          match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$";
          blur = true;
          blur_ignore_alpha = 0.6;
          blur_optimized = false;
        }
      ];

      layout = {
        gap = 0;
        mode = "dwindle";
      };

      include.optional.files = [
        "/home/rares/.config/umbriel/noctalia.toml"
        "/home/rares/.config/umbriel/outputs.toml"
      ];

      keybinds = (builtins.removeAttrs defaultKeybinds [ "Mod" ]) // {
        "Mod+R" = "spawn noctalia msg panel-toggle launcher";
        "Mod+Q" = "spawn kitty";
        "Mod+E" = "spawn kitty -e yazi";
        "Mod+C" = "window-close";
        "Mod+Print" = "spawn noctalia msg screenshot-fullscreen"; 
        "Mod+Shift+Print" = "spawn noctalia msg screenshot-region";
      };

      window_rule = [
        {
          match.is_fullscreen = true;
          border_width = 0;
        }
        {
          match.is_maximized_to_edges = true;
          border_width = 0;
        }
        {
          match.is_alone = true;
          default_maximize = true;
        }
      ];
    };
  };
}
