vim.g.mapleader = " "
vim.g.maplocalleader = " "

local isNix = vim.g.IS_NIX == true

-- Only bootstrap lazy.nvim when it isn't provided by NVF.
if not isNix then
    local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
    if not vim.uv.fs_stat(lazypath) then
        local out = vim.fn.system({
            "git",
            "clone",
            "--filter=blob:none",
            "--branch=stable",
            "https://github.com/folke/lazy.nvim.git",
            lazypath,
        })
        if vim.v.shell_error ~= 0 then
            vim.api.nvim_echo({
                { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
                { out, "WarningMsg" },
                { "\nPress any key to exit..." },
            }, true, {})
            vim.fn.getchar()
            os.exit(1)
        end
    end
    vim.opt.rtp:prepend(lazypath)
end

require("config.neovide")

require("lazy").setup({
    spec = {
        {
            "LazyVim/LazyVim",
            import = "lazyvim.plugins",
            opts = {
                colorscheme = function() end,
            },
        },
        -- custom plugins
        { import = "plugins" },
        {
            "smart-splits-nvim/smart-splits.nvim",
            optional = true,
            lazy = false,
        },

        -- NVF supplies language tools and prebuilt parsers instead of LazyVim.
        { "mason-org/mason.nvim", enabled = not isNix },
        { "mason-org/mason-lspconfig.nvim", enabled = not isNix },
        { "jay-babu/mason-nvim-dap.nvim", enabled = not isNix },
        { "nvim-treesitter/nvim-treesitter", enabled = not isNix },
        { "nvim-treesitter/nvim-treesitter-textobjects", enabled = not isNix },
        { "folke/tokyonight.nvim", enabled = not isNix },
        { "nvim-lualine/lualine.nvim", enabled = not isNix },
        { "akinsho/bufferline.nvim", enabled = not isNix },
    },
    ui = {
        border = "rounded",
        backdrop = 100,
    },
    defaults = {
        lazy = not isNix,
        version = false, -- 永远使用最新的 git commit 版本
        -- keymaps = false,
    },
    checker = { enabled = false }, -- 自动检查插件更新
    performance = {
        -- Preserve Nix-installed start packages on packpath.
        reset_packpath = false,
        rtp = {
            reset = false, -- Keep the runtime paths configured by NVF.
            disabled_plugins = {
                "gzip", -- "matchit",
                -- "matchparen",
                -- "netrwPlugin",
                "tarPlugin",
                "tohtml",
                "tutor",
                "zipPlugin",
            },
        },
    },
})
