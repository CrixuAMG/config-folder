local source = debug.getinfo(1, "S").source:sub(2)
local nvim_dir = vim.fs.dirname(vim.fs.dirname(source))
local cairn_spec = dofile(vim.fs.joinpath(nvim_dir, "lua", "plugins", "cairn.lua"))[1]

local dir = vim.fn.expand("~/Code/ai/cairn/clients/nvim")
assert(cairn_spec.dir == dir, "Unexpected cairn plugin directory: " .. tostring(cairn_spec.dir))
assert(cairn_spec.name == "cairn.nvim", "Unexpected cairn plugin name")
assert(
    cairn_spec.cond == (vim.uv.fs_stat(dir) ~= nil),
    "cairn should load exactly when its checkout exists"
)

local setup_opts
package.loaded["cairn"] = { setup = function(opts) setup_opts = opts end }
cairn_spec.config()
assert(setup_opts.keymaps.accept == "<C-y>", "Unexpected accept keymap")
assert(setup_opts.keymaps.dismiss == "<C-n>", "Unexpected dismiss keymap")

print("cairn config test passed")
