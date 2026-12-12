local env = {
"HYPRCURSOR_SIZE,24",
"HYPRCURSOR_THEME,",
"XCURSOR_THEME,Breeze",	
"XCURSOR_SIZE,24",
}

for _, item in ipairs(env) do
    local key, value = item:match("^([^,]+),(.+)$")
    if key and value then
        hl.env(key, value)
    end
end
hl.config({
    general = {
        gaps_in = 1.5,
        gaps_out = 5,
        border_size = 0,
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
	col = {
    },
    },

    decoration = {
        rounding = 15,
        shadow = {
            enabled = false,
        },
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        fullscreen_opacity = 1.0,
        blur = {
            enabled = true,
            size = 2,
            passes = 2,
            new_optimizations = true,
            ignore_opacity = false,
            xray = false,
            special = true,
        },
    },
})
