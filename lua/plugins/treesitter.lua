return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    event = { 'BufReadPost', 'BufNewFile' },
    dependencies = {
      'windwp/nvim-ts-autotag',
    },
    config = function()
      local treesitter = require 'nvim-treesitter'
      local parsers = {
        'bash',
        'blade',
        'css',
        'diff',
        'html',
        'javascript',
        'jsdoc',
        'json',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'php',
        'phpdoc',
        'query',
        'regex',
        'scss',
        'tsx',
        'typescript',
        'vim',
        'vimdoc',
        'vue',
        'yaml',
      }

      local function start_treesitter(bufnr, language)
        if language == 'blade' then
          vim.bo[bufnr].syntax = 'blade'
        end

        if not pcall(vim.treesitter.language.add, language) then
          return
        end

        vim.treesitter.start(bufnr, language)

        if language ~= 'blade' and vim.treesitter.query.get(language, 'indents') then
          vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end

      local available = treesitter.get_available()
      local wanted = {}
      for _, language in ipairs(parsers) do
        wanted[language] = true
      end

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('user_treesitter', { clear = true }),
        callback = function(args)
          local language = vim.treesitter.language.get_lang(args.match)
          if not language then
            return
          end

          if vim.list_contains(treesitter.get_installed 'parsers', language) then
            start_treesitter(args.buf, language)
          elseif wanted[language] and vim.list_contains(available, language) then
            treesitter.install(language):await(function()
              start_treesitter(args.buf, language)
            end)
          elseif wanted[language] then
            start_treesitter(args.buf, language)
          end
        end,
      })

      require('nvim-ts-autotag').setup()
    end,
  },
  {
    'nvim-treesitter/nvim-treesitter-context',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = {
      max_lines = 3,
      mode = 'cursor',
      separator = nil,
    },
  },
}
