return {
  {
    "mason-org/mason.nvim",
    enabled = false,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    enabled = false,
  },
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      opts.servers.nil_ls = {}
      opts.servers.lua_ls = {}
      opts.servers.tsserver = {}
      opts.servers.bashls = {}
      opts.servers.pyright = {}
      opts.servers.clangd = {}
      opts.servers.rust_analyzer = {}
      return opts
    end,
  },
}
