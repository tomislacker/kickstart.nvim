-- Render ANSI escape codes in buffers (piped output, captured logs, CI output).

vim.pack.add { 'https://github.com/m00qek/baleia.nvim' }

vim.g.baleia = require('baleia').setup {}

-- Manually colorize the current buffer (e.g. for piped/captured output)
vim.api.nvim_create_user_command(
  'Baleia',
  function() vim.g.baleia.once(vim.api.nvim_get_current_buf()) end,
  { desc = 'Render ANSI escape codes in the current buffer' }
)

-- Automatically colorize log-style files (re-runs as the buffer changes)
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
  group = vim.api.nvim_create_augroup('custom-baleia', { clear = true }),
  pattern = { '*.log', '*.ansi', '*.txt' },
  callback = function(args) vim.g.baleia.automatically(args.buf) end,
  desc = 'Auto-render ANSI codes in log files',
})

vim.keymap.set('n', '<leader>ua', '<cmd>Baleia<CR>', { desc = '[U]se [A]NSI colors (colorize buffer)' })
