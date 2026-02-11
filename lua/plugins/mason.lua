return {
  {
    "williamboman/mason.nvim",
    dependencies = {
      "WhoIsSethDaniel/mason-tool-installer.nvim",
    },
    config = function()
      require("mason").setup()
      
      require("mason-tool-installer").setup({
        ensure_installed = {
          -- LSPs
          "lua_ls",
          "ts_ls",
          "vue_ls",
          -- Formatters
          "stylua",
          "prettierd",
          "isort",
          "black",
        },
      })
    end,
  },
}
