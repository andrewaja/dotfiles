--Standard
vim.g.mapleader = " "

--NetRW Configs
--vim.g.netrw_banner = 0
--vim.g.netrw_browse_split = 4
--vim.g.netrw_altv = 1
--vim.g.netrw_liststyle = 3

--Options
vim.opt.syntax = "ON"
vim.opt.backup = false
vim.opt.compatible = false
vim.opt.number = true
vim.opt.relativenumber = true
--vim.opt.mouse = 'a' --annoying
vim.opt.showbreak = "> "
--vim.opt.showtabline = 1

vim.opt.tabstop = 4 --spaces
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4 --Tab/Backspace move a whole indent level of spaces
vim.opt.expandtab = true --insert spaces, not tab characters

vim.opt.fileencoding = "utf-8"
vim.opt.pumheight = 5
--vim.opt.showtabline = 2
--vim.opt.laststatus = 2
--vim.opt.showcmd = true
--vim.opt.showmode = true
vim.opt.scrolloff = 1
vim.opt.sidescrolloff = 1
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.termguicolors = true
vim.opt.cmdheight = 0

--Over SSH there is no clipboard tool, so "+y sends the text to the local
--terminal as OSC 52 and the terminal sets the clipboard. Pasting stays with
--the terminal (Cmd+V): terminals block programs from reading the clipboard,
--so "+p gives back nvim's own last yank instead.
if os.getenv("SSH_TTY") then
	local osc52 = require("vim.ui.clipboard.osc52")
	local function paste()
		return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
	end
	vim.g.clipboard = {
		name = "OSC 52",
		copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
		paste = { ["+"] = paste, ["*"] = paste },
	}
end
--vim.cmd('colorscheme koehler')
--vim.cmd('filetype plugin on')
--vim.cmd('set wildmenu')

--Remove trailing whitespace
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
	pattern = { "*" },
	command = [[%s/\s\+$//e]],
})

--Highlight what ever you are yanking
local yank_group = vim.api.nvim_create_augroup('HighlightYank', {})
vim.api.nvim_create_autocmd({ "TextYankPost" }, { --Shamelessly stolen from ThePrimeagen's dotfiles
	group = yank_group,
	pattern = { "*" },
	callback = function()
		vim.highlight.on_yank({
			higroup = "IncSearch",
			timeout = 50,
		})
	end
})

--Terminal windows get their own background and no line numbers, so a terminal
--split is easy to tell apart from the window above it
vim.api.nvim_create_autocmd({ "ColorScheme" }, {
	pattern = { "*" },
	callback = function()
		local ok, base16 = pcall(require, "base16-colorscheme")
		if ok and base16.colors and (vim.g.colors_name or ""):match("^base16%-") then
			vim.api.nvim_set_hl(0, "TermNormal", { bg = base16.colors.base01 })
		else
			vim.api.nvim_set_hl(0, "TermNormal", { link = "NormalFloat" })
		end
	end
})
vim.api.nvim_create_autocmd({ "TermOpen", "BufWinEnter" }, {
	pattern = { "term://*" },
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		vim.opt_local.signcolumn = "no"
		vim.opt_local.winhighlight = "Normal:TermNormal,NormalNC:TermNormal"
	end
})

function map(mode, lhs, rhs, opts)
	local options = {noremap = true}
	if opts then
		options = vim.tbl_extend("force", options, opts)
	end
	vim.api.nvim_set_keymap(mode, lhs, rhs, options)
end

function unmap(mode, lhs)
	local status, err = pcall(vim.api.nvim_del_keymap(mode, lhs))
	if not status then
		print("Could not unmap " .. mode .. " " .. lhs .. ": " .. err)
	end
	return status
end

--Normal Section
---Leader
--map("n", "<leader>dot", ":!make -C ~/dotfiles<CR>");
--map("n", "<leader>r", ":source ~/.config/nvim/init.lua<CR>") --reload nvim init
--map("n", "<leader>e", ":vnew .<CR>") --split window and open netrw
--map("n", "<leader>E", ":new .<CR>") --split window horizontal and open netrw
--map("n", "<leader>.", ":e .<CR>") --find a new location
map("n", "<leader>t", "<cmd>split<cr><cmd>term<cr><C-w>J<cmd>resize 15<cr>") --Create VSCode style terminal
map("n", "<leader>p", "\"+p"); --pasting from system clipboard
--map("n", "<leader><leader>", "@@") --repeat a saved method
---Else

--Window Control: Ctrl+direction moves between splits
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

--Old tab management, switching to buffers with bufferline.nvim
--map('n', '<M-l>', ":tabn<CR>");
--map('n', '<M-h>', ":tabp<CR>");
--map('n', '<M-w>', ":tabnew .<CR>");
map("n", "<esc>", ":noh<cr>")

--unmap("n", "J") --join, but that's annoying
map("n", "J", "Lzz")

--unmap("n", "K") --on unix it's mapped to 'man', but idc
map("n", "K", "Hzz")

map("v", "<leader>/", "y/<C-r>\"<CR>");
map("v", "<leader>y", "\"+y");

--Insert Section
--map("i", "jk", "<esc>")

--Terminal Section
map("t", "<ESC>", "<C-\\><C-n>");
map("t", "<esc>", "<C-\\><C-n>");

require("config.lazy");
map('n', '<leader>l', '<cmd>Lazy<cr>');
