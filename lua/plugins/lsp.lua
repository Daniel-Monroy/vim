local function root_patterns(...)
  local patterns = { ... }
  return function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local root = vim.fs.root(fname, patterns)
    if root then
      on_dir(root)
    end
  end
end

local function root_patterns_or_cwd(...)
  local patterns = { ... }
  return function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    on_dir(vim.fs.root(fname, patterns) or vim.fn.getcwd())
  end
end

local function with_blink_capabilities(config)
  local ok, blink = pcall(require, 'blink.cmp')
  if ok then
    config.capabilities = blink.get_lsp_capabilities(config.capabilities)
  end
  return config
end

return {
  {
    'mason-org/mason.nvim',
    cmd = 'Mason',
    opts = {},
  },
  {
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    cmd = { 'MasonToolsInstall', 'MasonToolsUpdate', 'MasonToolsClean' },
    dependencies = { 'mason-org/mason.nvim' },
    opts = {
      ensure_installed = {
        'vtsls',
        'vue-language-server',
        'intelephense',
        'tailwindcss-language-server',
        'json-lsp',
        'html-lsp',
        'css-lsp',
        'lua-language-server',
        'marksman',
        'emmet-language-server',
        'prettierd',
        'prettier',
        'stylua',
        'eslint_d',
        'markdownlint-cli2',
        'blade-formatter',
      },
      auto_update = false,
      run_on_start = true,
    },
  },
  {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = {
      'mason-org/mason.nvim',
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      { 'j-hui/fidget.nvim', opts = {} },
      'saghen/blink.cmp',
    },
    config = function()
      vim.filetype.add {
        extension = {
          vue = 'vue',
        },
        pattern = {
          ['.*%.blade%.php'] = 'blade',
        },
      }

      local vue_plugin = vim.fn.stdpath 'data' .. '/mason/packages/vue-language-server/node_modules/@vue/language-server'
      local vue_typescript_plugin = {
        name = '@vue/typescript-plugin',
        location = vue_plugin,
        languages = { 'vue' },
        configNamespace = 'typescript',
      }

      local servers = {
        vtsls = {
          filetypes = {
            'javascript',
            'javascriptreact',
            'javascript.jsx',
            'typescript',
            'typescriptreact',
            'typescript.tsx',
            'vue',
          },
          root_dir = root_patterns_or_cwd('tsconfig.json', 'jsconfig.json', 'package.json', '.git'),
          settings = {
            complete_function_calls = true,
            vtsls = {
              enableMoveToFileCodeAction = true,
              autoUseWorkspaceTsdk = true,
              tsserver = {
                globalPlugins = {
                  vue_typescript_plugin,
                },
              },
              experimental = {
                completion = {
                  enableServerSideFuzzyMatch = true,
                },
              },
            },
            typescript = {
              preferences = {
                includePackageJsonAutoImports = 'auto',
                includeCompletionsForModuleExports = true,
                includeCompletionsForImportStatements = true,
                importModuleSpecifier = 'non-relative',
              },
              suggest = {
                autoImports = true,
                completeFunctionCalls = true,
              },
              updateImportsOnFileMove = { enabled = 'always' },
              inlayHints = {
                enumMemberValues = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                parameterNames = { enabled = 'literals' },
                parameterTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                variableTypes = { enabled = false },
              },
            },
            javascript = {
              preferences = {
                includePackageJsonAutoImports = 'auto',
                includeCompletionsForModuleExports = true,
                includeCompletionsForImportStatements = true,
                importModuleSpecifier = 'non-relative',
              },
              suggest = {
                autoImports = true,
                completeFunctionCalls = true,
              },
              updateImportsOnFileMove = { enabled = 'always' },
              inlayHints = {
                functionLikeReturnTypes = { enabled = true },
                parameterNames = { enabled = 'literals' },
                variableTypes = { enabled = false },
              },
            },
          },
        },
        vue_ls = {
          filetypes = { 'vue' },
          root_dir = root_patterns_or_cwd('vue.config.js', 'vite.config.ts', 'vite.config.js', 'nuxt.config.ts', 'package.json', '.git'),
          init_options = {
            vue = {
              hybridMode = true,
            },
          },
        },
        intelephense = {
          filetypes = { 'php', 'blade' },
          root_dir = root_patterns('composer.json', 'artisan', '.git'),
          settings = {
            intelephense = {
              completion = {
                insertUseDeclaration = true,
                fullyQualifyGlobalConstantsAndFunctions = false,
              },
              environment = {
                phpVersion = '8.3',
                includePaths = {
                  'vendor/laravel/framework/src',
                },
              },
              files = {
                maxSize = 5000000,
                associations = { '*.php', '*.blade.php' },
              },
              format = {
                enable = false,
              },
              stubs = {
                'apache',
                'bcmath',
                'bz2',
                'calendar',
                'Core',
                'curl',
                'date',
                'dom',
                'fileinfo',
                'filter',
                'gd',
                'hash',
                'iconv',
                'intl',
                'json',
                'libxml',
                'mbstring',
                'mysqli',
                'openssl',
                'pcntl',
                'pcre',
                'PDO',
                'pdo_mysql',
                'Phar',
                'readline',
                'redis',
                'Reflection',
                'session',
                'SimpleXML',
                'sockets',
                'sodium',
                'SPL',
                'standard',
                'superglobals',
                'tokenizer',
                'xml',
                'zip',
                'zlib',
              },
            },
          },
        },
        tailwindcss = {
          filetypes = {
            'html',
            'css',
            'scss',
            'javascript',
            'javascriptreact',
            'typescript',
            'typescriptreact',
            'vue',
            'php',
            'blade',
            'markdown',
          },
          root_dir = root_patterns('tailwind.config.js', 'tailwind.config.cjs', 'tailwind.config.ts', 'postcss.config.js', 'package.json', '.git'),
          settings = {
            tailwindCSS = {
              includeLanguages = {
                blade = 'html',
                php = 'html',
              },
              experimental = {
                classRegex = {
                  'class[:]\\s*[\'"]([^\'"]*)[\'"]',
                  '@class\\(([^)]*)\\)',
                },
              },
            },
          },
        },
        jsonls = {
          filetypes = { 'json', 'jsonc' },
          settings = {
            json = {
              validate = { enable = true },
            },
          },
        },
        html = {
          filetypes = { 'html', 'blade' },
        },
        cssls = {},
        emmet_language_server = {
          filetypes = { 'html', 'css', 'scss', 'javascriptreact', 'typescriptreact', 'vue', 'blade' },
        },
        marksman = {
          filetypes = { 'markdown', 'markdown.mdx' },
        },
        lua_ls = {
          on_init = function(client)
            client.server_capabilities.documentFormattingProvider = false

            if client.workspace_folders then
              local path = client.workspace_folders[1].name
              if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then
                return
              end
            end

            client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua or {}, {
              runtime = {
                version = 'LuaJIT',
                path = { 'lua/?.lua', 'lua/?/init.lua' },
              },
              workspace = {
                checkThirdParty = false,
                library = vim.api.nvim_get_runtime_file('', true),
              },
            })
          end,
          settings = {
            Lua = {
              format = { enable = false },
              diagnostics = { globals = { 'vim', 'Snacks', 'Laravel' } },
              telemetry = { enable = false },
            },
          },
        },
      }

      for name, config in pairs(servers) do
        vim.lsp.config(name, with_blink_capabilities(config))
      end

      vim.lsp.enable(vim.tbl_keys(servers))
    end,
  },
}
