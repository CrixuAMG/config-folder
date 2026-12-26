-- superfile.nvim (local): run superfile (spf) in a floating terminal and open
-- the file you pick in nvim. Uses `spf --chooser-file`: when you open a file in
-- spf it writes the path to that file and exits, and we :edit it.
local M = {}

M.config = {
    scale = 0.9, -- float size relative to the editor
    border = "rounded",
    open_for_directories = true, -- `nvim some/dir` opens spf instead of an empty buffer
}

local function find_cmd()
    for _, cmd in ipairs({ "spf", "superfile" }) do
        if vim.fn.executable(cmd) == 1 then
            return cmd
        end
    end
end

local function float_win(buf)
    local cols, lines = vim.o.columns, vim.o.lines
    local width = math.floor(cols * M.config.scale)
    local height = math.floor(lines * M.config.scale)
    return vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        col = math.floor((cols - width) / 2),
        row = math.floor((lines - height) / 2) - 1,
        style = "minimal",
        border = M.config.border,
        title = " superfile ",
        title_pos = "center",
    })
end

--- Open superfile in `dir` (default: directory of the current file, else cwd).
---@param dir string?
---@param on_close fun(chosen: string?)?
function M.open(dir, on_close)
    local cmd = find_cmd()
    if not cmd then
        vim.notify("superfile not found (tried spf, superfile)", vim.log.levels.ERROR)
        return
    end

    if not dir or dir == "" then
        local name = vim.api.nvim_buf_get_name(0)
        dir = (name ~= "" and vim.bo.buftype == "") and vim.fn.fnamemodify(name, ":p:h") or vim.fn.getcwd()
    end
    if vim.fn.isdirectory(dir) == 0 then
        dir = vim.fn.getcwd()
    end

    local prev_win = vim.api.nvim_get_current_win()
    local chooser = vim.fn.tempname()
    local buf = vim.api.nvim_create_buf(false, true)
    local win = float_win(buf)

    vim.fn.jobstart({ cmd, "--chooser-file", chooser, dir }, {
        term = true,
        on_exit = function()
            vim.schedule(function()
                if vim.api.nvim_win_is_valid(win) then
                    vim.api.nvim_win_close(win, true)
                end
                if vim.api.nvim_buf_is_valid(buf) then
                    vim.api.nvim_buf_delete(buf, { force = true })
                end

                local chosen
                if vim.fn.filereadable(chooser) == 1 then
                    chosen = vim.trim(vim.fn.readfile(chooser)[1] or "")
                    vim.fn.delete(chooser)
                end
                if chosen == "" then
                    chosen = nil
                end

                if vim.api.nvim_win_is_valid(prev_win) then
                    vim.api.nvim_set_current_win(prev_win)
                end
                if chosen then
                    vim.cmd.edit(vim.fn.fnameescape(chosen))
                end
                if on_close then
                    on_close(chosen)
                end
            end)
        end,
    })
    vim.cmd.startinsert()
end

local function hijack_directories()
    vim.api.nvim_create_autocmd("BufEnter", {
        group = vim.api.nvim_create_augroup("superfile_dirs", { clear = true }),
        callback = function(ev)
            local path = vim.api.nvim_buf_get_name(ev.buf)
            if path == "" or vim.fn.isdirectory(path) == 0 then
                return
            end
            vim.schedule(function()
                M.open(path, function(chosen)
                    -- drop the empty directory buffer once something else is shown
                    if vim.api.nvim_buf_is_valid(ev.buf) and (chosen or #vim.api.nvim_list_bufs() > 1) then
                        pcall(vim.api.nvim_buf_delete, ev.buf, { force = true })
                    end
                end)
            end)
        end,
    })
end

function M.setup(opts)
    M.config = vim.tbl_deep_extend("force", M.config, opts or {})
    if M.config.open_for_directories then
        hijack_directories()
    end
    vim.api.nvim_create_user_command("Superfile", function(o)
        M.open(o.args ~= "" and vim.fn.expand(o.args) or nil)
    end, { nargs = "?", complete = "dir", desc = "Open superfile" })
end

return M
