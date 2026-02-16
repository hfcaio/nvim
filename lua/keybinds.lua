
-- Autoformat with Ctrl + t
vim.keymap.set("n", "<C-t>", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format code" })

vim.keymap.set("n", "K", function()
  local diagnostics = vim.diagnostic.get(0, { lnum = vim.fn.line(".") - 1 })
  if #diagnostics > 0 then
    vim.diagnostic.open_float()
  else
    vim.lsp.buf.hover()
  end
end, { desc = "Hover or show diagnostics" })



