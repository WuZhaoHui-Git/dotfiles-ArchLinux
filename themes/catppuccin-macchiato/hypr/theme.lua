-- name:     Catppuccin Macchiato 🌺
-- author:   Pocco81 (https://github.com/Pocco81)
-- license:  MIT
-- upstream: https://github.com/catppuccin/hyprland/blob/main/themes/lua/macchiato.lua
-- blurb:    Soothing pastel theme for the high-spirited!

local colors = {}
colors.rosewater = "rgb(f4dbd6)" -- #f4dbd6
colors.rosewaterAlpha = "f4dbd6" -- #f4dbd6

colors.flamingo = "rgb(f0c6c6)" -- #f0c6c6
colors.flamingoAlpha = "f0c6c6" -- #f0c6c6

colors.pink = "rgb(f5bde6)" -- #f5bde6
colors.pinkAlpha = "f5bde6" -- #f5bde6

colors.mauve = "rgb(c6a0f6)" -- #c6a0f6
colors.mauveAlpha = "c6a0f6" -- #c6a0f6

colors.red = "rgb(ed8796)" -- #ed8796
colors.redAlpha = "ed8796" -- #ed8796

colors.maroon = "rgb(ee99a0)" -- #ee99a0
colors.maroonAlpha = "ee99a0" -- #ee99a0

colors.peach = "rgb(f5a97f)" -- #f5a97f
colors.peachAlpha = "f5a97f" -- #f5a97f

colors.yellow = "rgb(eed49f)" -- #eed49f
colors.yellowAlpha = "eed49f" -- #eed49f

colors.green = "rgb(a6da95)" -- #a6da95
colors.greenAlpha = "a6da95" -- #a6da95

colors.teal = "rgb(8bd5ca)" -- #8bd5ca
colors.tealAlpha = "8bd5ca" -- #8bd5ca

colors.sky = "rgb(91d7e3)" -- #91d7e3
colors.skyAlpha = "91d7e3" -- #91d7e3

colors.sapphire = "rgb(7dc4e4)" -- #7dc4e4
colors.sapphireAlpha = "7dc4e4" -- #7dc4e4

colors.blue = "rgb(8aadf4)" -- #8aadf4
colors.blueAlpha = "8aadf4" -- #8aadf4

colors.lavender = "rgb(b7bdf8)" -- #b7bdf8
colors.lavenderAlpha = "b7bdf8" -- #b7bdf8

colors.text = "rgb(cad3f5)" -- #cad3f5
colors.textAlpha = "cad3f5" -- #cad3f5

colors.subtext1 = "rgb(b8c0e0)" -- #b8c0e0
colors.subtext1Alpha = "b8c0e0" -- #b8c0e0

colors.subtext0 = "rgb(a5adcb)" -- #a5adcb
colors.subtext0Alpha = "a5adcb" -- #a5adcb

colors.overlay2 = "rgb(939ab7)" -- #939ab7
colors.overlay2Alpha = "939ab7" -- #939ab7

colors.overlay1 = "rgb(8087a2)" -- #8087a2
colors.overlay1Alpha = "8087a2" -- #8087a2

colors.overlay0 = "rgb(6e738d)" -- #6e738d
colors.overlay0Alpha = "6e738d" -- #6e738d

colors.surface2 = "rgb(5b6078)" -- #5b6078
colors.surface2Alpha = "5b6078" -- #5b6078

colors.surface1 = "rgb(494d64)" -- #494d64
colors.surface1Alpha = "494d64" -- #494d64

colors.surface0 = "rgb(363a4f)" -- #363a4f
colors.surface0Alpha = "363a4f" -- #363a4f

colors.base = "rgb(24273a)" -- #24273a
colors.baseAlpha = "24273a" -- #24273a

colors.mantle = "rgb(1e2030)" -- #1e2030
colors.mantleAlpha = "1e2030" -- #1e2030

colors.crust = "rgb(181926)" -- #181926
colors.crustAlpha = "181926" -- #181926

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
