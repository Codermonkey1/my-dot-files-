-- ============================================================================
-- THEME
-- ============================================================================
-- The "lyne" colorscheme (colors/lyne.lua, lua/lyne/) follows the shell
-- theme: the shell writes its palette to ~/.cache/lyne/nvim.json and runs
-- `:colorscheme rose-pine` in every open instance when the theme changes.
return {
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        priority = 1000,
        config = function()
            vim.opt.termguicolors = true

            require("rose-pine").setup({
                variant = "main",
                styles = {
                    transparency = true,
                    bold = true,
                    italic = true,
                },
            })

            vim.cmd.colorscheme("rose-pine")
        end,
    },
}
