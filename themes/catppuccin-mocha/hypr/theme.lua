-- ## name:     Catppuccin Mocha 🌿
-- ## author:   Pocco81 (https://github.com/Pocco81)
-- ## license:  MIT
-- ## upstream: https://github.com/catppuccin/hyprland/blob/main/themes/lua/mocha.lua
-- ## blurb:    Soothing pastel theme for the high-spirited!

local colors = {}
colors.rosewater = "rgb(f5e0dc)" -- #f5e0dc
colors.rosewaterAlpha = "f5e0dc" -- #f5e0dc

colors.flamingo = "rgb(f2cdcd)" -- #f2cdcd
colors.flamingoAlpha = "f2cdcd" -- #f2cdcd

colors.pink = "rgb(f5c2e7)" -- #f5c2e7
colors.pinkAlpha = "f5c2e7" -- #f5c2e7

colors.mauve = "rgb(cba6f7)" -- #cba6f7
colors.mauveAlpha = "cba6f7" -- #cba6f7

colors.red = "rgb(f38ba8)" -- #f38ba8
colors.redAlpha = "f38ba8" -- #f38ba8

colors.maroon = "rgb(eba0ac)" -- #eba0ac
colors.maroonAlpha = "eba0ac" -- #eba0ac

colors.peach = "rgb(fab387)" -- #fab387
colors.peachAlpha = "fab387" -- #fab387

colors.yellow = "rgb(f9e2af)" -- #f9e2af
colors.yellowAlpha = "f9e2af" -- #f9e2af

colors.green = "rgb(a6e3a1)" -- #a6e3a1
colors.greenAlpha = "a6e3a1" -- #a6e3a1

colors.teal = "rgb(94e2d5)" -- #94e2d5
colors.tealAlpha = "94e2d5" -- #94e2d5

colors.sky = "rgb(89dceb)" -- #89dceb
colors.skyAlpha = "89dceb" -- #89dceb

colors.sapphire = "rgb(74c7ec)" -- #74c7ec
colors.sapphireAlpha = "74c7ec" -- #74c7ec

colors.blue = "rgb(89b4fa)" -- #89b4fa
colors.blueAlpha = "89b4fa" -- #89b4fa

colors.lavender = "rgb(b4befe)" -- #b4befe
colors.lavenderAlpha = "b4befe" -- #b4befe

colors.text = "rgb(cdd6f4)" -- #cdd6f4
colors.textAlpha = "cdd6f4" -- #cdd6f4

colors.subtext1 = "rgb(bac2de)" -- #bac2de
colors.subtext1Alpha = "bac2de" -- #bac2de

colors.subtext0 = "rgb(a6adc8)" -- #a6adc8
colors.subtext0Alpha = "a6adc8" -- #a6adc8

colors.overlay2 = "rgb(9399b2)" -- #9399b2
colors.overlay2Alpha = "9399b2" -- #9399b2

colors.overlay1 = "rgb(7f849c)" -- #7f849c
colors.overlay1Alpha = "7f849c" -- #7f849c

colors.overlay0 = "rgb(6c7086)" -- #6c7086
colors.overlay0Alpha = "6c7086" -- #6c7086

colors.surface2 = "rgb(585b70)" -- #585b70
colors.surface2Alpha = "585b70" -- #585b70

colors.surface1 = "rgb(45475a)" -- #45475a
colors.surface1Alpha = "45475a" -- #45475a

colors.surface0 = "rgb(313244)" -- #313244
colors.surface0Alpha = "313244" -- #313244

colors.base = "rgb(1e1e2e)" -- #1e1e2e
colors.baseAlpha = "1e1e2e" -- #1e1e2e

colors.mantle = "rgb(181825)" -- #181825
colors.mantleAlpha = "181825" -- #181825

colors.crust = "rgb(11111b)" -- #11111b
colors.crustAlpha = "11111b" -- #11111b

colors.primary = colors.blue
colors.surface = colors.base
colors.onSurface = colors.text
colors.secondary = colors.lavender
colors.onSecondary = colors.base
colors.error = colors.red
colors.onError = colors.base

local function apply_theme()
	hl.config({
		general = {
			col = {
				active_border = colors.primary,
				inactive_border = colors.surface,
			},
		},
		group = {
			col = {
				border_active = colors.secondary,
				border_inactive = colors.surface,
				border_locked_active = colors.error,
				border_locked_inactive = colors.surface,
			},

			groupbar = {
				col = {
					active = colors.secondary,
					inactive = colors.surface,
					locked_active = colors.error,
					locked_inactive = colors.surface,
				},
				text_color = colors.onSecondary,
				text_color_inactive = colors.onSurface,
				text_color_locked_active = colors.onError,
				text_color_locked_inactive = colors.onSurface,
			},
		},
	})
end

return {
	colors = colors,
	apply_theme = apply_theme,
}
