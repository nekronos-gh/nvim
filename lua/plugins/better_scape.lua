return {
  "max397574/better-escape.nvim",
  opts = {
    timeout = vim.o.timeoutlen,
    default_mappings = false,
    mappings = {
      -- Insert mode
      i = {
        j = {
          j = "<Esc>",
        },
      },

      -- Command-line mode
      c = {
        j = {
          j = "<C-c>",
        },
      },

      -- Terminal mode
      t = {
        j = {
          j = "<C-\\><C-n>",
        },
      },
    },
  },
}
