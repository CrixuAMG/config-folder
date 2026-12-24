-- cairn's Neovim client (next edit suggestions) lives in the local cairn
-- checkout, which has no remote to fall back to. Load it only where that
-- checkout exists, so this config still starts cleanly on other machines.
local dir = vim.fn.expand("~/Code/ai/cairn/clients/nvim")

return {
    {
        dir = dir,
        name = "cairn.nvim",
        cond = vim.uv.fs_stat(dir) ~= nil,
        config = function()
            require("cairn").setup({ keymaps = { accept = "<C-y>", dismiss = "<C-n>" } })
        end,
    },
}
