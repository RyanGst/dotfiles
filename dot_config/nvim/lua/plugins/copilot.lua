return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "InsertEnter",
  dependencies = { "copilotlsp-nvim/copilot-lsp" },
  opts = {
    nes = {
      enabled = true,
      keymap = {
        accept = false,
        dismiss = "<Esc>",
      },
    },
    suggestion = {
      enabled = true,
      auto_trigger = true,
      keymap = {
        accept = "<Tab>",
        next = "<C-n>",
        prev = "<C-p>",
        dismiss = "<C-e>",
      },
    },
    panel = { enabled = false },
  },
}
