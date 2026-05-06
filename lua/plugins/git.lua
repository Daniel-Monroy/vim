local function git_system(args)
  local output = vim.fn.systemlist(vim.list_extend({ 'git' }, args))
  return output, vim.v.shell_error
end

local function fugitive_smart_push()
  git_system { 'rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}' }

  if vim.v.shell_error == 0 then
    vim.cmd 'Git push'
    return
  end

  local branch_output = git_system { 'branch', '--show-current' }
  local branch = branch_output[1]

  if not branch or branch == '' then
    vim.notify('No git branch detected for push', vim.log.levels.WARN)
    return
  end

  vim.cmd('Git push -u origin ' .. vim.fn.fnameescape(branch))
end

return {
  {
    'tpope/vim-fugitive',
	    cmd = { 'Git', 'G', 'Gdiffsplit', 'Gvdiffsplit', 'Gedit', 'Gread', 'Gwrite', 'Ggrep', 'GMove', 'GRename', 'GDelete' },
	    keys = {
	      { '<leader>gS', '<cmd>Git<cr>', desc = 'Git status' },
	      {
	        '<leader>gn',
	        function()
	          local branch = vim.fn.input 'New branch: '
	          if branch ~= '' then
	            vim.cmd('Git switch -c ' .. vim.fn.fnameescape(branch))
	          end
	        end,
	        desc = 'Create git branch',
	      },
	      {
	        '<leader>gc',
	        function()
	          local message = vim.fn.input 'Commit message: '
	          if message ~= '' then
	            vim.cmd('Git commit -m ' .. vim.fn.shellescape(message))
	          else
	            vim.cmd 'Git commit'
	          end
	        end,
	        desc = 'Git commit',
	      },
	      { '<leader>gP', fugitive_smart_push, desc = 'Smart git push' },
      { '<leader>gF', '<cmd>Git fetch --all --prune<cr>', desc = 'Git fetch' },
      { '<leader>gL', '<cmd>Git pull<cr>', desc = 'Git pull' },
      { '<leader>gA', '<cmd>Git add %<cr>', desc = 'Git add current file' },
    },
  },
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = {
      signs = {
        add = { text = '▎' },
        change = { text = '▎' },
        delete = { text = '' },
        topdelete = { text = '' },
        changedelete = { text = '▎' },
        untracked = { text = '▎' },
      },
      current_line_blame = false,
      on_attach = function(bufnr)
        local gitsigns = require 'gitsigns'
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map('n', ']c', function()
          if vim.wo.diff then
            vim.cmd.normal { ']c', bang = true }
          else
            gitsigns.nav_hunk 'next'
          end
        end, 'Next git change')

        map('n', '[c', function()
          if vim.wo.diff then
            vim.cmd.normal { '[c', bang = true }
          else
            gitsigns.nav_hunk 'prev'
          end
        end, 'Previous git change')

        map('n', '<leader>gp', gitsigns.preview_hunk, 'Preview hunk')
        map('n', '<leader>gb', function() gitsigns.blame_line { full = true } end, 'Blame line')
        map('n', '<leader>gB', gitsigns.toggle_current_line_blame, 'Toggle line blame')
        map('n', '<leader>gd', gitsigns.diffthis, 'Diff this')
        map('n', '<leader>gD', function() gitsigns.diffthis '~' end, 'Diff against last commit')
        map('n', '<leader>gs', gitsigns.stage_hunk, 'Stage hunk')
        map('n', '<leader>gr', gitsigns.reset_hunk, 'Reset hunk')
        map('v', '<leader>gs', function() gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'Stage hunk')
        map('v', '<leader>gr', function() gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'Reset hunk')
      end,
    },
  },
  {
    'sindrets/diffview.nvim',
    cmd = { 'DiffviewOpen', 'DiffviewFileHistory' },
    keys = {
      { '<leader>gdo', '<cmd>DiffviewOpen<cr>', desc = 'Open diff view' },
      { '<leader>gdc', '<cmd>DiffviewClose<cr>', desc = 'Close diff view' },
      { '<leader>gh', '<cmd>DiffviewFileHistory %<cr>', desc = 'File history' },
      { '<leader>gH', '<cmd>DiffviewFileHistory<cr>', desc = 'Repo history' },
    },
    dependencies = { 'nvim-lua/plenary.nvim' },
  },
}
