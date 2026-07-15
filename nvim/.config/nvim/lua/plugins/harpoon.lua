return {
  "ThePrimeagen/harpoon",
  keys = {
    -- Disabling default mappings
    { "<leader>1", false },
    { "<leader>2", false },
    { "<leader>3", false },
    { "<leader>4", false },
    { "<leader>5", false },
    -- Mappings for bepo
    {
      '<leader>"',
      function()
        require("harpoon"):list():select(1)
      end,
      desc = "Harpoon to file 1",
    },
    {
      "<leader>«",
      function()
        require("harpoon"):list():select(2)
      end,
      desc = "Harpoon to file 2",
    },
    {
      "<leader>»",
      function()
        require("harpoon"):list():select(3)
      end,
      desc = "Harpoon to file 3",
    },
    {
      "<leader>(",
      function()
        require("harpoon"):list():select(4)
      end,
      desc = "Harpoon to file 4",
    },
    {
      "<leader>)",
      function()
        require("harpoon"):list():select(5)
      end,
      desc = "Harpoon to file 5",
    },
    -- Toggle previous/next buffers in Harpoon
    {
      "[a",
      function()
        require("harpoon"):list():prev()
      end,
      desc = "Harpoon to previous buffer",
    },
    {
      "[A",
      function()
        require("harpoon"):list():prev()
      end,
      desc = "Harpoon to next buffer",
    },
  },
}
