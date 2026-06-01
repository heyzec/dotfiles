-- Source traditional vimrc first
local vimrc = vim.fn.stdpath 'config' .. '/vimrc'
vim.cmd.source(vimrc)

-- Source lua config next
require 'heyzec'

-- Ghost test
local ns_id = vim.api.nvim_create_namespace 'ghosting'
vim.api.nvim_create_autocmd({ 'UIEnter', 'BufReadPost', 'TextChanged', 'TextChangedI' }, {
  pattern = '*',
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    vim.api.nvim_buf_clear_namespace(bufnr, ns_id, 0, -1)

    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

    for linenr, line in ipairs(lines) do
      local s, e, value = string.find(line, 'Ts: +(%d+)') -- refer to https://www.lua.org/pil/20.2.html
      if s then
        local timestamp = tonumber(value)

        local now = os.time()
        local local_time = os.date('*t', now)
        local utc_time = os.date('!*t', now)

        local offset_sec = os.difftime(os.time(local_time), os.time(utc_time))
        local offset_hours = offset_sec / 3600
        assert(offset_hours == 8, 'Offset hours is not 8')

        local fmt = '%Y-%m-%d %H:%M:%S'
        local display = ''
        display = display .. 'GMT+7: ' .. os.date(fmt, timestamp - 3600)
        -- display = display .. '  ' .. 'GMT+8: ' .. os.date(fmt, timestamp)

        local opts = {
          virt_text = { { display, 'HighlightGroup' } },
          virt_text_pos = 'eol',
        }
        vim.api.nvim_buf_set_extmark(bufnr, ns_id, linenr - 1, 0, opts)
      end
    end
  end,
})
