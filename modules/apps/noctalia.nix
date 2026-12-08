{
  self,
  inputs,
  ...
}: {
  flake.homeModules.noctalia = {
    pkgs,
    lib,
    ...
  }: {
    imports = [
      inputs.noctalia.homeModules.default
    ];

    # Noctalia v5 config (TOML). Only non-default values are set here.
    # Full schema: `noctalia config export full`, or example.toml in the noctalia source.
    # Validate locally: `noctalia config validate ~/.config/noctalia/config.toml`
    programs.noctalia = {
      enable = true;
      settings = {
        shell = {
          avatar_path = "/home/hitec/.face";
          telemetry_enabled = false;
        };

        bar.order = ["main"];
        bar.main = {
          position = "top";
          # v4 "floating" bar with 4px margins
          margin_edge = 4;
          margin_ends = 4;
          background_opacity = 0.93;
          widget_spacing = 6;
          capsule = false;
          start = ["control-center" "network" "bluetooth" "media"];
          center = ["workspaces"];
          # VPN status is now shown by the network widget (widget.network.vpn_status)
          end = ["battery" "volume" "clock"];
        };

        # NixOS snowflake in place of the default control-center glyph
        # (Tabler has no brand-nixos icon, so use the official SVG).
        widget.control-center = {
          custom_image = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
          custom_image_colorize = false;
        };

        widget.clock = {
          format = "{:%H:%M}";
          tooltip_format = "{:%H:%M %a, %b %d}";
        };

        dock.enabled = false;

        control_center.shortcuts = [
          {type = "wifi";}
          {type = "bluetooth";}
          {type = "wallpaper";}
          {type = "notification";}
          {type = "power_profile";}
          {type = "caffeine";}
        ];

        wallpaper = {
          enabled = true;
          directory = "/home/hitec/dotfiles/wallpapers";
          fill_mode = "crop";
          transition = ["fade" "disc" "stripes" "wipe" "pixel" "honeycomb"];
          transition_duration = 1500;
          # v4 kept the selection in ~/.cache/noctalia/wallpapers.json, which v5 ignores
          default.path = "/home/hitec/dotfiles/wallpapers/creation_of_adam.jpg";
        };

        theme = {
          mode = "dark";
          source = "builtin";
          # v5 builtins: Ayu Catppuccin Dracula Eldritch Gruvbox Kanagawa Noctalia Nord "Rosé Pine" Tokyo-Night
          builtin = "Tokyo-Night";
        };

        location = {
          auto_locate = false;
          address = "Preston";
        };

        weather = {
          enabled = true;
          unit = "celsius";
          effects = true;
        };

        osd.position = "top_right";

        idle = {
          pre_action_fade_seconds = 5.0;
          behavior = {
            "screen-off" = {
              action = "screen_off";
              timeout = 300;
              enabled = true;
            };
            lock = {
              action = "lock";
              timeout = 360;
              enabled = true;
            };
            "lock-and-suspend" = {
              action = "lock_and_suspend";
              timeout = 1800;
              enabled = true;
            };
          };
        };
      };
    };
  };
}
