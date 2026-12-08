-- Hyprland config (Lua, Hyprland >= 0.57)
-- https://wiki.hypr.land/configuring/
-- API stubs: <hyprland pkg>/share/hypr/stubs/hl.meta.lua

------------------
---- MONITORS ----
------------------

hl.monitor({ output = "eDP-1", mode = "1920x1200@59.95", position = "0x0",    scale = 1 })
hl.monitor({ output = "DP-3",  mode = "1920x1080@75.03", position = "1920x0", scale = 1 })


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "luciole"
local browser     = "firefox"
local noctalia    = "noctalia msg"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("bash ~/.config/hypr/start.sh")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,

        border_size = 1,

        col = {
            active_border   = "rgba(FFFFFFaa)",
            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = false,
        allow_tearing    = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 20,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 2,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "slave",
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = true,
    },

    input = {
        kb_layout  = "gb",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity  = 0,

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

-- Example per-device config
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"
local function key(mods, k)
    if mods == "" then return k end
    return mods .. " + " .. k
end

hl.bind(key(mainMod, "Q"),           hl.dsp.exec_cmd(terminal))
hl.bind(key(mainMod, "C"),           hl.dsp.window.close())
hl.bind(key(mainMod, "M"),           hl.dsp.exit())
hl.bind(key(mainMod .. " + SHIFT", "M"), hl.dsp.exec_cmd("mullvad-vpn"))
hl.bind(key(mainMod, "E"),           hl.dsp.exec_cmd(fileManager))
hl.bind(key(mainMod, "F"),           hl.dsp.exec_cmd(browser))
hl.bind(key(mainMod, "W"),           hl.dsp.exec_cmd(terminal .. " spotify_player"))
hl.bind(key(mainMod, "V"),           hl.dsp.window.float({ action = "toggle" }))
hl.bind(key(mainMod, "D"),           hl.dsp.exec_cmd(noctalia .. " panel-toggle launcher"))
hl.bind(key(mainMod, "A"),           hl.dsp.exec_cmd(noctalia .. " panel-toggle launcher /win"))
hl.bind(key(mainMod, "X"),           hl.dsp.exec_cmd(noctalia .. " panel-toggle session"))
hl.bind("ALT + SHIFT + S",           hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind("ALT + SHIFT + A",           hl.dsp.exec_cmd("grim - | wl-copy"))
hl.bind(key(mainMod, "P"),           hl.dsp.window.pseudo())            -- dwindle
hl.bind("ALT + J",                   hl.dsp.layout("togglesplit"))      -- dwindle

-- Move focus / windows with mainMod (+ SHIFT) + arrows or hjkl
local directions = {
    { "left",  "h", "left"  },
    { "right", "l", "right" },
    { "up",    "k", "up"    },
    { "down",  "j", "down"  },
}
for _, d in ipairs(directions) do
    local arrow, vim, dir = d[1], d[2], d[3]
    for _, k in ipairs({ arrow, vim }) do
        hl.bind(key(mainMod, k),              hl.dsp.focus({ direction = dir }))
        hl.bind(key(mainMod .. " + SHIFT", k), hl.dsp.window.move({ direction = dir }))
    end
end

-- Switch workspaces / move active window with mainMod (+ SHIFT) + [0-9]
for i = 1, 10 do
    local k = tostring(i % 10)
    hl.bind(key(mainMod, k),               hl.dsp.focus({ workspace = i }))
    hl.bind(key(mainMod .. " + SHIFT", k), hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(key(mainMod, "S"),           hl.dsp.workspace.toggle_special("magic"))
hl.bind(key(mainMod .. " + SHIFT", "S"), hl.dsp.window.move({ workspace = "special:magic" }))

-- Cycle existing workspaces with mainMod + scroll / tab
hl.bind(key(mainMod, "mouse_down"),        hl.dsp.focus({ workspace = "e+1" }))
hl.bind(key(mainMod, "TAB"),               hl.dsp.focus({ workspace = "e+1" }))
hl.bind(key(mainMod, "mouse_up"),          hl.dsp.focus({ workspace = "e-1" }))
hl.bind(key(mainMod .. " + SHIFT", "TAB"), hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(key(mainMod, "mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(key(mainMod, "mouse:273"), hl.dsp.window.resize(), { mouse = true })

-- Keyboard resize submap
hl.bind(key(mainMod, "R"), hl.dsp.submap("resize"))
hl.define_submap("resize", function()
    local steps = {
        { "right", "l",  10,   0 },
        { "left",  "h", -10,   0 },
        { "up",    "k",   0, -10 },
        { "down",  "j",   0,  10 },
    }
    for _, s in ipairs(steps) do
        for _, k in ipairs({ s[1], s[2] }) do
            hl.bind(k, hl.dsp.window.resize({ x = s[3], y = s[4], relative = true }), { repeating = true })
        end
    end
    hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Laptop multimedia keys for volume and LCD brightness
local el = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), el)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      el)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     el)
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   el)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 10%+"),                           el)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"),                           el)

-- Requires playerctl
local l = { locked = true }
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       l)
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   l)


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    -- Ignore maximize requests from all apps
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})
