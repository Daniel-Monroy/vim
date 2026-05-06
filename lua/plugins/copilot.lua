return {
  {
    'zbirenbaum/copilot.lua',
    cmd = 'Copilot',
    event = 'InsertEnter',
    keys = {
      { '<leader>ae', '<cmd>Copilot enable<cr>', desc = 'Copilot enable' },
      { '<leader>ad', '<cmd>Copilot disable<cr>', desc = 'Copilot disable' },
      { '<leader>as', '<cmd>Copilot status<cr>', desc = 'Copilot status' },
      { '<leader>aa', '<cmd>Copilot auth<cr>', desc = 'Copilot auth' },
      { '<leader>ap', '<cmd>Copilot panel<cr>', desc = 'Copilot panel' },
    },
    opts = {
      panel = {
        enabled = true,
        auto_refresh = true,
        layout = {
          position = 'bottom',
          ratio = 0.32,
        },
      },
      suggestion = {
        enabled = true,
        auto_trigger = true,
	        debounce = 75,
	        keymap = {
	          accept = '<C-y>',
	          accept_word = '<M-w>',
	          accept_line = '<M-j>',
	          next = '<M-]>',
          prev = '<M-[>',
          dismiss = '<C-]>',
        },
      },
      filetypes = {
        yaml = true,
        markdown = true,
        gitcommit = true,
        gitrebase = false,
        help = false,
        ['.'] = false,
      },
    },
  },
}
