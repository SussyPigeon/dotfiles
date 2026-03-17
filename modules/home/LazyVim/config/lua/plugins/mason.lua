return {
  {
    "mason-org/mason.nvim",
    enable = false,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    enable = false,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nil_ls = {},
        lua_ls = {
          setting = {
            Lua = {
              workspace = {
                checkThirdParty = false,
              },
            },
          },
        },
        tsserver = {},
        bashls = {},
        pyright = {},
        clangd = {},
        rust_analyzer = {},
      },
    },
  },
}
