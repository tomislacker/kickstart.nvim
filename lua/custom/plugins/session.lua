return {
  'rmagatti/auto-session',
  lazy = false,
  config = function()
    require('auto-session').setup {
      auto_session_suppress_dirs = { '~/', '/tmp' },
      auto_session_enabled = true,
      auto_restore_enabled = true,
    }
  end,
  keys = {
    { '<leader>us', '<cmd>SessionSave<CR>', desc = '[U]se Session (save)', mode = 'n' },
    { '<leader>uS', '<cmd>SessionSearch<CR>', desc = '[U]se [S]ession (search)', mode = 'n' },
  },
}
