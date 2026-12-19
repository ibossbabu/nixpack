return {
  {
    "snack.picker",
    keys = {
      { "<leader>ls", function() Snacks.zen() end,             desc = "ZEN" },
      { "<leader>ty", function() Snacks.picker.git_diff() end, desc = "Diff" },
    },
  },
}
