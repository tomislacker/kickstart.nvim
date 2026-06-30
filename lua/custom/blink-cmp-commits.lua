-- Custom blink.cmp source for conventional commit types
local M = {}

M.new = function()
  return setmetatable({}, { __index = M })
end

M.get_completions = function(self, ctx, callback)
  local commit_types = {
    {
      label = 'feat',
      kind = 'Keyword',
      documentation = 'A new feature',
      insert_text = 'feat',
    },
    {
      label = 'fix',
      kind = 'Keyword',
      documentation = 'A bug fix',
      insert_text = 'fix',
    },
    {
      label = 'refactor',
      kind = 'Keyword',
      documentation = 'Code refactoring without feature or bug changes',
      insert_text = 'refactor',
    },
    {
      label = 'perf',
      kind = 'Keyword',
      documentation = 'Performance improvement',
      insert_text = 'perf',
    },
    {
      label = 'test',
      kind = 'Keyword',
      documentation = 'Adding or updating tests',
      insert_text = 'test',
    },
    {
      label = 'docs',
      kind = 'Keyword',
      documentation = 'Documentation only changes',
      insert_text = 'docs',
    },
    {
      label = 'style',
      kind = 'Keyword',
      documentation = 'Changes that do not affect code meaning (formatting, etc)',
      insert_text = 'style',
    },
    {
      label = 'chore',
      kind = 'Keyword',
      documentation = 'Changes to build process, dependencies, or tooling',
      insert_text = 'chore',
    },
    {
      label = 'ci',
      kind = 'Keyword',
      documentation = 'Changes to CI/CD configuration files and scripts',
      insert_text = 'ci',
    },
    {
      label = 'revert',
      kind = 'Keyword',
      documentation = 'Reverts a previous commit',
      insert_text = 'revert',
    },
  }

  callback { items = commit_types, is_incomplete_forward = false }
end

return M
