local M = {}

local function exepath(name)
  local path = vim.fn.exepath(name)
  if path == nil or path == "" then
    return nil
  end
  return path
end

local function archivo_actual()
  local file = vim.fn.expand("%:p")
  if file == "" or vim.fn.filereadable(file) == 0 then
    vim.notify("Forja: abrí un archivo .fa primero", vim.log.levels.WARN)
    return nil
  end
  return file
end

local function ejecutar_terminal(subcomando)
  local file = archivo_actual()
  if not file then
    return
  end
  local bin = vim.g.forja_command or exepath("forja") or "forja"
  local cmd = string.format("%s %s %s", vim.fn.shellescape(bin), subcomando, vim.fn.shellescape(file))
  vim.cmd("botright 12split | terminal " .. cmd)
end

function M.ejecutar()
  ejecutar_terminal("ejecutar")
end

function M.compilar()
  ejecutar_terminal("compilar")
end

function M.aot()
  ejecutar_terminal("aot")
end

function M.transmitir()
  ejecutar_terminal("transmitir")
end

function M.debug()
  local ok, dap = pcall(require, "dap")
  if not ok then
    vim.notify("Forja: instalá nvim-dap para depurar", vim.log.levels.WARN)
    return
  end
  if not dap.adapters.forja then
    M.registrar_dap()
  end
  dap.continue()
end

function M.start_lsp(bufnr)
  if vim.g.forja_lsp_enabled == false then
    return
  end
  local bin = vim.g.forja_lsp_command or exepath("forja-lsp")
  if not bin then
    return
  end
  local root = vim.fs.root(bufnr, { ".git", "forja.yaml" }) or vim.fn.getcwd()
  vim.lsp.start({
    name = "forja-lsp",
    cmd = { bin },
    root_dir = root,
  }, { bufnr = bufnr })
end

function M.registrar_dap()
  local ok, dap = pcall(require, "dap")
  if not ok then
    return
  end
  local bin = exepath("forja-dap")
  if not bin then
    vim.notify("Forja: no encontré forja-dap en PATH", vim.log.levels.WARN)
    return
  end
  dap.adapters.forja = {
    type = "executable",
    command = bin,
  }
  dap.configurations.forja = {
    {
      type = "forja",
      request = "launch",
      name = "Forja: Debug archivo activo",
      program = "${file}",
    },
  }
end

local function crear_comandos()
  vim.api.nvim_create_user_command("ForjaEjecutar", M.ejecutar, { desc = "Forja: ejecutar archivo" })
  vim.api.nvim_create_user_command("ForjaCompilar", M.compilar, { desc = "Forja: compilar archivo" })
  vim.api.nvim_create_user_command("ForjaAot", M.aot, { desc = "Forja: AOT del archivo" })
  vim.api.nvim_create_user_command("ForjaTransmitir", M.transmitir, { desc = "Forja: hot reload del archivo" })
  vim.api.nvim_create_user_command("ForjaDebug", M.debug, { desc = "Forja: depurar archivo" })
end

local comandos_creados = false

function M.setup()
  if not comandos_creados then
    crear_comandos()
    comandos_creados = true
  end
  M.registrar_dap()

  local group = vim.api.nvim_create_augroup("forja_neovim", { clear = true })
  vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = "forja",
    callback = function(args)
      local bufnr = args.buf
      local function map(lhs, cmd, desc)
        vim.keymap.set("n", lhs, cmd, { buffer = bufnr, desc = desc })
      end
      map("<leader>fr", "<cmd>ForjaEjecutar<cr>", "Forja: ejecutar")
      map("<leader>fb", "<cmd>ForjaCompilar<cr>", "Forja: compilar")
      map("<leader>fa", "<cmd>ForjaAot<cr>", "Forja: aot")
      map("<leader>fh", "<cmd>ForjaTransmitir<cr>", "Forja: transmitir")
      map("<leader>fd", "<cmd>ForjaDebug<cr>", "Forja: depurar")
      M.start_lsp(bufnr)
    end,
  })
end

return M
