-- LazyVim loads this after its defaults and before resolving plugin extras.
vim.g.maplocalleader = " "
vim.g.lazyvim_picker = "fzf"

local opt = vim.opt
opt.conceallevel = 0
opt.tabstop = 4
opt.shiftwidth = 4
opt.list = false
opt.wrap = true
opt.pumblend = 0
opt.pumheight = 15
opt.shortmess = "fimnxsTAIcF"
opt.inccommand = "split"
opt.scrolloff = 8
opt.timeoutlen = 100
opt.fillchars = {
	diff = "╱",
	eob = " ",
	stl = " ",
	stlnc = " ",
	wbr = " ",
	horiz = "─",
	horizup = "┴",
	horizdown = "┬",
	vert = "│",
	vertleft = "┤",
	vertright = "├",
	verthoriz = "┼",
}

local cache = vim.fn.stdpath("cache")
for _, name in ipairs({ "undo", "backup", "view" }) do
	local dir = vim.fs.joinpath(cache, name)
	vim.fn.mkdir(dir, "p")
	opt[name .. "dir"] = dir
end

if vim.env.SSH_TTY then
	-- LazyVim clears the clipboard over SSH, but OSC 52 still needs the + register.
	opt.clipboard = "unnamedplus"
	local function paste()
		return {
			vim.split(vim.fn.getreg(""), "\n"),
			vim.fn.getregtype(""),
		}
	end

	vim.g.clipboard = {
		name = "OSC 52",
		copy = {
			["+"] = require("vim.ui.clipboard.osc52").copy("+"),
			["*"] = require("vim.ui.clipboard.osc52").copy("*"),
		},
		paste = {
			["+"] = paste,
			["*"] = paste,
		},
	}
end
