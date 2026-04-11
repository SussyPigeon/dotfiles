return {
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "catppuccin",
		},
	},
	{
		"RRethy/base16-nvim",
		enabled = false,
	},
	{
		"xiyaowong/transparent.nvim",
		enabled = true,
		config = function()
			require('transparent').clear_prefix('lualine')
			require('transparent').clear_prefix('bufferline')
			require('transparent').clear_prefix('neo-tree')
		end,
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = false,
		priority = 1000,
		opts = {
			flavour = "frappe", -- latte, frappe, macchiato, mocha
			background = { -- :h background
				light = "latte",
				dark = "mocha",
			},
			transparent_background = true, -- disables setting the background color.
			show_end_of_buffer = false, -- shows the '~' characters after the end of buffers
			term_colors = false,  -- sets terminal colors (e.g. `g:terminal_color_0`)
			dim_inactive = {
				enabled = false,  -- dims the background color of inactive window
				shade = "dark",
				percentage = 0.15, -- percentage of the shade to apply to the inactive window
			},
			no_italic = false,    -- Force no italic
			no_bold = false,      -- Force no bold
			no_underline = false, -- Force no underline
			styles = {            -- Handles the styles of general hi groups (see `:h highlight-args`):
				comments = { "italic" }, -- Change the style of comments
				conditionals = { "italic" },
				loops = {},
				functions = {},
				keywords = {},
				strings = {},
				variables = {},
				numbers = {},
				booleans = {},
				properties = {},
				types = {},
				operators = {},
			},
			color_overrides = {},
			-- custom_highlights = function()
			-- 	return {
			-- 		Normal = { bg = "none", ctermbg = "none" },
			-- 		NormalNC = { bg = "none", ctermbg = "none" },
			-- 		SignColumn = { bg = "none", ctermbg = "none" },
			-- 		StatusLine = { bg = "none", ctermbg = "none" },
			-- 		StatusLineNC = { bg = "none", ctermbg = "none" },
			-- 		NormalFloat = { bg = "none", ctermbg = "none" },
			-- 		FloatBorder = { bg = "none", ctermbg = "none" },
			-- 	}
			-- end,

			integrations = {
				cmp = true,
				fidget = true,
				gitsigns = true,
				neotree = false,
				treesitter = true,
				-- notify = false,
				mini = {
					enabled = true,
					indentscope_color = "",
				},
				which_key = false,
				alpha = true,
			},
		},
	},
}
