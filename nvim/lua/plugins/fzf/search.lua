local HEADER = "`<alt-i>` use .gitignore"
local custom_key = require("util.keymap")

return {
    "ibhagwan/fzf-lua",
    opts = {
        files = {
            header = HEADER,
            prompt = " ",
            git_icons = true,
            path_shorten = 6,
            cwd = vim.fn.exepath("%:p:h"),
            cwd_prompt = true,
            cwd_header = false,
            hidden = false,
        },
        grep = {
            header = false,
            prompt = " ",
            input_prompt = "Grep For❯ ",
            git_icons = true,
            rg_glob = true,
        },
    },
    keys = function()
        return {
            { "<leader>fk", "<cmd>FzfLua keymaps<cr>", desc = "Key Maps" },
        }
    end,
}
