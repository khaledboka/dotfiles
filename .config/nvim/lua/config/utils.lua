local M = {}

local function toggle_line(line)
    local new_line = line:gsub("%- %[ %]", "- [x]", 1)
    if new_line == line then
        new_line = line:gsub("%- %[x%]", "- [ ]", 1)
    end
    return new_line
end

local function check_line(line)
    return line:gsub("%- %[ %]", "- [x]", 1)
end

local function uncheck_line(line)
    return line:gsub("%- %[x%]", "- [ ]", 1)
end

local function for_visual(helper)
    if vim.bo.filetype ~= "markdown" then
        return
    end
    pcall(vim.cmd, "normal! \27")
    local s = vim.api.nvim_buf_get_mark(0, "<")
    local e = vim.api.nvim_buf_get_mark(0, ">")
    local srow, erow = s[1], e[1]
    if srow == 0 or erow == 0 then
        return
    end
    if srow > erow then
        srow, erow = erow, srow
    end
    local lines = vim.api.nvim_buf_get_lines(0, srow - 1, erow, false)
    local changed = false
    for i, l in ipairs(lines) do
        local nl = helper(l)
        if nl ~= l then
            lines[i] = nl
            changed = true
        end
    end
    if changed then
        vim.api.nvim_buf_set_lines(0, srow - 1, erow, false, lines)
    end
end

function M.show_and_copy_path()
    local filepath = vim.fn.expand("%:p")
    vim.fn.setreg("+", filepath)
    vim.notify("Copied: " .. filepath, vim.log.levels.INFO)
end

function M.toggle_checkbox()
    if vim.bo.filetype ~= "markdown" then
        return
    end
    local cursor = vim.api.nvim_win_get_cursor(0)
    local line = vim.api.nvim_get_current_line()
    local new_line = toggle_line(line)
    if new_line ~= line then
        vim.api.nvim_set_current_line(new_line)
        vim.api.nvim_win_set_cursor(0, cursor)
    end
end

function M.toggle_checkbox_visual()
    for_visual(toggle_line)
end

function M.check_checkbox()
    if vim.bo.filetype ~= "markdown" then
        return
    end
    local cursor = vim.api.nvim_win_get_cursor(0)
    local line = vim.api.nvim_get_current_line()
    local new_line = check_line(line)
    if new_line ~= line then
        vim.api.nvim_set_current_line(new_line)
        vim.api.nvim_win_set_cursor(0, cursor)
    end
end

function M.check_checkbox_visual()
    for_visual(check_line)
end

function M.uncheck_checkbox()
    if vim.bo.filetype ~= "markdown" then
        return
    end
    local cursor = vim.api.nvim_win_get_cursor(0)
    local line = vim.api.nvim_get_current_line()
    local new_line = uncheck_line(line)
    if new_line ~= line then
        vim.api.nvim_set_current_line(new_line)
        vim.api.nvim_win_set_cursor(0, cursor)
    end
end

function M.uncheck_checkbox_visual()
    for_visual(uncheck_line)
end

return M
