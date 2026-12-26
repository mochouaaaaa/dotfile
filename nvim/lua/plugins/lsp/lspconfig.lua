return {
    "neovim/nvim-lspconfig",
    opts = {
        inlay_hints = {
            enabled = true,
        },
        folds = {
            enabled = false,
        },
        servers = {
            ["*"] = {
                keys = {
                    -- Disable a keymap
                    { "gd", false },
                },
            },
        },
    },
}
