local parsers = {
  "lua",
  "vim",
  "vimdoc",
  "javascript",
  "typescript",
  "html",
  "css",
  "json",
  "yaml",
  "dockerfile",
}

local highlight_ft = {
  "lua",
  "vim",
  "help",
  "javascript",
  "typescript",
  "html",
  "css",
  "json",
  "yaml",
  "dockerfile",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      -- Установка парсеров (асинхронно; при первом запуске подождите :Lazy sync).
      require("nvim-treesitter").install(parsers)

      -- Подсветка через встроенный Neovim treesitter (main-ветка nvim-treesitter).
      vim.api.nvim_create_autocmd("FileType", {
        pattern = highlight_ft,
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })

      -- Экспериментальные отступы от nvim-treesitter.
      vim.api.nvim_create_autocmd("FileType", {
        pattern = highlight_ft,
        callback = function()
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
