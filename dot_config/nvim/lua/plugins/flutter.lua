return {
  {
    "nvim-flutter/flutter-tools.nvim",
    -- Load before BufEnter so Flutter's own first-buffer setup still runs.
    event = { "BufReadPre *.dart", "BufNewFile *.dart", "BufReadPre pubspec.yaml", "BufNewFile pubspec.yaml" },
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = true,
  },
}
