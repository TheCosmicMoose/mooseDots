---------------------
--- LOOK AND FEEL ---
---------------------

--Window Styling--
hl.config({
	general = {
		gaps_in = 2,
		gaps_out = 10,

		border_size = 2,

		col = {
			active_border = {colors = {"rgba(cc241dee)", "rgba(fb4934ee)"}, angle = 45 },
			inactive_border = "rgba(282828aa)",
		},

		resize_on_border = true,
		allow_tearing = false,
		
		layout = "dwindle",
	},
	decoration = {
		rounding =  10,
		rounding_power = 2,
		
		active_opacity = 0.9,
		inactive_opacity = 0.8,

		shadow = {
			enabled = false,
		},
		
		blur = {
			enabled = true,
			size = 6,
			passes = 3,
			vibrancy = 0.2,
			ignore_opacity = true,
			new_optimizations = true,
		},
	},
	
	animations = {
		enabled = true,
	},
})
