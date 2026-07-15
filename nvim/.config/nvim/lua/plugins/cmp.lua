return {
  -- Completion
  {
    "hrsh7th/nvim-cmp",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = {
      "hrsh7th/cmp-buffer", -- nvim-cmp source for buffer words
      "hrsh7th/cmp-path", -- nvim-cmp source for path words
      "hrsh7th/cmp-nvim-lsp", -- nvim-cmp source for neovim's built-in LSP
      "saadparwaiz1/cmp_luasnip", -- nvim-cmp source for luasnip
      "hrsh7th/cmp-cmdline", -- nvim-cmp source for vim's cmdline
      -- Snippet engine
      {
        "L3MON4D3/LuaSnip",
        dependencies = "rafamadriz/friendly-snippets", -- Set of preconfigured snippets for different languages.
        config = function()
          local luasnip = require("luasnip")

          -- forget the current snippet when leaving the insert mode. ref: https://github.com/L3MON4D3/LuaSnip/issues/656#issuecomment-1313310146
          local unlinkgrp = vim.api.nvim_create_augroup("UnlinkSnippetOnModeChange", { clear = true })

          vim.api.nvim_create_autocmd("ModeChanged", {
            group = unlinkgrp,
            pattern = { "s:n", "i:*" },
            desc = "Forget the current snippet when leaving the insert mode",
            callback = function(evt)
              if luasnip.session and luasnip.session.current_nodes[evt.buf] and not luasnip.session.jump_active then
                luasnip.unlink_current()
              end
            end,
          })
        end,
      },
    },
  },
}
