vim.g.mapleader = " "

-- Plugin-local Escape mappings take precedence. For ordinary floats, close only
-- the focused window; :close preserves modified buffers and runs window cleanup.
vim.keymap.set("n", "<Esc>", function()
  if vim.api.nvim_win_get_config(0).relative ~= "" then
    return "<Cmd>close<CR>"
  end
  return "<Esc>"
end, { expr = true, desc = "Dismiss focused floating window" })

local dismiss_group = vim.api.nvim_create_augroup("DismissTemporaryWindows", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = dismiss_group,
  pattern = "lazy",
  callback = function(ev)
    -- Reuse Lazy's own q mapping so its backdrop and other state are cleaned up.
    vim.keymap.set("n", "<Esc>", "q", {
      buffer = ev.buf,
      remap = true,
      desc = "Close Lazy",
    })
  end,
})
vim.api.nvim_create_autocmd("FileType", {
  group = dismiss_group,
  pattern = { "undotree", "UndotreeDiff" },
  callback = function(ev)
    vim.keymap.set("n", "<Esc>", function()
      require("undotree").close()
    end, { buffer = ev.buf, desc = "Close undo tree and preview" })
  end,
})

-- buffers
vim.keymap.set("n", "<leader>bd", "<cmd>bd<CR>", { desc = "Delete buffer" })
local function delete_buffers(keep_current)
  local current = vim.api.nvim_get_current_buf()
  local replacement = keep_current and current or nil
  local skipped = {}
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buflisted and not (keep_current and buf == current) then
      if vim.bo[buf].modified or vim.bo[buf].buftype == "terminal" then
        local name = vim.api.nvim_buf_get_name(buf)
        table.insert(skipped, name ~= "" and name or "[No Name]")
      else
        -- Replace visible buffers before deleting them so splits remain open.
        for _, win in ipairs(vim.fn.win_findbuf(buf)) do
          if not replacement then
            replacement = vim.api.nvim_create_buf(true, false)
          end
          vim.api.nvim_win_set_buf(win, replacement)
        end
        local ok, err = pcall(vim.api.nvim_buf_delete, buf, {})
        if not ok then
          table.insert(skipped, tostring(err))
        end
      end
    end
  end
  if #skipped > 0 then
    vim.notify(
      "Kept modified/terminal buffers or buffers that could not be deleted:\n" .. table.concat(skipped, "\n"),
      vim.log.levels.WARN
    )
  end
end

vim.keymap.set("n", "<leader>ba", function()
  delete_buffers(false)
end, { desc = "Delete all unmodified non-terminal buffers" })
vim.keymap.set("n", "<leader>bu", function()
  delete_buffers(true)
end, { desc = "Delete other unmodified non-terminal buffers" })

-- splits
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -3<CR>", { desc = "Decrease split width" })
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +3<CR>", { desc = "Increase split width" })
vim.keymap.set("n", "<C-Up>", "<cmd>resize +3<CR>", { desc = "Increase split height" })
vim.keymap.set("n", "<C-Down>", "<cmd>resize -3<CR>", { desc = "Decrease split height" })

vim.keymap.set("n", "<leader>sh", "<C-w>H", { desc = "Move split to left" })
vim.keymap.set("n", "<leader>sk", "<C-w>K", { desc = "Move split to top" })
