-- ~/.config/nvim/init.lua
-- macOS configuration: uv + pyenv

-- Disable netrw; Oil is used as the file explorer.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- General settings
vim.opt.mouse = "a"
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"
vim.opt.number = true
vim.opt.cursorline = false
vim.opt.swapfile = false
vim.opt.scrolloff = 7
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.fileformat = "unix"
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus" -- Use the macOS system clipboard for y/p.
vim.g.mapleader = ","

vim.keymap.set("v", "<D-c>", '"+y', { noremap = true, silent = true })
vim.keymap.set("n", "<D-c>", '"+yy', { noremap = true, silent = true })

vim.keymap.set("n", "<D-v>", '"+p', { noremap = true, silent = true })
vim.keymap.set("i", "<D-v>", '<C-r>+', { noremap = true, silent = true })

-- Python: run through uv so the project environment/version is respected.
vim.api.nvim_create_autocmd("FileType", {
    pattern = "python",
    callback = function(args)
        vim.opt_local.colorcolumn = "80"
        local opts = { buffer = args.buf, silent = true }
        vim.keymap.set("n", "<C-h>", "<Cmd>write<CR><Cmd>!uv run python %<CR>", opts)
        vim.keymap.set("i", "<C-h>", "<Esc><Cmd>write<CR><Cmd>!uv run python %<CR>", opts)
    end,
})

-- C: compile and run the current file.
vim.api.nvim_create_autocmd("FileType", {
    pattern = "c",
    callback = function(args)
        local opts = { buffer = args.buf, silent = true }
        vim.keymap.set("n", "<C-h>", "<Cmd>write<CR><Cmd>!gcc % -o out && ./out<CR>", opts)
        vim.keymap.set("i", "<C-h>", "<Esc><Cmd>write<CR><Cmd>!gcc % -o out && ./out<CR>", opts)
    end,
})

-- Shell and Go: save and run the current file.
-- Go files are normally better run with `go run .` in module-based projects;
-- this mapping preserves the original behavior for executable scripts.
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "sh", "go" },
    callback = function(args)
        local opts = { buffer = args.buf, silent = true }
        vim.keymap.set("n", "<C-h>", "<Cmd>write<CR><Cmd>!%<CR>", opts)
        vim.keymap.set("i", "<C-h>", "<Esc><Cmd>write<CR><Cmd>!%<CR>", opts)
    end,
})

-- Common keymaps
vim.keymap.set("i", "jk", "<Esc>", { noremap = true })
vim.keymap.set("n", ",<Space>", "<Cmd>nohlsearch<CR>", { noremap = true })
vim.keymap.set("n", "H", "gT", { noremap = true }) -- Previous tab
vim.keymap.set("n", "L", "gt", { noremap = true }) -- Next tab
vim.keymap.set("n", ",f", "<Cmd>Telescope find_files<CR>", { noremap = true })
vim.keymap.set("n", ",g", "<Cmd>Telescope live_grep<CR>", { noremap = true })
vim.keymap.set("n", "gw", "<Cmd>bp<Bar>bd #<CR>", { noremap = true, silent = true })

-- Plugin manager: lazy.nvim (bootstrapped automatically if missing).
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local snip_path = vim.fn.stdpath("config") .. "/snippets"
            require("luasnip.loaders.from_lua").lazy_load({ paths = snip_path })

            vim.keymap.set({ "i", "s" }, "<Tab>", function()
                if ls.expand_or_jumpable() then
                    ls.expand_or_jump()
                end
            end, { silent = true })

            vim.keymap.set({ "i", "s" }, "<S-Tab>", function()
                if ls.jumpable(-1) then
                    ls.jump(-1)
                end
            end, { silent = true })
        end,
    },
    "nvim-lua/plenary.nvim",
    "neovim/nvim-lspconfig",
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "saadparwaiz1/cmp_luasnip",
            "L3MON4D3/LuaSnip",
        },
    },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master", -- Keep compatibility with nvim-treesitter.configs
        build = ":TSUpdate",
    },
    "morhetz/gruvbox",
    "ayu-theme/ayu-vim",
    "sainnhe/gruvbox-material",
    "rebelot/kanagawa.nvim",
    {
        "numToStr/Comment.nvim",
        config = function()
            require("Comment").setup({
                padding = true,
                toggler = {
                    line = ",cc",
                    block = ",cb",
                },
                opleader = {
                    line = ",c",
                    block = ",b",
                },
            })
        end,
    },
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            {
                "nvim-telescope/telescope-fzf-native.nvim",
                build = "make",
            },
        },
    },
    "Pocco81/auto-save.nvim",
    "nvimtools/none-ls.nvim",
    { "kaarmu/typst.vim", ft = { "typst" } },
    {
        "stevearc/oil.nvim",
        config = function()
            require("oil").setup({
                keymaps = {
                    ["t"] = {
                        "actions.select",
                        opts = { tab = true },
                    },
                },
            })
        end,
    },
    {
        "nvim-mini/mini.surround",
        config = function()
            require("mini.surround").setup()
        end,
    },
})

-- Colorscheme
vim.cmd.colorscheme("kanagawa-dragon")

-- LSP capabilities and keymaps
local capabilities = require("cmp_nvim_lsp").default_capabilities()
local on_attach = function(_, bufnr)
    local opts = { buffer = bufnr, noremap = true, silent = true }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
    vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
    vim.keymap.set("n", "<space>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "<space>e", vim.diagnostic.open_float, opts)
    vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
    vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
    vim.keymap.set("n", "<space>q", vim.diagnostic.setloclist, opts)
    vim.keymap.set("n", "<space>f", function()
        vim.lsp.buf.format({ async = true })
    end, opts)
end

-- Neovim 0.11+ built-in LSP configuration API
vim.lsp.config("pyright", {
    capabilities = capabilities,
    on_attach = on_attach,
    settings = {
        python = {
            analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "workspace",
            },
        },
    },
})
vim.lsp.enable("pyright")

vim.lsp.config("ts_ls", {
    capabilities = capabilities,
    on_attach = on_attach,
})
vim.lsp.enable("ts_ls")

vim.lsp.config("gopls", {
    cmd = { "gopls" },
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
        gopls = {
            analyses = {
                unusedparams = true,
            },
            staticcheck = true,
        },
    },
})
vim.lsp.enable("gopls")

vim.lsp.config("rust_analyzer", {
    cmd = { "rust-analyzer" },
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
        ["rust-analyzer"] = {
            cargo = { allFeatures = true },
            procMacro = { enable = true },
        },
    },
})
vim.lsp.enable("rust_analyzer")

-- none-ls keeps the Lua module name `null-ls`.
local null_ls = require("null-ls")
null_ls.setup({
    sources = {
        null_ls.builtins.formatting.prettier,
    },
})

-- Telescope
require("telescope").setup({
    defaults = {
        file_ignore_patterns = {
            "%.pyc$",
            "__pycache__/",
            "%.pyo$",
        },
    },
})
pcall(require("telescope").load_extension, "fzf")

-- Auto-save
require("auto-save").setup()

-- Completion
local cmp = require("cmp")
cmp.setup({
    completion = {
        autocomplete = false,
    },
    mapping = {
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<C-p>"] = cmp.mapping.select_prev_item(),
        ["<C-n>"] = cmp.mapping.select_next_item(),
    },
    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
    }),
})

-- Transparent background
vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "NonText", { bg = "NONE" })
vim.api.nvim_set_hl(0, "LineNr", { bg = "NONE" })
vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "NONE" })

-- LuaSnip
require("luasnip").config.set_config({
    history = true,
    updateevents = "TextChanged,TextChangedI",
})

-- Treesitter
require("nvim-treesitter.configs").setup({
    ensure_installed = { "python", "bash", "markdown", "markdown_inline" },
    highlight = {
        enable = true,
        disable = { "markdown" },
    },
})

vim.g.markdown_fenced_languages = {
    "python",
    "bash=sh",
    "shell=sh",
}

-- Text object for content inside triple-backtick Markdown fences.
local function set_triple_backtick_region()
    local start_line = vim.fn.search("```", "bW")
    if start_line == 0 then
        return
    end

    local end_line = vim.fn.search("```", "W")
    if end_line == 0 or end_line <= start_line + 1 then
        return
    end

    vim.fn.setpos("'<", { 0, start_line + 1, 1, 0 })
    vim.fn.setpos("'>", { 0, end_line - 1, 999, 0 })
end

vim.keymap.set("x", "i`", function()
    set_triple_backtick_region()
    vim.cmd("normal! gv")
end, { noremap = true, silent = true })

vim.keymap.set("o", "i`", function()
    set_triple_backtick_region()
    return "gv"
end, { noremap = true, silent = true, expr = true })

-- Treat JSONL files as JSON for syntax highlighting.
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = "*.jsonl",
    callback = function(args)
        vim.bo[args.buf].filetype = "json"
    end,
})
