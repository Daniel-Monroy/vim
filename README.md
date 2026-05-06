# Neovim VS Code-like Setup

Configuracion moderna para Neovim 0.11+ enfocada en desarrollo diario con Laravel, PHP, Vue 3, TypeScript, JavaScript, JSON, Blade y Markdown.

## Estructura

- `init.lua`: punto de entrada.
- `lua/config/options.lua`: opciones base de Neovim.
- `lua/config/keymaps.lua`: atajos globales.
- `lua/config/autocmds.lua`: autocmds, diagnosticos y keymaps LSP por buffer.
- `lua/config/lazy.lua`: bootstrap y setup de `lazy.nvim`.
- `lua/plugins/*.lua`: plugins separados por responsabilidad.
- `CHEATSHEET.md`: mapa rapido de atajos. Abrelo con `<leader>?`.

## Primer arranque

Abre Neovim y ejecuta:

```sh
nvim
```

Luego revisa:

```vim
:Lazy
:Mason
:checkhealth vim.lsp
:ConformInfo
```

## Dependencias externas recomendadas

```sh
brew install neovim ripgrep fd lazygit
brew install node php composer
```

Mason instala los language servers y formatters principales al abrir archivos relevantes.
