return {
  {
    'folke/tokyonight.nvim',
    priority = 1000,
    lazy = false,
    opts = {
      style = 'night',
      transparent = false,
      terminal_colors = true,
      styles = {
        comments = { italic = false },
        keywords = { italic = false },
        functions = {},
        variables = {},
        sidebars = 'dark',
        floats = 'dark',
      },
      dim_inactive = false,
      lualine_bold = true,
    },
    config = function(_, opts)
      require('tokyonight').setup(opts)
      vim.cmd.colorscheme 'tokyonight-night'
    end,
  },
  {
    'Mofiqul/vscode.nvim',
    lazy = true,
    config = function()
      require('vscode').setup {
        transparent = false,
        italic_comments = false,
        disable_nvimtree_bg = true,
      }
      vim.cmd.colorscheme 'vscode'
    end,
  },
  {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      options = {
        theme = 'tokyonight',
        globalstatus = true,
        component_separators = '',
        section_separators = '',
        disabled_filetypes = { statusline = { 'dashboard', 'alpha' } },
      },
      sections = {
        lualine_c = {
          {
            'filename',
            path = 1,
            symbols = { modified = ' ●', readonly = ' ', unnamed = '[No Name]' },
          },
        },
      },
    },
  },
  {
    'akinsho/bufferline.nvim',
    version = '*',
    event = 'VeryLazy',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    keys = {
      { '<leader>bp', '<cmd>BufferLineTogglePin<cr>', desc = 'Pin buffer' },
      { '<leader>bP', '<cmd>BufferLineGroupClose ungrouped<cr>', desc = 'Close unpinned buffers' },
      { '<leader>br', '<cmd>BufferLineCloseRight<cr>', desc = 'Close buffers right' },
      { '<leader>bl', '<cmd>BufferLineCloseLeft<cr>', desc = 'Close buffers left' },
      { '<Tab>', '<cmd>BufferLineCycleNext<cr>', desc = 'Next buffer' },
      { '<S-Tab>', '<cmd>BufferLineCyclePrev<cr>', desc = 'Previous buffer' },
    },
    opts = {
      options = {
        mode = 'buffers',
        diagnostics = 'nvim_lsp',
        always_show_bufferline = false,
        show_buffer_close_icons = false,
        show_close_icon = false,
        separator_style = 'thin',
        offsets = {
          {
            filetype = 'neo-tree',
            text = 'Explorer',
            text_align = 'left',
            separator = true,
          },
        },
      },
    },
  },
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
      delay = 400,
      icons = { mappings = vim.g.have_nerd_font },
      spec = {
        { '<leader>b', group = 'Buffers' },
        { '<leader>a', group = 'AI/Copilot' },
        { '<leader>c', group = 'Code' },
        { '<leader>f', group = 'Find/File' },
        { '<leader>g', group = 'Git' },
        { '<leader>l', group = 'Laravel' },
        { '<leader>s', group = 'Search' },
        { '<leader>u', group = 'UI toggles' },
        { '<leader>w', group = 'Write' },
        { '<leader>q', group = 'Quit/Quickfix' },
      },
    },
  },
  {
    'rcarriga/nvim-notify',
    lazy = false,
    opts = {
      stages = 'fade',
      timeout = 2500,
      background_colour = '#1e1e1e',
    },
    init = function()
      vim.notify = require 'notify'
    end,
  },
  {
    'folke/noice.nvim',
    event = 'VeryLazy',
    dependencies = {
      'MunifTanjim/nui.nvim',
      'rcarriga/nvim-notify',
    },
    opts = {
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
        lsp_doc_border = true,
      },
      lsp = {
        override = {
          ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
          ['vim.lsp.util.stylize_markdown'] = true,
          ['cmp.entry.get_documentation'] = true,
        },
      },
    },
  },
  {
    'folke/todo-comments.nvim',
    event = { 'BufReadPost', 'BufNewFile' },
    dependencies = { 'nvim-lua/plenary.nvim' },
    keys = {
      { ']t', function() require('todo-comments').jump_next() end, desc = 'Next todo comment' },
      { '[t', function() require('todo-comments').jump_prev() end, desc = 'Previous todo comment' },
      { '<leader>st', '<cmd>TodoTrouble<cr>', desc = 'Todo comments' },
    },
    opts = {},
  },
}
