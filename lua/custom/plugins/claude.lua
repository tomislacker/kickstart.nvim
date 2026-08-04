-- Claude Code in Neovim: runs a local WebSocket server that the `claude` CLI connects to,
-- the same protocol the official VS Code/JetBrains extensions use. Claude then sees the
-- current buffer and visual selection live, and its edits arrive as reviewable diffs.

vim.pack.add {
  'https://github.com/coder/claudecode.nvim',
  -- snacks.nvim is here purely as claudecode's terminal backend. Nothing else in this
  -- config uses it; move it to its own file if you ever adopt more of it.
  'https://github.com/folke/snacks.nvim',
}

-- Every snacks sub-plugin is opt-in, so an empty table leaves picker/notifier/dashboard/etc.
-- all disabled. `Snacks.terminal` is an on-demand utility and needs no `enabled` flag.
require('snacks').setup {}

require('claudecode').setup {
  terminal = {
    provider = 'snacks',
    split_side = 'right',
    split_width_percentage = 0.35,
  },
  diff_opts = {
    -- VS Code style: deletions struck through in red, additions in green, in one buffer.
    layout = 'unified',
  },
}

require('which-key').add { { '<leader>a', group = '[A]I / Claude Code' } }

vim.keymap.set('n', '<leader>ac', '<cmd>ClaudeCode<CR>', { desc = '[A]I: toggle [C]laude' })
vim.keymap.set('n', '<leader>af', '<cmd>ClaudeCodeFocus<CR>', { desc = '[A]I: [F]ocus Claude' })
vim.keymap.set('n', '<leader>ar', '<cmd>ClaudeCode --resume<CR>', { desc = '[A]I: [R]esume a past session' })
vim.keymap.set('n', '<leader>aC', '<cmd>ClaudeCode --continue<CR>', { desc = '[A]I: [C]ontinue last session' })
vim.keymap.set('n', '<leader>am', '<cmd>ClaudeCodeSelectModel<CR>', { desc = '[A]I: select [M]odel' })
vim.keymap.set('n', '<leader>ab', '<cmd>ClaudeCodeAdd %<CR>', { desc = '[A]I: add current [B]uffer to context' })
vim.keymap.set('v', '<leader>as', '<cmd>ClaudeCodeSend<CR>', { desc = '[A]I: [S]end selection' })
vim.keymap.set('n', '<leader>aA', '<cmd>ClaudeCodeDiffAccept<CR>', { desc = '[A]I: [A]ccept diff' })
vim.keymap.set('n', '<leader>ad', '<cmd>ClaudeCodeDiffDeny<CR>', { desc = '[A]I: [D]eny diff' })

local augroup = vim.api.nvim_create_augroup('custom-claudecode', { clear = true })

-- Upstream expresses this as a lazy.nvim `keys = { ft = ... }` entry, which vim.pack has no
-- equivalent for. neo-tree is the only file explorer installed.
vim.api.nvim_create_autocmd('FileType', {
  group = augroup,
  pattern = 'neo-tree',
  callback = function(args) vim.keymap.set('n', '<leader>as', '<cmd>ClaudeCodeTreeAdd<CR>', { buffer = args.buf, desc = '[A]I: add file to context' }) end,
  desc = 'Add the file under the cursor to Claude context from neo-tree',
})

-- init.lua maps <Esc><Esc> globally in terminal mode to leave terminal mode, which swallows
-- Claude's own Esc Esc (edit previous message). A global map can't be deleted per-buffer, so
-- shadow it with a buffer-local map whose RHS is the literal keys. <C-\><C-n> still reaches
-- Normal mode here.
--
-- Identify the buffer by the env var claudecode injects, not by the buffer name: the name is
-- `term://<cwd>//<pid>:<cmd>`, so matching 'claude' in it would also catch any ordinary
-- terminal opened somewhere under ~/.claude or a claude-named repo. b:snacks_terminal is
-- already populated by the time TermOpen fires (FileType fires too early for it).
vim.api.nvim_create_autocmd('TermOpen', {
  group = augroup,
  callback = function(args)
    local term = vim.b[args.buf].snacks_terminal
    if not (term and term.env and term.env.CLAUDE_CODE_SSE_PORT) then return end
    vim.keymap.set('t', '<Esc><Esc>', '<Esc><Esc>', { buffer = args.buf, remap = false, desc = 'Pass Esc Esc through to Claude' })
  end,
  desc = 'Let Claude Code handle Esc Esc instead of exiting terminal mode',
})
