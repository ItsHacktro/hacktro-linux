local config_dir = (os.getenv("HOME") or "") .. "/.config/hypr"
package.path = table.concat({
    config_dir .. "/?.lua",
    config_dir .. "/?/init.lua",
    package.path,
}, ";")

-- Clear cached modules so they re-execute on reload (ensures binds/rules re-register)
for _, mod in ipairs({"monitors", "inputs", "keybind", "windowrules", "animations", "themes.theme"}) do
    package.loaded[mod] = nil
end

require("monitors")
require("startup")
require("inputs")
require("keybind")
require("windowrules")
require("animations")
require("themes.theme")


hl.config({
    general = {
	layout = "dwindle",
        snap = {
            enabled = true,
        },
    },


    dwindle = {
        smart_split = true,
        preserve_split = true,
        use_active_for_splits = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        vrr = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        anr_missed_pings = 5,
        allow_session_lock_restore = true,
    },

    xwayland = {
        force_zero_scaling = true,
    },
	
    gestures = {
    workspace_swipe_distance = 150,
    workspace_swipe_cancel_ratio = 0.3,
    workspace_swipe_min_speed_to_force = 20,
    workspace_swipe_direction_lock = true,
    workspace_swipe_direction_lock_threshold = 15,
},

	
})


hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",

})




-- For Noctalia Color templates
require("noctalia").apply_theme()
