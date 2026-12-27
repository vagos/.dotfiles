local treesitter = require('nvim-treesitter')

local max_filesize = 100 * 1024
-- Filetypes that keep `:h syntax` highlighting running next to tree-sitter.
local additional_vim_regex_highlighting = { csv = true, tsv = true }

local function enable(buf, lang)
  if not vim.api.nvim_buf_is_valid(buf) or not pcall(vim.treesitter.start, buf, lang) then
    return
  end
  vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  if additional_vim_regex_highlighting[vim.bo[buf].filetype] then
    vim.bo[buf].syntax = "ON"
  end
end

-- Highlight + indent, installing missing parsers on demand.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
  callback = function(args)
    local buf = args.buf
    local lang = vim.treesitter.language.get_lang(args.match)
    if not lang then
      return
    end

    local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
    if ok and stats and stats.size > max_filesize then
      return
    end

    if vim.list_contains(treesitter.get_installed(), lang) then
      enable(buf, lang)
    elseif vim.list_contains(treesitter.get_available(), lang) then
      treesitter.install(lang):await(vim.schedule_wrap(function()
        enable(buf, lang)
      end))
    end
  end,
})

-- Incremental selection (built into Neovim, see `:h v_an`).
vim.keymap.set("n", "gnn", "van", { remap = true })
vim.keymap.set("x", "grn", "an", { remap = true })
vim.keymap.set("x", "grm", "in", { remap = true })

vim.keymap.set("n", "<leader>a", function()
  require("nvim-treesitter-textobjects.swap").swap_next("@parameter.inner")
end)
vim.keymap.set("n", "<leader>A", function()
  require("nvim-treesitter-textobjects.swap").swap_previous("@parameter.inner")
end)
