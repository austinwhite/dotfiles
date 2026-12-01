return {
  "lewis6991/gitsigns.nvim",
  opts = {
    on_attach = function(buf)
      local gs = require("gitsigns")
      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
      end

      map("n", "[h", function()
        gs.nav_hunk("prev")
      end, "Previous Git hunk")
      map("n", "]h", function()
        gs.nav_hunk("next")
      end, "Next Git hunk")
      map("n", "<leader>ghp", gs.preview_hunk, "Preview Git hunk")
      map("n", "<leader>ghs", gs.stage_hunk, "Stage Git hunk")
      map("n", "<leader>ghr", gs.reset_hunk, "Reset Git hunk")
      map("n", "<leader>ghb", gs.blame_line, "Blame current line")
      for lhs, action in pairs({ ["<leader>ghs"] = gs.stage_hunk, ["<leader>ghr"] = gs.reset_hunk }) do
        map("x", lhs, function()
          local first, last = vim.fn.line("v"), vim.fn.line(".")
          action({ math.min(first, last), math.max(first, last) })
        end, lhs == "<leader>ghs" and "Stage selected Git lines" or "Reset selected Git lines")
      end
      map({ "o", "x" }, "ih", gs.select_hunk, "Git hunk text object")
    end,
  },
}
