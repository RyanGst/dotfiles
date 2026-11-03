return {
  "sphamba/smear-cursor.nvim",
  event = "VeryLazy",
  cmd = "SmearCursorToggle",
  opts = {
    -- Keep the trail short and leave file switches and typing immediate.
    smear_between_buffers = false,
    smear_insert_mode = false,
    stiffness = 0.8,
    trailing_stiffness = 0.6,
    damping = 0.95,
    distance_stop_animating = 0.5,
    filetypes_disabled = { "snacks_dashboard", "snacks_picker_input", "snacks_picker_list", "fzf" },
  },
}
