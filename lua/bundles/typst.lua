return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "typst" })
    end,
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      if not vim.g.nix_managed_tools then vim.list_extend(opts.ensure_installed, { "tinymist" }) end
    end,
  },
  {
    "AstroNvim/astrolsp",
    opts = {
      servers = { "tinymist" },
      config = {
        tinymist = {
          settings = {
            formatterMode = "typstyle",
          },
        },
      },
    },
  },
  {
    "chomosuke/typst-preview.nvim",
    version = "1.*",
    ft = "typst",
    opts = {
      dependencies_bin = vim.g.nix_managed_tools and {
        tinymist = "tinymist",
        websocat = "websocat",
      } or {},
    },
    keys = {
      { "<leader>Tp", "<cmd>TypstPreview<cr>", desc = "Typst preview" },
    },
  },
}
