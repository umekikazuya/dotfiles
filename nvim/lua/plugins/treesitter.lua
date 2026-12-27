vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("my.pack.build.treesitter", { clear = true }),
  callback = function(ev)
    if ev.data.spec.name ~= "nvim-treesitter" or ev.data.kind ~= "update" then
      return
    end
    if vim.fn.executable("tree-sitter") == 1 then
      pcall(function()
        require("nvim-treesitter").update()
      end)
    end
  end,
})

vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter.git",
}, { confirm = false })

local ts = require("nvim-treesitter")

local parsers = {
  "bash",
  "dockerfile",
  "go",
  "gomod",
  "gosum",
  "gowork",
  "javascript",
  "json",
  "json5",
  "php",
  "tsx",
  "typescript",
  "yaml",
}

vim.api.nvim_create_user_command("TSInstallManaged", function(opts)
  local task = ts.install(parsers)
  if opts.bang then
    task:wait(300000)
  end
end, { bang = true, desc = "Install managed Treesitter parsers" })

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("my.treesitter", { clear = true }),
  callback = function(ev)
    if not pcall(vim.treesitter.start, ev.buf) then
      return
    end
    local lang = vim.treesitter.language.get_lang(ev.match)
    if lang and vim.treesitter.query.get(lang, "indents") then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})