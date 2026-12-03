return {
  "lewis6991/gitsigns.nvim",
  opts = {
    current_line_blame = true,
    current_line_blame_opts = {
      virt_text = true,
      virt_text_pos = "eol",
      delay = 300,
    },
    current_line_blame_formatter = " 󰊢 <author> • <author_time:%R> • <summary>",
  },

  config = function(_, opts)
    require("gitsigns").setup(opts)

    -- Readable on dark backgrounds
    vim.api.nvim_set_hl(0, "GitSignsCurrentLineBlame", {
      fg = "#9AA8C7",
      italic = true,
    })
  end,
}
