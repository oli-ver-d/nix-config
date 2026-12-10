{
  self,
  inputs,
  ...
}: {
  # Hyprland (>= 0.57) config, written in Nix and rendered to
  # ~/.config/hypr/hyprland.lua by home-manager's hyprland module.
  # Each `settings.<name>` becomes `hl.<name>(...)`; lists emit one call per element.
  flake.homeModules.hyprland = {lib, ...}: let
    lua = lib.generators.mkLuaInline;
    exec = cmd: lua "hl.dsp.exec_cmd(${lib.generators.toLua {} cmd})";
    call = args: {_args = args;};

    terminal = "kitty";
    fileManager = "luciole";
    browser = "firefox";
    noctalia = "noctalia msg";

    mainMod = "SUPER";
    key = mods: k:
      if mods == ""
      then k
      else "${mods} + ${k}";
    super = key mainMod;
    superShift = key "${mainMod} + SHIFT";

    # { arrow, vim key, direction }
    directions = [
      ["left" "h" "left"]
      ["right" "l" "right"]
      ["up" "k" "up"]
      ["down" "j" "down"]
    ];

    directionBinds = lib.concatMap (d: let
      dir = lib.elemAt d 2;
    in
      lib.concatMap (k: [
        (call [(super k) (lua ''hl.dsp.focus({ direction = "${dir}" })'')])
        (call [(superShift k) (lua ''hl.dsp.window.move({ direction = "${dir}" })'')])
      ]) (lib.take 2 d))
    directions;

    workspaceBinds = lib.concatMap (i: let
      k = toString (lib.mod i 10);
      ws = toString i;
    in [
      (call [(super k) (lua "hl.dsp.focus({ workspace = ${ws} })")])
      (call [(superShift k) (lua "hl.dsp.window.move({ workspace = ${ws} })")])
    ]) (lib.range 1 10);

    el = {
      locked = true;
      repeating = true;
    };
    l = {locked = true;};

    # { arrow, vim key, x, y }
    resizeSteps = [
      ["right" "l" 10 0]
      ["left" "h" (-10) 0]
      ["up" "k" 0 (-10)]
      ["down" "j" 0 10]
    ];
  in {
    wayland.windowManager.hyprland = {
      enable = true;
      configType = "lua";
      # Hyprland + portal are installed by the NixOS module (programs.hyprland)
      package = null;
      portalPackage = null;
      systemd.enable = false;

      settings = {
        monitor = [
          {
            output = "eDP-1";
            mode = "1920x1200@59.95";
            position = "0x0";
            scale = 1;
          }
          {
            output = "DP-3";
            mode = "1920x1080@75.03";
            position = "1920x0";
            scale = 1;
          }
        ];

        on = call [
          "hyprland.start"
          (lua ''
            function()
              hl.exec_cmd("noctalia")
            end'')
        ];

        env = [
          (call ["XCURSOR_SIZE" "24"])
          (call ["HYPRCURSOR_SIZE" "24"])
        ];

        config = {
          general = {
            gaps_in = 5;
            gaps_out = 10;
            border_size = 1;
            col = {
              active_border = "rgba(FFFFFFaa)";
              inactive_border = "rgba(595959aa)";
            };
            resize_on_border = false;
            allow_tearing = false;
            layout = "dwindle";
          };

          decoration = {
            rounding = 20;
            rounding_power = 2;
            active_opacity = 1.0;
            inactive_opacity = 1.0;
            shadow = {
              enabled = true;
              range = 4;
              render_power = 3;
              color = lua "0xee1a1a1a";
            };
            blur = {
              enabled = true;
              size = 3;
              passes = 2;
              vibrancy = 0.1696;
            };
          };

          animations.enabled = true;
          dwindle.preserve_split = true;
          master.new_status = "slave";

          misc = {
            force_default_wallpaper = -1;
            disable_hyprland_logo = true;
          };

          input = {
            kb_layout = "gb";
            kb_variant = "";
            kb_model = "";
            kb_options = "";
            kb_rules = "";
            follow_mouse = 1;
            sensitivity = 0;
            touchpad.natural_scroll = true;
          };
        };

        curve = lib.mapAttrsToList (name: points:
          call [
            name
            {
              type = "bezier";
              inherit points;
            }
          ]) {
          easeOutQuint = [[0.23 1] [0.32 1]];
          easeInOutCubic = [[0.65 0.05] [0.36 1]];
          linear = [[0 0] [1 1]];
          almostLinear = [[0.5 0.5] [0.75 1]];
          quick = [[0.15 0] [0.1 1]];
        };

        animation = map (a: {enabled = true;} // a) [
          {
            leaf = "global";
            speed = 10;
            bezier = "default";
          }
          {
            leaf = "border";
            speed = 5.39;
            bezier = "easeOutQuint";
          }
          {
            leaf = "windows";
            speed = 4.79;
            bezier = "easeOutQuint";
          }
          {
            leaf = "windowsIn";
            speed = 4.1;
            bezier = "easeOutQuint";
            style = "popin 87%";
          }
          {
            leaf = "windowsOut";
            speed = 1.49;
            bezier = "linear";
            style = "popin 87%";
          }
          {
            leaf = "fadeIn";
            speed = 1.73;
            bezier = "almostLinear";
          }
          {
            leaf = "fadeOut";
            speed = 1.46;
            bezier = "almostLinear";
          }
          {
            leaf = "fade";
            speed = 3.03;
            bezier = "quick";
          }
          {
            leaf = "layers";
            speed = 3.81;
            bezier = "easeOutQuint";
          }
          {
            leaf = "layersIn";
            speed = 4;
            bezier = "easeOutQuint";
            style = "fade";
          }
          {
            leaf = "layersOut";
            speed = 1.5;
            bezier = "linear";
            style = "fade";
          }
          {
            leaf = "fadeLayersIn";
            speed = 1.79;
            bezier = "almostLinear";
          }
          {
            leaf = "fadeLayersOut";
            speed = 1.39;
            bezier = "almostLinear";
          }
          {
            leaf = "workspaces";
            speed = 1.94;
            bezier = "almostLinear";
            style = "fade";
          }
          {
            leaf = "workspacesIn";
            speed = 1.21;
            bezier = "almostLinear";
            style = "fade";
          }
          {
            leaf = "workspacesOut";
            speed = 1.94;
            bezier = "almostLinear";
            style = "fade";
          }
        ];

        # Example per-device config
        device = {
          name = "epic-mouse-v1";
          sensitivity = -0.5;
        };

        bind =
          [
            (call [(super "Q") (exec terminal)])
            (call [(super "C") (lua "hl.dsp.window.close()")])
            (call [(super "M") (lua "hl.dsp.exit()")])
            (call [(superShift "M") (exec "mullvad-vpn")])
            (call [(super "E") (exec fileManager)])
            (call [(super "F") (exec browser)])
            (call [(super "V") (lua ''hl.dsp.window.float({ action = "toggle" })'')])
            (call [(super "D") (exec "${noctalia} panel-toggle launcher")])
            (call [(super "A") (exec "${noctalia} panel-toggle launcher /win")])
            (call [(super "X") (exec "${noctalia} panel-toggle session")])
            (call ["ALT + SHIFT + S" (exec ''grim -g "$(slurp)" - | wl-copy'')])
            (call ["ALT + SHIFT + A" (exec "grim - | wl-copy")])
            (call [(super "P") (lua "hl.dsp.window.pseudo()")]) # dwindle
            (call ["ALT + J" (lua ''hl.dsp.layout("togglesplit")'')]) # dwindle
          ]
          # Move focus / windows with mainMod (+ SHIFT) + arrows or hjkl
          ++ directionBinds
          # Switch workspaces / move active window with mainMod (+ SHIFT) + [0-9]
          ++ workspaceBinds
          ++ [
            # Special workspace (scratchpad)
            (call [(super "S") (lua ''hl.dsp.workspace.toggle_special("magic")'')])
            (call [(superShift "S") (lua ''hl.dsp.window.move({ workspace = "special:magic" })'')])

            # Cycle existing workspaces with mainMod + scroll / tab
            (call [(super "mouse_down") (lua ''hl.dsp.focus({ workspace = "e+1" })'')])
            (call [(super "TAB") (lua ''hl.dsp.focus({ workspace = "e+1" })'')])
            (call [(super "mouse_up") (lua ''hl.dsp.focus({ workspace = "e-1" })'')])
            (call [(superShift "TAB") (lua ''hl.dsp.focus({ workspace = "e-1" })'')])

            # Move/resize windows with mainMod + LMB/RMB and dragging
            (call [(super "mouse:272") (lua "hl.dsp.window.drag()") {mouse = true;}])
            (call [(super "mouse:273") (lua "hl.dsp.window.resize()") {mouse = true;}])

            # Keyboard resize submap
            (call [(super "R") (lua ''hl.dsp.submap("resize")'')])

            # Laptop multimedia keys for volume and LCD brightness
            (call ["XF86AudioRaiseVolume" (exec "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+") el])
            (call ["XF86AudioLowerVolume" (exec "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-") el])
            (call ["XF86AudioMute" (exec "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle") el])
            (call ["XF86AudioMicMute" (exec "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle") el])
            (call ["XF86MonBrightnessUp" (exec "brightnessctl s 10%+") el])
            (call ["XF86MonBrightnessDown" (exec "brightnessctl s 10%-") el])

            # Requires playerctl
            (call ["XF86AudioNext" (exec "playerctl next") l])
            (call ["XF86AudioPause" (exec "playerctl play-pause") l])
            (call ["XF86AudioPlay" (exec "playerctl play-pause") l])
            (call ["XF86AudioPrev" (exec "playerctl previous") l])
          ];

        window_rule = [
          {
            # Ignore maximize requests from all apps
            name = "suppress-maximize-events";
            match.class = ".*";
            suppress_event = "maximize";
          }
          {
            # Fix some dragging issues with XWayland
            name = "fix-xwayland-drags";
            match = {
              class = "^$";
              title = "^$";
              xwayland = true;
              float = true;
              fullscreen = false;
              pin = false;
            };
            no_focus = true;
          }
          {
            name = "move-hyprland-run";
            match.class = "hyprland-run";
            move = "20 monitor_h-120";
            float = true;
          }
        ];
      };

      submaps.resize.settings = {
        bind =
          lib.concatMap (s: let
            x = toString (lib.elemAt s 2);
            y = toString (lib.elemAt s 3);
          in
            map (k:
              call [
                k
                (lua "hl.dsp.window.resize({ x = ${x}, y = ${y}, relative = true })")
                {repeating = true;}
              ]) (lib.take 2 s))
          resizeSteps
          ++ [(call ["escape" (lua ''hl.dsp.submap("reset")'')])];
      };
    };
  };
}
