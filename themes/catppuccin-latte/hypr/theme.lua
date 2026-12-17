-- name:     Catppuccin Latte 🌻
-- author:   Pocco81 (https://github.com/Pocco81)
-- license:  colors.T
-- upstream: https://github.com/catppuccin/hyprland/blob/main/themes/lua/latte.lua
-- blurb:    Soothing pastel theme for the high-spirited!

local colors = {}
colors.rosewater = "rgb(dc8a78)" -- #dc8a78
colors.rosewaterAlpha = "dc8a78" -- #dc8a78

colors.flamingo = "rgb(dd7878)" -- #dd7878
colors.flamingoAlpha = "dd7878" -- #dd7878

colors.pink = "rgb(ea76cb)" -- #ea76cb
colors.pinkAlpha = "ea76cb" -- #ea76cb

colors.mauve = "rgb(8839ef)" -- #8839ef
colors.mauveAlpha = "8839ef" -- #8839ef

colors.red = "rgb(d20f39)" -- #d20f39
colors.redAlpha = "d20f39" -- #d20f39

colors.maroon = "rgb(e64553)" -- #e64553
colors.maroonAlpha = "e64553" -- #e64553

colors.peach = "rgb(fe640b)" -- #fe640b
colors.peachAlpha = "fe640b" -- #fe640b

colors.yellow = "rgb(df8e1d)" -- #df8e1d
colors.yellowAlpha = "df8e1d" -- #df8e1d

colors.green = "rgb(40a02b)" -- #40a02b
colors.greenAlpha = "40a02b" -- #40a02b

colors.teal = "rgb(179299)" -- #179299
colors.tealAlpha = "179299" -- #179299

colors.sky = "rgb(04a5e5)" -- #04a5e5
colors.skyAlpha = "04a5e5" -- #04a5e5

colors.sapphire = "rgb(209fb5)" -- #209fb5
colors.sapphireAlpha = "209fb5" -- #209fb5

colors.blue = "rgb(1e66f5)" -- #1e66f5
colors.blueAlpha = "1e66f5" -- #1e66f5

colors.lavender = "rgb(7287fd)" -- #7287fd
colors.lavenderAlpha = "7287fd" -- #7287fd

colors.text = "rgb(4c4f69)" -- #4c4f69
colors.textAlpha = "4c4f69" -- #4c4f69

colors.subtext1 = "rgb(5c5f77)" -- #5c5f77
colors.subtext1Alpha = "5c5f77" -- #5c5f77

colors.subtext0 = "rgb(6c6f85)" -- #6c6f85
colors.subtext0Alpha = "6c6f85" -- #6c6f85

colors.overlay2 = "rgb(7c7f93)" -- #7c7f93
colors.overlay2Alpha = "7c7f93" -- #7c7f93

colors.overlay1 = "rgb(8c8fa1)" -- #8c8fa1
colors.overlay1Alpha = "8c8fa1" -- #8c8fa1

colors.overlay0 = "rgb(9ca0b0)" -- #9ca0b0
colors.overlay0Alpha = "9ca0b0" -- #9ca0b0

colors.surface2 = "rgb(acb0be)" -- #acb0be
colors.surface2Alpha = "acb0be" -- #acb0be

colors.surface1 = "rgb(bcc0cc)" -- #bcc0cc
colors.surface1Alpha = "bcc0cc" -- #bcc0cc

colors.surface0 = "rgb(ccd0da)" -- #ccd0da
colors.surface0Alpha = "ccd0da" -- #ccd0da

colors.base = "rgb(eff1f5)" -- #eff1f5
colors.baseAlpha = "eff1f5" -- #eff1f5

colors.mantle = "rgb(e6e9ef)" -- #e6e9ef
colors.mantleAlpha = "e6e9ef" -- #e6e9ef

colors.crust = "rgb(dce0e8)" -- #dce0e8
colors.crustAlpha = "dce0e8" -- #dce0e8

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
