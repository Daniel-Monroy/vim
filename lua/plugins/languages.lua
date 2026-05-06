return {
  {
    'adalessa/laravel.nvim',
    dependencies = {
      'tpope/vim-dotenv',
      'MunifTanjim/nui.nvim',
      'nvim-lua/plenary.nvim',
      'nvim-neotest/nvim-nio',
    },
    cmd = { 'Laravel' },
    ft = { 'php', 'blade' },
    keys = {
      { '<leader>ll', function() Laravel.pickers.laravel() end, desc = 'Laravel menu' },
      { '<leader>la', function() Laravel.pickers.artisan() end, desc = 'Artisan' },
      { '<leader>lr', function() Laravel.pickers.routes() end, desc = 'Routes' },
      { '<leader>lm', function() Laravel.pickers.make() end, desc = 'Make' },
      { '<leader>lo', function() Laravel.pickers.resources() end, desc = 'Resources' },
      { '<leader>lc', function() Laravel.pickers.commands() end, desc = 'Commands' },
    },
    opts = {
      features = {
        pickers = {
          provider = 'snacks',
        },
      },
    },
  },
  {
    'jwalton512/vim-blade',
    ft = { 'blade' },
  },
  {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = { 'markdown' },
    dependencies = {
      'nvim-treesitter/nvim-treesitter',
      'nvim-tree/nvim-web-devicons',
    },
    opts = {
      completions = { blink = { enabled = true } },
    },
  },
}
