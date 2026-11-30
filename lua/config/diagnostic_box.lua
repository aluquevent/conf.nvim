-- Shows the diagnostics of the cursor line in a box at the bottom of the screen
local M = {}

local MAX_HEIGHT = 8
local ns = vim.api.nvim_create_namespace("diagnostic_box")
local buf, win

local S = vim.diagnostic.severity
local ICONS = { [S.ERROR] = "󰅚 ", [S.WARN] = "󰀪 ", [S.INFO] = "󰋽 ", [S.HINT] = "󰌶 " }
local GROUPS = {
    [S.ERROR] = "DiagnosticError",
    [S.WARN] = "DiagnosticWarn",
    [S.INFO] = "DiagnosticInfo",
    [S.HINT] = "DiagnosticHint",
}

local function hide()
    if win and vim.api.nvim_win_is_valid(win) then
        pcall(vim.api.nvim_win_close, win, true)
    end
    win = nil
end

-- Only normal files: not fzf, oil, floating windows or the command-line window
local function can_show()
    local current = vim.api.nvim_get_current_win()
    return vim.api.nvim_get_mode().mode:sub(1, 1) == "n"
        and vim.bo.buftype == ""
        and vim.api.nvim_win_get_config(current).relative == ""
        and vim.fn.getcmdwintype() == ""
end

local function update()
    if not can_show() then
        return hide()
    end
    local items = vim.diagnostic.get(0, { lnum = vim.api.nvim_win_get_cursor(0)[1] - 1 })
    if #items == 0 then
        return hide()
    end
    table.sort(items, function(a, b)
        return a.severity < b.severity
    end)

    local lines, groups = {}, {}
    for _, d in ipairs(items) do
        for i, text in ipairs(vim.split(d.message, "\n")) do
            local prefix = i == 1 and (ICONS[d.severity] .. (d.source and d.source .. ": " or "")) or "  "
            lines[#lines + 1] = prefix .. text
            groups[#groups + 1] = GROUPS[d.severity]
        end
    end

    if not (buf and vim.api.nvim_buf_is_valid(buf)) then
        buf = vim.api.nvim_create_buf(false, true)
    end
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
    vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
    for i, group in ipairs(groups) do
        vim.api.nvim_buf_set_extmark(buf, ns, i - 1, 0, { end_col = #lines[i], hl_group = group })
    end

    local statusline = vim.o.laststatus > 0 and 1 or 0
    local opts = {
        relative = "editor",
        anchor = "SW",
        row = vim.o.lines - vim.o.cmdheight - statusline,
        col = 0,
        width = math.max(vim.o.columns - 2, 1),
        height = 1,
        style = "minimal",
        border = "rounded",
        title = " Diagnostics ",
        focusable = false,
        zindex = 30,
    }
    if win and vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_set_config(win, opts)
    else
        opts.noautocmd = true
        win = vim.api.nvim_open_win(buf, false, opts)
        opts.noautocmd = nil
        vim.wo[win].wrap = true
        vim.wo[win].linebreak = true
    end
    opts.height = math.min(vim.api.nvim_win_text_height(win, {}).all, MAX_HEIGHT)
    -- Never cover the cursor line: use the top of the screen instead
    if vim.fn.screenrow() > opts.row - opts.height - 2 then
        opts.anchor, opts.row = "NW", vim.o.showtabline > 0 and 1 or 0
    end
    vim.api.nvim_win_set_config(win, opts)
end

local function set_highlights()
    vim.api.nvim_set_hl(0, "DiagnosticLineError", { bg = "#43242B" })
    vim.api.nvim_set_hl(0, "DiagnosticLineWarn", { bg = "#49443C" })
end

function M.setup()
    local group = vim.api.nvim_create_augroup("diagnostic-box", { clear = true })
    set_highlights()
    vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_highlights })
    vim.api.nvim_create_autocmd(
        { "CursorMoved", "DiagnosticChanged", "ModeChanged", "BufEnter", "WinEnter", "VimResized" },
        { group = group, callback = vim.schedule_wrap(update) }
    )
    vim.api.nvim_create_autocmd("TabLeave", { group = group, callback = hide })
end

return M
