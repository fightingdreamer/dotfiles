-- CodeCompanion lets you code with LLMs and agents in Neovim.

return {
  "olimorris/codecompanion.nvim",

  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "MeanderingProgrammer/render-markdown.nvim",
  },

  opts = {
    interactions = {
      background = {
        adapter = "deepseek",
        chat = {
          opts = {
            enabled = true,
          },
        },
      },
      chat = {
        adapter = {
          name = "deepseek",
          model = "deepseek-flash",
        },
      },
      inline = {
        adapter = {
          name = "deepseek",
          model = "deepseek-flash",
        },
      },
    },
  },

  keys = {
    { "<leader>i", mode = "x", "<Cmd>CodeCompanion<CR>",         desc = "Inline chat on selection" },
    { "<leader>a", mode = "x", "<Cmd>CodeCompanionChat Add<CR>", desc = "Add selection to chat" },
  },

  event = "VeryLazy",
}
