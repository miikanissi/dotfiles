---@diagnostic disable-next-line: lowercase-global
_G.vim = vim

--Remap space as leader key
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.title = true
-- SETTINGS
-- vim.lsp.log.set_level("INFO") -- Set to "DEBUG", "WARN", "INFO", "ERROR", or "OFF"
vim.opt.termguicolors = true -- Use full colors
vim.opt.background = "dark" -- Background color
vim.o.hlsearch = true -- Highlight on search
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>") -- Clear search on escape
vim.opt.clipboard = "unnamedplus" -- Share system clipboard
vim.opt.cursorline = true -- Highlight cursor line
vim.opt.colorcolumn = "88" -- Colorcolumn is 88
vim.opt.matchpairs:append({ "<:>" }) -- Highlights matching brackets - '%' to jump between them
vim.opt.showmode = false -- -- INSERT -- is not shown
vim.opt.signcolumn = "yes" -- Always show signcolumn
vim.opt.relativenumber = true -- Hybrid line numbers
vim.opt.number = true -- Hybrid line numbers
vim.opt.scrolloff = 8 -- Shows 8 lines under mouse when moving the file
-- Tabs and indent
vim.opt.tabstop = 4 -- Tab stops at 4 spaces
vim.opt.softtabstop = 4 -- Tab stops at 4 spaces
vim.opt.shiftwidth = 4 -- Default shift
vim.opt.expandtab = true -- Default tabs
vim.opt.smartindent = true -- Default tabs
-- Menus, search and completion
vim.opt.ignorecase = true -- Ignores case in search
vim.opt.smartcase = true -- Uses smartcase in search
vim.opt.incsearch = true -- Search incrementally
vim.opt.magic = true -- Magic for regex
vim.opt.wildmenu = true -- Use wildmenu
vim.opt.wildmode = "longest:full,full" -- First tab completes longest common string
vim.opt.completeopt = "menuone,noselect,noinsert,popup" -- Completion menu options
-- Misc
vim.opt.foldmethod = "expr" -- Use folding expression
vim.opt.foldlevel = 99 -- Never fold by default
vim.opt.mouse = "a" -- Enable mouse support
vim.opt.eb = false -- No error bells
vim.opt.swapfile = false -- No swap file
vim.opt.backup = false -- No backup file
vim.opt.undofile = true -- Makes undofile for history
vim.opt.updatetime = 200 -- Default is 4000 - more updates
vim.opt.timeoutlen = 300 -- Default is 1000 - faster
vim.opt.spellfile = vim.fn.stdpath("config") .. "/spell/en.utf-8.add" -- location of spellfile
vim.opt.splitbelow = true -- Split opened below instead of above
vim.opt.splitright = true -- Split opened to the right instead of left
-- Remap for dealing with word wrap
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Helix inspired keybindings
vim.keymap.set("n", "gh", "0", { desc = "[G]oto Beginning of Line [H]", silent = true })
vim.keymap.set("n", "gl", "$", { desc = "[G]oto End of Line [L]", silent = true })
vim.keymap.set("n", "U", "<C-R>", { desc = "Redo", silent = true })

-- Terminal mode: Esc always leaves to Terminal-Normal mode, like leaving Insert
-- mode elsewhere. <C-g> sends a real Esc byte straight to the job underneath,
-- for when the running program (nested vim, fzf, etc.)
-- needs an actual Esc keypress rather than Neovim intercepting it.
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Terminal: Leave to Normal Mode" })
vim.keymap.set("t", "<C-g>", function()
	vim.fn.chansend(vim.b.terminal_job_id, "\27")
end, { desc = "Terminal: Send Real Esc" })

-- Quickfix list mappings
vim.keymap.set("n", "<leader>qo", ":copen<CR>", { desc = "[Q]uickfix [O]pen" })
vim.keymap.set("n", "<leader>qc", ":cclose<CR>", { desc = "[Q]uickfix [C]lose" })
vim.keymap.set("n", "<leader>qj", ":cnext<CR>", { desc = "[Q]uickfix Next [J]" })
vim.keymap.set("n", "<leader>qk", ":cprev<CR>", { desc = "[Q]uickfix Previous [K]" })

-- Highlight on yank
local highlight_group = vim.api.nvim_create_augroup("YankHighlight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.hl_op()
	end,
	group = highlight_group,
	pattern = "*",
})

-- Diagnostic keymaps
local function open_diagnostic_float(_, bufnr)
	vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
end
vim.keymap.set("n", "<leader>de", vim.diagnostic.open_float, { desc = "[D]iagnostics: Open [E]rrors" })
vim.keymap.set("n", "<leader>dk", function()
	vim.diagnostic.jump({ count = -1, on_jump = open_diagnostic_float })
end, { desc = "[D]iagnostics: Goto Previous [K]" })
vim.keymap.set("n", "<leader>dj", function()
	vim.diagnostic.jump({ count = 1, on_jump = open_diagnostic_float })
end, { desc = "[D]iagnostics: Goto Next [J]]" })
vim.keymap.set("n", "<leader>dq", vim.diagnostic.setqflist, { desc = "[D]iagnostics: Set [Q]uickfix" })

-- Show diagnostic source on diagnostic window
vim.diagnostic.config({
	float = {
		source = true,
	},
	virtual_text = false,
})

-- PLUGIN SETTINGS
-- Ensure lazy.nvim (plugin manager) is installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- Install and setup plugins with lazy.nvim
require("lazy").setup({
	{
		"miikanissi/modus-themes.nvim", -- Modus themes
		dev = true,
		priority = 1000,
		config = function()
			require("modus-themes").setup({
				hide_inactive_statusline = true,
				line_nr_column_background = false,
				sign_column_background = false,
			})
			vim.cmd.colorscheme("modus")
		end,
	},

	{
		"catgoose/nvim-colorizer.lua", -- Highlight colors and colorcodes
		opts = {
			user_default_options = {
				names = false,
				css = true,
			},
		},
	},

	{
		"nvim-lualine/lualine.nvim", -- Fancier statusline
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VimEnter",
		opts = {
			options = {
				icons_enabled = true,
				theme = "auto",
				component_separators = "|",
				section_separators = "",
			},
			sections = {
				lualine_c = {
					{
						"filename",
						file_status = false,
						path = 3,
					},
				},
			},
			inactive_sections = {
				lualine_c = {
					{
						"filename",
						file_status = false,
						path = 1,
					},
				},
			},
		},
	},

	{
		"lukas-reineke/indent-blankline.nvim", -- Add indentation guides
		main = "ibl",
		event = "VimEnter",
		config = function()
			require("ibl").setup({ indent = { char = "┊" } })
		end,
	},

	{
		"lewis6991/gitsigns.nvim", -- Git tools and info in sign column and popups
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		event = "VimEnter",
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
				untracked = { text = "┆" },
			},
			on_attach = function(bufnr)
				local gitsigns = require("gitsigns")

				local function map(mode, l, r, opts)
					opts = opts or {}
					opts.buffer = bufnr
					vim.keymap.set(mode, l, r, opts)
				end

				-- Navigation
				map("n", "]c", function()
					if vim.wo.diff then
						vim.cmd.normal({ "]c", bang = true })
					else
						gitsigns.nav_hunk("next")
					end
				end, { desc = "Git: Next Git [C]hange" })

				map("n", "[c", function()
					if vim.wo.diff then
						vim.cmd.normal({ "[c", bang = true })
					else
						gitsigns.nav_hunk("prev")
					end
				end, { desc = "Git: Previous Git [C]hange" })

				-- Actions
				-- visual mode
				map("v", "<leader>gs", function()
					gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, { desc = "Git: [s]tage hunk" })
				map("v", "<leader>gr", function()
					gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, { desc = "Git: [r]eset hunk" })
				-- normal mode
				map("n", "<leader>gs", gitsigns.stage_hunk, { desc = "Git: [s]tage hunk" })
				map("n", "<leader>gr", gitsigns.reset_hunk, { desc = "Git: [r]eset hunk" })
				map("n", "<leader>gS", gitsigns.stage_buffer, { desc = "Git: [S]tage buffer" })
				map("n", "<leader>gu", gitsigns.undo_stage_hunk, { desc = "Git: [u]ndo stage hunk" })
				map("n", "<leader>gR", gitsigns.reset_buffer, { desc = "Git: [R]eset buffer" })
				map("n", "<leader>gp", gitsigns.preview_hunk, { desc = "Git: [p]review hunk" })
				map("n", "<leader>gb", gitsigns.blame_line, { desc = "Git: [b]lame line" })
				map("n", "<leader>gd", gitsigns.diffthis, { desc = "Git: [d]iff against index" })
				map("n", "<leader>gD", function()
					gitsigns.diffthis("@")
				end, { desc = "Git: [D]iff against last commit" })
				-- Toggles
				map(
					"n",
					"<leader>gt",
					gitsigns.toggle_current_line_blame,
					{ desc = "Git: [t]oggle git show blame line" }
				)
				map("n", "<leader>gT", gitsigns.toggle_deleted, { desc = "Git: [T]oggle git show deleted" })
			end,
		},
	},

	{
		"romgrk/barbar.nvim", -- Tab bar with buffers
		dependencies = {
			"lewis6991/gitsigns.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		init = function()
			vim.g.barbar_auto_setup = false
			-- Move to next/previous
			vim.keymap.set("n", "<A-.>", "<Cmd>BufferNext<CR>", { desc = "Go to Next Buffer" })
			vim.keymap.set("n", "<A-,>", "<Cmd>BufferPrevious<CR>", { desc = "Go to Previous Buffer" })
			-- Re-order to next/preivous
			vim.keymap.set("n", "<A-<>", "<Cmd>BufferMovePrevious<CR>", { desc = "Re-order Buffer to Previous" })
			vim.keymap.set("n", "<A->>", "<Cmd>BufferMoveNext<CR>", { desc = "Re-order Buffer to Next" })
			-- Goto buffer in position...
			vim.keymap.set("n", "<A-1>", "<Cmd>BufferGoto 1<CR>", { desc = "Go to Buffer 1" })
			vim.keymap.set("n", "<A-2>", "<Cmd>BufferGoto 2<CR>", { desc = "Go to Buffer 2" })
			vim.keymap.set("n", "<A-3>", "<Cmd>BufferGoto 3<CR>", { desc = "Go to Buffer 3" })
			vim.keymap.set("n", "<A-4>", "<Cmd>BufferGoto 4<CR>", { desc = "Go to Buffer 4" })
			vim.keymap.set("n", "<A-5>", "<Cmd>BufferGoto 5<CR>", { desc = "Go to Buffer 5" })
			vim.keymap.set("n", "<A-6>", "<Cmd>BufferGoto 6<CR>", { desc = "Go to Buffer 6" })
			vim.keymap.set("n", "<A-7>", "<Cmd>BufferGoto 7<CR>", { desc = "Go to Buffer 7" })
			vim.keymap.set("n", "<A-8>", "<Cmd>BufferGoto 8<CR>", { desc = "Go to Buffer 8" })
			vim.keymap.set("n", "<A-9>", "<Cmd>BufferGoto 9<CR>", { desc = "Go to Buffer 9" })
			vim.keymap.set("n", "<A-0>", "<Cmd>BufferLast<CR>", { desc = "Go to Last Buffer" })
			-- Toggle buffer pin/unpin
			vim.keymap.set("n", "<A-p>", "<Cmd>BufferPin<CR>", { desc = "Toggle Buffer [P]in" })
			vim.keymap.set("n", "<A-S-c>", "<Cmd>BufferClose<CR>", { desc = "[Q]uit Buffer" })
			vim.keymap.set("n", "<A-u>", "<Cmd>BufferRestore<CR>", { desc = "[U]ndo/Restore Closed Buffer" })
		end,
		opts = { icons = { buffer_index = true } },
	},

	{
		"folke/which-key.nvim", -- Document keybinds
		event = "VeryLazy",
		opts = {
			plugins = {
				spelling = {
					enabled = true, -- enabling this will show WhichKey when pressing z= to select spelling suggestions
					suggestions = 20, -- how many suggestions should be shown in the list?
				},
			},
			spec = {
				{ "<leader>c", group = "[C]ode" },
				{ "<leader>c_", hidden = true },
				{ "<leader>d", group = "[D]iagnostics" },
				{ "<leader>d_", hidden = true },
				{ "<leader>g", group = "[G]it", mode = { "n", "v" } },
				{ "<leader>g_", hidden = true },
				{ "<leader>q", group = "[Q]uickfix" },
				{ "<leader>q_", hidden = true },
				{ "<leader>s", group = "[S]earch" },
				{ "<leader>s_", hidden = true },
				{ "<leader>z", group = "[Z]k Notes" },
				{ "<leader>z_", hidden = true },
			},
		},
	},

	{
		"ibhagwan/fzf-lua", -- Fuzzy finder / search
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VimEnter",
		config = function()
			require("fzf-lua").setup({
				fzf_colors = {
					["fg"] = { "fg", "CursorLine" },
					["bg"] = { "bg", "Normal" },
					["hl"] = { "fg", "Comment" },
					["fg+"] = { "fg", "Normal" },
					["bg+"] = { "bg", "CursorLine" },
					["hl+"] = { "fg", "Statement" },
					["info"] = { "fg", "PreProc" },
					["prompt"] = { "fg", "Conditional" },
					["pointer"] = { "fg", "Exception" },
					["marker"] = { "fg", "Keyword" },
					["spinner"] = { "fg", "Label" },
					["header"] = { "fg", "Comment" },
					["gutter"] = "-1",
				},
			})
			require("fzf-lua").register_ui_select()
			--Add leader shortcuts
			vim.keymap.set("n", "<leader>sb", require("fzf-lua").buffers, { desc = "Fzf: [B]uffers" })
			vim.keymap.set("n", "<leader>sf", require("fzf-lua").files, { desc = "Fzf: [F]iles" })
			vim.keymap.set("n", "<leader>sh", require("fzf-lua").help_tags, { desc = "Fzf: [H]elp Tags" })
			vim.keymap.set("n", "<leader>ss", require("fzf-lua").grep_cword, { desc = "Fzf: [S]tring Under Cursor" })
			vim.keymap.set("n", "<leader>sl", require("fzf-lua").live_grep, { desc = "Fzf: [L]ive Grep" })
			vim.keymap.set("n", "<leader>so", require("fzf-lua").oldfiles, { desc = "Fzf: [O]ld Files" })
			vim.keymap.set("n", "<leader>so", require("fzf-lua").oldfiles, { desc = "Fzf: [O]ld Files" })
			vim.keymap.set("n", "<leader>s.", require("fzf-lua").resume, { desc = "Fzf: Resume" })
		end,
	},

	{
		"nvim-treesitter/nvim-treesitter", -- Highlight, edit, and navigate code
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		dependencies = {
			{ "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
			"windwp/nvim-ts-autotag", -- Automatically close html/xml tags
		},
		config = function()
			require("nvim-treesitter").install({
				"bash",
				"comment",
				"css",
				"csv",
				"diff",
				"dockerfile",
				"git_config",
				"git_rebase",
				"gitcommit",
				"gitignore",
				"go",
				"gomod",
				"html",
				"htmldjango",
				"javascript",
				"jsdoc",
				"json",
				"lua",
				"luadoc",
				"markdown",
				"markdown_inline",
				"python",
				"regex",
				"rst",
				"scss",
				"sql",
				"typescript",
				"vim",
				"vimdoc",
				"xml",
				"yaml",
			})

			require("nvim-ts-autotag").setup({})
			vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

			require("nvim-treesitter-textobjects").setup({
				select = { lookahead = true },
				move = { set_jumps = true },
			})

			local ts_select = require("nvim-treesitter-textobjects.select")
			vim.keymap.set({ "x", "o" }, "aa", function()
				ts_select.select_textobject("@parameter.outer", "textobjects")
			end)
			vim.keymap.set({ "x", "o" }, "ia", function()
				ts_select.select_textobject("@parameter.inner", "textobjects")
			end)
			vim.keymap.set({ "x", "o" }, "af", function()
				ts_select.select_textobject("@function.outer", "textobjects")
			end)
			vim.keymap.set({ "x", "o" }, "if", function()
				ts_select.select_textobject("@function.inner", "textobjects")
			end)
			vim.keymap.set({ "x", "o" }, "ac", function()
				ts_select.select_textobject("@class.outer", "textobjects")
			end)
			vim.keymap.set({ "x", "o" }, "ic", function()
				ts_select.select_textobject("@class.inner", "textobjects")
			end)

			local ts_move = require("nvim-treesitter-textobjects.move")
			vim.keymap.set({ "n", "x", "o" }, "]m", function()
				ts_move.goto_next_start("@function.outer", "textobjects")
			end)
			vim.keymap.set({ "n", "x", "o" }, "]]", function()
				ts_move.goto_next_start("@class.outer", "textobjects")
			end)
			vim.keymap.set({ "n", "x", "o" }, "]M", function()
				ts_move.goto_next_end("@function.outer", "textobjects")
			end)
			vim.keymap.set({ "n", "x", "o" }, "][", function()
				ts_move.goto_next_end("@class.outer", "textobjects")
			end)
			vim.keymap.set({ "n", "x", "o" }, "[m", function()
				ts_move.goto_previous_start("@function.outer", "textobjects")
			end)
			vim.keymap.set({ "n", "x", "o" }, "[[", function()
				ts_move.goto_previous_start("@class.outer", "textobjects")
			end)
			vim.keymap.set({ "n", "x", "o" }, "[M", function()
				ts_move.goto_previous_end("@function.outer", "textobjects")
			end)
			vim.keymap.set({ "n", "x", "o" }, "[]", function()
				ts_move.goto_previous_end("@class.outer", "textobjects")
			end)

			local ts_swap = require("nvim-treesitter-textobjects.swap")
			vim.keymap.set("n", "<leader>a", function()
				ts_swap.swap_next("@parameter.inner")
			end)
			vim.keymap.set("n", "<leader>A", function()
				ts_swap.swap_previous("@parameter.inner")
			end)

			-- Treesitter incremental selection (v=expand, V=shrink)
			vim.keymap.set("x", "v", "an", { remap = true })
			vim.keymap.set("x", "V", "in", { remap = true })
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					pcall(vim.treesitter.start, args.buf)
				end,
			})
		end,
	},
	{
		"neovim/nvim-lspconfig", -- Collection of configurations for built-in LSP client
		dependencies = {
			-- Automatically install LSPs and tools to stdpath for neovim
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"nvim-lua/plenary.nvim",
		},
		config = function()
			local lsp_group = vim.api.nvim_create_augroup("mn-lsp-attach", { clear = true })
			vim.api.nvim_create_autocmd("LspAttach", {
				group = lsp_group,
				callback = function(event)
					local map = function(keys, func, desc)
						vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
					end

					map("<leader>cr", vim.lsp.buf.rename, "[R]ename")
					map("<leader>ca", vim.lsp.buf.code_action, "Code [A]ction")
					map("<leader>cd", vim.lsp.buf.definition, "Goto [D]efinition")
					map("<leader>ct", vim.lsp.buf.type_definition, "[T]ype Definition")
					map("<leader>ch", vim.lsp.buf.hover, "[H]over Documentation")
					map("<leader>sr", require("fzf-lua").lsp_references, "[R]eferences")
					map("<leader>sd", require("fzf-lua").lsp_document_symbols, "[D]ocument Symbols")

					-- Highlight references under cursor
					local client = vim.lsp.get_client_by_id(event.data.client_id)

					if client and client.server_capabilities.documentHighlightProvider then
						local highlight_augroup = vim.api.nvim_create_augroup("mn-lsp-highlight", { clear = false })
						vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.document_highlight,
						})
						vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.clear_references,
						})
					end
					-- Enable inlay hints on insert mode
					-- vim.api.nvim_create_autocmd("InsertEnter", {
					-- 	buffer = event.buf,
					-- 	callback = function()
					-- 		vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
					-- 	end,
					-- 	group = lsp_group,
					-- })
					-- vim.api.nvim_create_autocmd("InsertLeave", {
					-- 	buffer = event.buf,
					-- 	callback = function()
					-- 		vim.lsp.inlay_hint.enable(false, { bufnr = event.buf })
					-- 	end,
					-- 	group = lsp_group,
					-- })
				end,
			})
			vim.api.nvim_create_autocmd("LspDetach", {
				group = vim.api.nvim_create_augroup("mn-lsp-detach", { clear = true }),

				callback = function(event)
					vim.lsp.buf.clear_references()

					local _, _ = pcall(function()
						vim.api.nvim_clear_autocmds({ group = "mn-lsp-highlight", buffer = event.buf })
					end)
				end,
			})

			-- Configure LSP servers
			vim.lsp.config("*", {
				capabilities = vim.tbl_deep_extend(
					"force",
					vim.lsp.protocol.make_client_capabilities(),
					require("cmp_nvim_lsp").default_capabilities()
				),
			})
			vim.lsp.config("jedi_language_server", {
				settings = {
					jedi = {
						autoImportCompletion = true,
						diagnostics = {
							enable = false,
						},
					},
				},
			})
			vim.lsp.config("eslint", {
				settings = {
					codeAction = {
						disableRuleComment = {
							enable = true,
							location = "separateLine",
						},
						showDocumentation = {
							enable = true,
						},
					},
					codeActionOnSave = {
						enable = false,
						mode = "all",
					},
					format = false,
					nodePath = "",
					onIgnoredFiles = "off",
					packageManager = "npm",
					quiet = false,
					rulesCustomizations = {},
					run = "onType",
					useESLintClass = false,
					validate = "on",
					workingDirectory = {
						mode = "location",
					},
				},
			})
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						workspace = { checkThirdParty = false },
						telemetry = { enable = false },
						diagnostics = {
							globals = { "vim", "awesome" },
						},
						hint = { enable = true },
					},
				},
			})

			-- Install LSP servers
			require("mason").setup({
				max_concurrent_installers = 10,
			})
			require("mason-lspconfig").setup({
				ensure_installed = {
					"bashls",
					"cssls",
					"eslint",
					"gopls",
					"html",
					"jedi_language_server",
					"jsonls",
					"lua_ls",
					"ruff@0.15.22",
				},
			})

			-- Install tools
			local mason_registry = require("mason-registry")
			local tools = {
				{ "stylua" },
				{ "shfmt" },
				{ "prettier" },
				{ "djlint" },
				{ "pylint" },
				{ "rstcheck" },
				{ "sqlfluff" },
			}
			mason_registry.refresh(function()
				for _, tool in ipairs(tools) do
					local pkg_name = tool[1]
					local version = tool.version
					local pkg = mason_registry.get_package(pkg_name)

					-- Check if the package is installed and ensure it is the correct version
					if pkg:is_installed() then
						local installed_version_or_err = pkg:get_installed_version()
						if version and installed_version_or_err ~= version then
							pkg:install({ version = version })
						end
					-- If the package is not installed, install it
					else
						pkg:install({ version = version })
					end
				end
			end)

			-- Manually install additional tools not provided by mason-registry after installing the main tools
			mason_registry:on("package:install:success", function(pkg)
				-- Install additional tool for pylint
				if pkg.name == "pylint" then
					require("plenary.job")
						:new({
							command = vim.fn.resolve(vim.fn.stdpath("data") .. "/mason/packages/pylint/venv/bin/pip"),
							args = { "install", "pylint-odoo" },
							cwd = vim.fn.resolve(vim.fn.stdpath("data") .. "/mason/packages/pylint"),
							on_exit = function(_, return_val)
								if return_val == 0 then
									vim.print("pylint-odoo was successfully installed")
								else
									vim.print("failed to install pylint-odoo")
								end
							end,
						})
						:start()
				end
			end)
		end,
	},

	{
		"mfussenegger/nvim-lint", -- Non LSP code linting
		event = {
			"BufReadPre",
			"BufNewFile",
		},
		opts = {
			events = { "BufWritePost", "BufReadPost", "InsertLeave" },
			linters_by_ft = {
				python = { "pylint" },
				htmldjango = { "djlint" },
				rst = { "rstcheck" },
				sql = { "sqlfluff" },
				psql = { "sqlfluff" },
			},
		},
		config = function(_, opts)
			local lint = require("lint")

			lint.linters_by_ft = opts.linters_by_ft

			local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

			vim.api.nvim_create_autocmd(opts.events, {
				group = lint_augroup,
				callback = function()
					lint.try_lint()
				end,
			})
		end,
	},

	{
		"stevearc/conform.nvim", -- Non LSP code formatting
		lazy = false,
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ async = true })
				end,
				mode = "",
				desc = "[F]ormat Current Buffer",
			},
		},
		opts = {
			notify_on_error = false,
			formatters = {
				injected = {
					options = { ignore_errors = true },
				},
				sqlfluff = {
					args = { "fix", "--dialect", "postgres", "-" },
				},
			},
			formatters_by_ft = {
				lua = { "stylua", lsp_format = "fallback" },
				javascript = { "prettier", lsp_format = "last" },
				typescript = { "prettier", lsp_format = "last" },
				html = { "prettier", lsp_format = "last" },
				htmldjango = { "djlint", lsp_format = "last" },
				xml = { "prettier", lsp_format = "last" },
				css = { "prettier", lsp_format = "fallback" },
				scss = { "prettier", lsp_format = "fallback" },
				json = { "prettier", lsp_format = "last" },
				yaml = { "prettier", lsp_format = "last" },
				sh = { "shfmt", lsp_format = "last" },
				sql = { "sqlfluff", lsp_format = "last" },
				psql = { "sqlfluff", lsp_format = "last" },
				markdown = { "prettier", "injected", lsp_format = "last" },
				["*"] = { "injected" },
				-- Use the "_" filetype to run formatters on filetypes that don't
				-- have other formatters configured.
				["_"] = { "trim_whitespace", lsp_format = "last" },
			},
		},
	},

	{
		"hrsh7th/nvim-cmp", -- Autocompletion plugin
		event = "VimEnter",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp", -- Autocompletion with LSPs
			"hrsh7th/cmp-buffer", -- Autocompletion from words in buffer
			"hrsh7th/cmp-path", -- Autocompletion from files
			"hrsh7th/cmp-cmdline", -- Autocompletion for nvim commands
			{ "L3MON4D3/LuaSnip", version = "v2.*" }, -- Snippets plugin
			"saadparwaiz1/cmp_luasnip", -- Snippets autocompletion
			"windwp/nvim-autopairs", -- Automatically close pairs
			"nvim-lua/plenary.nvim",
		},
		config = function()
			local cmp = require("cmp")

			-- LuaSnip setup
			local luasnip = require("luasnip")
			local snippet_paths = { "./vscode-snippets/" }
			-- Client snippets, not in the dotfiles repo
			if vim.uv.fs_stat(vim.fn.stdpath("config") .. "/private-snippets") then
				table.insert(snippet_paths, "./private-snippets/")
			end
			require("luasnip.loaders.from_vscode").lazy_load({ paths = snippet_paths })
			local luasnip_types = require("luasnip.util.types")
			luasnip.config.setup({
				ext_opts = {
					[luasnip_types.choiceNode] = {
						active = {
							virt_text = { { "●", "TSRainbowOrange" } },
						},
					},
					[luasnip_types.insertNode] = {
						active = {
							virt_text = { { "●", "TSRainbowGreen" } },
						},
					},
				},
			})

			cmp.setup({
				mapping = {
					["<C-d>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-j>"] = cmp.mapping(function()
						if cmp.visible() then
							cmp.select_next_item()
						else
							cmp.complete()
						end
					end, { "i", "s" }),
					["<C-k>"] = cmp.mapping(function()
						if cmp.visible() then
							cmp.select_prev_item()
						else
							cmp.complete()
						end
					end, { "i", "s" }),
					["<C-h>"] = cmp.mapping.confirm({ select = true }),
					["<C-c>"] = cmp.mapping.abort(),
					["<Tab>"] = cmp.mapping(function(fallback)
						if luasnip.expand_or_jumpable() then
							luasnip.expand_or_jump()
						else
							fallback()
						end
					end, { "i", "s" }),
					["<S-Tab>"] = cmp.mapping(function(fallback)
						if luasnip.jumpable(-1) then
							luasnip.jump(-1)
						else
							fallback()
						end
					end, { "i", "s" }),
				},
				sources = {
					{ name = "nvim_lsp" },
					{ name = "path" },
					{ name = "luasnip" },
					{
						name = "buffer",
						keyword_length = 4,
						option = {
							get_bufnrs = function()
								return vim.api.nvim_list_bufs()
							end,
						},
					},
				},
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
			})

			-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
			cmp.setup.cmdline({ "/", "?" }, {
				mapping = cmp.mapping.preset.cmdline(),
				sources = {
					{ name = "buffer", keyword_length = 3 },
				},
			})

			-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
			cmp.setup.cmdline(":", {
				mapping = cmp.mapping.preset.cmdline(),
				sources = cmp.config.sources({
					{ name = "path" },
				}, {
					{ name = "cmdline", keyword_length = 3 },
				}),
			})

			-- Autopairs setup, automatically close pairs
			require("nvim-autopairs").setup({})
			local cmp_autopairs = require("nvim-autopairs.completion.cmp")
			cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
		end,
	},

	{
		"stevearc/oil.nvim", -- File explorer
		opts = {},
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			-- Custom select function to open oil and close it after opening a split
			-- @param opts nil | table
			--      vertical boolean Open in vertical split
			--      horizontal boolean Open in horizontal split
			local select = function(opts)
				local oil = require("oil")
				if opts.horizontal then
					oil.select({ horizontal = true })
				elseif opts.vertical then
					oil.select({ vertical = true })
				else
					oil.select()
				end
				vim.cmd.wincmd({ args = { "p" } })
				oil.close()
				vim.cmd.wincmd({ args = { "p" } })
			end

			require("oil").setup({
				default_file_explorer = true,
				delete_to_trash = true,
				view_options = {
					show_hidden = true,
					natural_order = true,
					is_always_hidden = function(name, _)
						return name == ".." or name == ".git"
					end,
				},
				win_options = { wrap = true },
				use_default_keymaps = false,
				keymaps = {
					["g?"] = "actions.show_help",
					["<CR>"] = "actions.select",
					["<C-s>"] = {
						callback = function()
							select({ horizontal = true })
						end,
						mode = "n",
					},
					["<C-v>"] = {
						callback = function()
							select({ vertical = true })
						end,
						mode = "n",
					},
					["<C-p>"] = "actions.preview",
					["<C-c>"] = "actions.close",
					["<C-l>"] = "actions.refresh",
					["-"] = "actions.parent",
					["_"] = "actions.open_cwd",
					["`"] = "actions.cd",
					["~"] = "actions.tcd",
					["gs"] = "actions.change_sort",
					["gx"] = "actions.open_external",
					["g."] = "actions.toggle_hidden",
					["g\\"] = "actions.toggle_trash",
				},
			})
			vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
		end,
	},
	{
		"akinsho/toggleterm.nvim", -- Terminal inside Neovim
		version = "*",
		event = "VimEnter",
		opts = {
			open_mapping = [[<M-Enter>]],
			direction = "float",
		},
	},

	{
		"zk-org/zk-nvim", -- Note taking with Zettelkasten method
		config = function()
			require("zk").setup({
				picker = "fzf_lua",

				lsp = {
					config = {
						cmd = { "zk", "lsp" },
						name = "zk",
					},

					-- automatically attach buffers in a zk notebook that match the given filetypes
					auto_attach = {
						enabled = true,
						filetypes = { "markdown" },
					},
				},
			})
			-- Create a new note after asking for its title.
			vim.api.nvim_set_keymap(
				"n",
				"<leader>zn",
				"<Cmd>ZkNew { title = vim.fn.input('Title: ') }<CR>",
				{ noremap = true, silent = false, desc = "[Z]k [N]ew Note" }
			)

			-- Open notes.
			vim.api.nvim_set_keymap(
				"n",
				"<leader>zo",
				"<Cmd>ZkNotes { sort = { 'modified' } }<CR>",
				{ noremap = true, silent = false, desc = "[Z]k [O]pen Notes" }
			)
			-- Open notes associated with the selected tags.
			vim.api.nvim_set_keymap(
				"n",
				"<leader>zt",
				"<Cmd>ZkTags<CR>",
				{ noremap = true, silent = false, desc = "[Z]k Open Notes with [T]ags" }
			)

			-- Search for the notes matching a given query.
			vim.api.nvim_set_keymap(
				"n",
				"<leader>zf",
				"<Cmd>ZkNotes { sort = { 'modified' }, match = { vim.fn.input('Search: ') } }<CR>",
				{ noremap = true, silent = false, desc = "[Z]k [F]ind Notes" }
			)
			-- Search for the notes matching the current visual selection.
			vim.api.nvim_set_keymap(
				"v",
				"<leader>zf",
				":'<,'>ZkMatch<CR>",
				{ noremap = true, silent = false, desc = "[Z]k [F]ind Notes" }
			)
		end,
	},
	{
		"mrjones2014/smart-splits.nvim", -- Better window navigation
		config = function()
			require("smart-splits").setup({
				resize = { amount = 1 },
				move = { at_edge = "stop" },
			})
			-- Open/close splits
			vim.keymap.set("n", "<A-s>", "<C-W>s", { silent = true })
			vim.keymap.set("n", "<A-v>", "<C-W>v", { silent = true })
			vim.keymap.set("n", "<A-c>", ":close<CR>", { silent = true })
			-- moving between splits (also mapped in terminal mode so it works
			-- from inside :terminal buffers and toggleterm)
			vim.keymap.set({ "n", "t" }, "<A-h>", require("smart-splits").move_cursor_left)
			vim.keymap.set({ "n", "t" }, "<A-j>", require("smart-splits").move_cursor_down)
			vim.keymap.set({ "n", "t" }, "<A-k>", require("smart-splits").move_cursor_up)
			vim.keymap.set({ "n", "t" }, "<A-l>", require("smart-splits").move_cursor_right)
			-- resizing splits
			vim.keymap.set("n", "<A-C-h>", require("smart-splits").resize_left)
			vim.keymap.set("n", "<A-C-j>", require("smart-splits").resize_down)
			vim.keymap.set("n", "<A-C-k>", require("smart-splits").resize_up)
			vim.keymap.set("n", "<A-C-l>", require("smart-splits").resize_right)
			-- swapping buffers between windows
			vim.keymap.set("n", "<A-S-h>", require("smart-splits").swap_buf_left)
			vim.keymap.set("n", "<A-S-j>", require("smart-splits").swap_buf_down)
			vim.keymap.set("n", "<A-S-k>", require("smart-splits").swap_buf_up)
			vim.keymap.set("n", "<A-S-l>", require("smart-splits").swap_buf_right)
		end,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown" },
	},
	{
		"NeogitOrg/neogit",
		lazy = true,
		dependencies = {
			-- Only one of these is needed.
			"sindrets/diffview.nvim", -- optional
			"esmuellert/codediff.nvim", -- optional

			-- For a custom log pager
			"m00qek/baleia.nvim", -- optional

			-- Only one of these is needed.
			"nvim-telescope/telescope.nvim", -- optional
			"ibhagwan/fzf-lua", -- optional
			"nvim-mini/mini.pick", -- optional
			"folke/snacks.nvim", -- optional
		},
		cmd = "Neogit",
		keys = {
			{ "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
		},
	},
	{
		"iamcco/markdown-preview.nvim", -- Preview markdown files in browser
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		build = function()
			vim.fn["mkdp#util#install"]()
		end,
	},
}, {
	-- Use my own checkout of a "dev" plugin when there is one, GitHub otherwise
	dev = { path = "~/dev/own", fallback = true },
})
