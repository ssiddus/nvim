-- Custom plugins & overrides (LazyVim-safe)

return {

  ------------------------------------------------------------------
  -- LSP: extend LazyVim instead of re-configuring
  ------------------------------------------------------------------
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {},

        rust_analyzer = {
          cmd = { vim.fn.expand("~/.local/bin/rust-analyzer") },
          settings = {
            ["rust-analyzer"] = {
              cargo = { allFeatures = true },
              checkOnSave = { command = "clippy" },
            },
          },
        },
      },
    },
  },

  ------------------------------------------------------------------
  -- TREESITTER: override options ONLY
  ------------------------------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "lua",
        "vim",
        "vimdoc",
        "bash",
        "rust",
        "python",
        "javascript",
        "json",
        "html",
        "css",
      },
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },
      indent = { enable = true },
    },
  },

  ------------------------------------------------------------------
  -- NULL-LS (formatters)
  ------------------------------------------------------------------
  ------------------------------------------------------------------
  -- EMMET
  ------------------------------------------------------------------
  {
    "mattn/emmet-vim",
    init = function()
      vim.g.user_emmet_leader_key = "<C-Z>"
    end,
  },

}
