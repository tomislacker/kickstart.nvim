-- Persistent buffer sessions, restored automatically per working directory.

vim.pack.add { 'https://github.com/rmagatti/auto-session' }

require('auto-session').setup {
  -- NOTE: These were previously named `auto_session_enabled`, `auto_restore_enabled` and
  -- `auto_session_suppress_dirs`. auto-session renamed them, and the old names are no longer
  -- read at all -- see `:help auto-session.config`.
  enabled = true,
  auto_save = true,
  auto_restore = true,
  suppressed_dirs = { '~/', '/tmp' },
}

vim.keymap.set('n', '<leader>us', '<cmd>SessionSave<CR>', { desc = '[U]se Session (save)' })
vim.keymap.set('n', '<leader>uS', '<cmd>SessionSearch<CR>', { desc = '[U]se [S]ession (search)' })
