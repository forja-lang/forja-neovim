# forja-neovim

Extensión para Neovim con resaltado de sintaxis, colorscheme, LSP y DAP opcionales y atajos para ejecutar/compilar/aot/transmitir.

## Instalación

Con `lazy.nvim`:

```lua
{
  "forja-lang/forja-neovim",
  config = function()
    require("forja").setup()
  end,
}
```

Sin gestor: copiá las carpetas `ftdetect/`, `ftplugin/`, `syntax/`, `colors/`, `lua/` y `plugin/` a `~/.config/nvim/`.

## Comandos y atajos

| Comando | Atajo | Acción |
|---|---|---|
| `:ForjaEjecutar` | `<leader>fr` | `forja ejecutar <archivo.fa>` en terminal |
| `:ForjaCompilar` | `<leader>fb` | `forja compilar <archivo.fa>` |
| `:ForjaAot` | `<leader>fa` | `forja aot <archivo.fa>` |
| `:ForjaTransmitir` | `<leader>fh` | `forja transmitir <archivo.fa>` |
| `:ForjaDebug` | `<leader>fd` | continúa/inicia depuración con `nvim-dap` |

## LSP y debugger

- **LSP**: al abrir un `.fa`, si `forja-lsp` está en `PATH` se inicia automáticamente con `vim.lsp.start`.
- **DAP**: si `nvim-dap` está instalado, `:ForjaDebug` registra el adapter `forja-dap` y la configuración `Forja: Debug archivo activo`.

Configuración opcional:

```lua
vim.g.forja_command = "forja"              -- ejecutable de la CLI
vim.g.forja_lsp_command = "forja-lsp"      -- ejecutable LSP
vim.g.forja_lsp_enabled = true             -- false para desactivar LSP
```

## Paleta

El colorscheme `:colorscheme forja` usa la paleta de código de la app Forja:

| Token | Color |
|---|---|
| keyword | `#ff8c69` |
| type | `#82b1ff` |
| function | `#ffd666` |
| string | `#a3e68f` |
| number | `#ffb74d` |
| comment | `#8e807a` |
| operator/punctuation | `#b0a09a` |
| variable | `#f5ede8` |
| fondo | `#080607` |
