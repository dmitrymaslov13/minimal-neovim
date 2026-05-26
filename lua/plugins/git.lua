return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "│" },
        change = { text = "│" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
      },
    },
    config = function(_, opts)
      require("gitsigns").setup(opts)

      local gitsigns = require("gitsigns")

      vim.keymap.set("n", "]h", gitsigns.next_hunk, { desc = "Git: next hunk" })
      vim.keymap.set("n", "[h", gitsigns.prev_hunk, { desc = "Git: prev hunk" })
      vim.keymap.set("n", "<leader>gp", gitsigns.preview_hunk, { desc = "Git: preview hunk" })
      vim.keymap.set("n", "<leader>gr", gitsigns.reset_hunk, { desc = "Git: reset hunk" })
      vim.keymap.set("n", "<leader>gs", gitsigns.stage_hunk, { desc = "Git: stage hunk" })
    end,
  },
}
