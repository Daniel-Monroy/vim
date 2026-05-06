return {
  {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    cmd = 'Neotree',
    keys = {
      { '<C-b>', '<cmd>Neotree toggle reveal left<cr>', desc = 'Explorer' },
      { '<leader>e', '<cmd>Neotree toggle reveal left<cr>', desc = 'Explorer' },
      { '<leader>E', '<cmd>Neotree reveal_force_cwd left<cr>', desc = 'Explorer cwd' },
    },
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-tree/nvim-web-devicons',
      'MunifTanjim/nui.nvim',
    },
    opts = {
      close_if_last_window = true,
      popup_border_style = 'rounded',
      enable_git_status = true,
      enable_diagnostics = true,
      default_component_configs = {
        indent = {
          with_expanders = true,
          expander_collapsed = '',
          expander_expanded = '',
        },
      },
      filesystem = {
        follow_current_file = { enabled = true },
        use_libuv_file_watcher = true,
        hijack_netrw_behavior = 'open_default',
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
      window = {
        width = 34,
        mappings = {
          ['<space>'] = 'none',
          ['l'] = 'open',
          ['h'] = 'close_node',
          ['v'] = 'open_vsplit',
          ['s'] = 'open_split',
        },
      },
    },
  },
  {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      quickfile = { enabled = true },
      input = { enabled = true },
      picker = {
        enabled = true,
        layout = { preset = 'telescope' },
        sources = {
          files = { hidden = true },
          grep = { hidden = true },
        },
      },
      indent = {
        enabled = true,
        animate = { enabled = false },
      },
      statuscolumn = { enabled = true },
      words = { enabled = true },
      lazygit = { enabled = true },
    },
    keys = {
      { '<C-p>', function() Snacks.picker.files() end, desc = 'Find files' },
      { '<leader><space>', function() Snacks.picker.buffers() end, desc = 'Find buffers' },
      { '<leader>ff', function() Snacks.picker.files() end, desc = 'Find files' },
      { '<leader>fr', function() Snacks.picker.recent() end, desc = 'Recent files' },
      { '<leader>fg', function() Snacks.picker.git_files() end, desc = 'Git files' },
      { '<leader>sg', function() Snacks.picker.grep() end, desc = 'Live grep' },
      { '<leader>sw', function() Snacks.picker.grep_word() end, desc = 'Search word' },
      { '<leader>sd', function() Snacks.picker.diagnostics() end, desc = 'Diagnostics' },
      { '<leader>sD', function() Snacks.picker.diagnostics_buffer() end, desc = 'Buffer diagnostics' },
      { '<leader>ss', function() Snacks.picker.lsp_symbols() end, desc = 'Document symbols' },
      { '<leader>sS', function() Snacks.picker.lsp_workspace_symbols() end, desc = 'Workspace symbols' },
      { '<leader>sk', function() Snacks.picker.keymaps() end, desc = 'Keymaps' },
      { '<leader>sc', function() Snacks.picker.commands() end, desc = 'Commands' },
      { '<leader>sh', function() Snacks.picker.help() end, desc = 'Help' },
      { '<leader>/', function() Snacks.picker.lines() end, desc = 'Search in buffer' },
      { '<leader>gg', function() Snacks.lazygit() end, desc = 'LazyGit' },
    },
  },
  {
    'echasnovski/mini.comment',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = {},
  },
  {
    'echasnovski/mini.ai',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = { n_lines = 500 },
  },
  {
    'echasnovski/mini.surround',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = {},
  },
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    opts = {
      check_ts = true,
      disable_filetype = { 'TelescopePrompt', 'snacks_picker_input' },
    },
  },
  {
    'RRethy/vim-illuminate',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = {
      delay = 200,
      large_file_cutoff = 2000,
    },
    config = function(_, opts)
      require('illuminate').configure(opts)
    end,
  },
  {
    'brenoprata10/nvim-highlight-colors',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = {
      render = 'background',
      enable_named_colors = false,
      enable_tailwind = true,
    },
  },
}
