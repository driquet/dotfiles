return {
  "smoka7/hop.nvim",
  version = "*",
  opts = {
    keys = "etovxqpdygfblzhckisuran",
  },
  keys = {
    {
      "f",
      function()
        require("hop").hint_char1({ direction = require("hop.hint").AFTER_CURSOR })
      end,
    },
    {
      "F",
      function()
        require("hop").hint_char1({ direction = require("hop.hint").BEFORE_CURSOR })
      end,
    },
  },
}
