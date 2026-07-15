return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    version = false, -- telescope did only one release, so use HEAD for now
    dependencies = { { "nvim-lua/plenary.nvim" } },
    keys = {
      { "<C-p>", ":lua require('telescope.builtin').find_files()<cr>", desc = "Find files" },
      { "<leader>tb", ":lua require('telescope.builtin').buffers()<cr>", desc = "Switch buffer" },
      { "<leader>ts", ":lua require('telescope.builtin').lsp_document_symbols()<cr>", desc = "Goto symbol" },
      {
        "<leader>tw",
        ":lua require('telescope.builtin').lsp_document_symbols()<cr>",
        desc = "Goto symbol (workspace)",
      },
      { "<leader>tp", ":lua require('telescope.builtin').live_grep()<cr>", desc = "Find in files (grep)" },
    },
  },
}
