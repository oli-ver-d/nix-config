{
  self,
  inputs,
  ...
}: {
  # Umbriel compositor config, written in Nix and rendered to
  # ~/.config/umbriel/config.toml by umbriel's own home-manager module.
  # Check with `umbriel config validate`; list keys with `umbriel config schema`.
  # Starter config: mirrors the core Hyprland binds, everything else is Umbriel defaults.
  flake.homeModules.umbriel = {lib, ...}: let
    noctalia = "noctalia msg";
    media = action: {
      inherit action;
      allow_when_locked = true;
    };
  in {
    imports = [inputs.umbriel.homeModules.default];

    programs.umbriel = {
      enable = true;
      settings = {
        general.autostart = ["noctalia"];
        input.keyboard.layout = "gb";

        output = {
          eDP-1 = {
            mode = "1920x1200@59.95";
            position = [0 0];
            scale = 1;
          };
          DP-3 = {
            mode = "1920x1080@75.03";
            position = [1920 0];
            scale = 1;
          };
        };

        keybinds = {
          "Mod+Q" = "spawn kitty";
          "Mod+C" = "window-close";
          "Mod+E" = "spawn luciole";
          "Mod+F" = "spawn firefox";
          "Mod+Shift+M" = "spawn mullvad-vpn";
          "Mod+D" = "spawn ${noctalia} panel-toggle launcher";
          "Mod+A" = "spawn ${noctalia} panel-toggle launcher /win";
          "Mod+X" = "spawn ${noctalia} panel-toggle session";
          "Alt+Shift+S" = ''spawn grim -g "$(slurp)" - | wl-copy'';
          "Alt+Shift+A" = "spawn grim - | wl-copy";

          "Mod+Left" = "window-focus-left";
          "Mod+Right" = "window-focus-right";
          "Mod+Up" = "window-focus-up";
          "Mod+Down" = "window-focus-down";

          "Mod+S" = "scratchpad-toggle default";
          "Mod+Shift+S" = "window-move-to-scratchpad";

          "XF86AudioRaiseVolume" = media "spawn wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+";
          "XF86AudioLowerVolume" = media "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
          "XF86AudioMute" = media "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          "XF86AudioMicMute" = media "spawn wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
          "XF86MonBrightnessUp" = media "spawn brightnessctl s 10%+";
          "XF86MonBrightnessDown" = media "spawn brightnessctl s 10%-";
          "XF86AudioNext" = (media "spawn playerctl next") // {repeat = false;};
          "XF86AudioPlay" = (media "spawn playerctl play-pause") // {repeat = false;};
          "XF86AudioPause" = (media "spawn playerctl play-pause") // {repeat = false;};
          "XF86AudioPrev" = (media "spawn playerctl previous") // {repeat = false;};
        };
      };
    };
  };
}
