local augroup = vim.api.nvim_create_augroup('user_config', { clear = true })

vim.api.nvim_create_autocmd('TextYankPost', {
  group = augroup,
  desc = 'Highlight yanked text',
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  group = augroup,
  pattern = { 'help', 'qf', 'query', 'notify', 'lazy', 'mason' },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set('n', 'q', '<cmd>close<cr>', { buffer = event.buf, silent = true, desc = 'Close window' })
  end,
})

vim.api.nvim_create_autocmd({ 'BufRead', 'BufNewFile' }, {
  group = augroup,
  pattern = '*.blade.php',
  callback = function()
    vim.bo.filetype = 'blade'
  end,
})

vim.api.nvim_create_autocmd('LspAttach', {
  group = augroup,
  desc = 'LSP keymaps and document highlights',
  callback = function(event)
    local map = function(keys, func, desc, mode)
      vim.keymap.set(mode or 'n', keys, func, { buffer = event.buf, desc = desc })
    end

    map('gd', vim.lsp.buf.definition, 'Go to definition')
    map('gD', vim.lsp.buf.declaration, 'Go to declaration')
    map('gI', vim.lsp.buf.implementation, 'Go to implementation')
    map('gy', vim.lsp.buf.type_definition, 'Go to type definition')
    map('K', vim.lsp.buf.hover, 'Hover')
    map('<C-k>', vim.lsp.buf.signature_help, 'Signature help', 'i')
    map('<leader>rn', vim.lsp.buf.rename, 'Rename symbol')
    map('<leader>ca', vim.lsp.buf.code_action, 'Code action', { 'n', 'x' })
    map('<leader>cc', vim.lsp.codelens.run, 'Run code lens')
    map('<leader>cC', vim.lsp.codelens.refresh, 'Refresh code lens')

    map('<leader>ci', function()
      vim.lsp.buf.code_action {
        apply = true,
        context = { only = { 'source.addMissingImports.ts', 'quickfix' } },
      }
    end, 'Add missing imports')

    map('<leader>co', function()
      vim.lsp.buf.code_action {
        apply = true,
        context = { only = { 'source.organizeImports', 'source.organizeImports.ts' } },
      }
    end, 'Organize imports')

    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/documentHighlight', event.buf) then
      local group = vim.api.nvim_create_augroup('user_lsp_highlight_' .. event.buf, { clear = true })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        group = group,
        buffer = event.buf,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        group = group,
        buffer = event.buf,
        callback = vim.lsp.buf.clear_references,
      })
    end

    if client and client:supports_method('textDocument/inlayHint', event.buf) then
      map('<leader>uh', function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }, { bufnr = event.buf })
      end, 'Toggle inlay hints')
    end
  end,
})

vim.api.nvim_create_autocmd('LspDetach', {
  group = augroup,
  callback = function(event)
    vim.lsp.buf.clear_references()
    pcall(vim.api.nvim_del_augroup_by_name, 'user_lsp_highlight_' .. event.buf)
  end,
})

vim.diagnostic.config {
  virtual_text = {
    spacing = 4,
    source = 'if_many',
    prefix = '●',
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = 'rounded',
    source = true,
    header = '',
    prefix = '',
  },
}
