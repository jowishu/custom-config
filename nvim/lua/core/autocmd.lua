-- clear jump list on start
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    vim.cmd("clearjumps")
  end
})

vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
  pattern = "*.cu.cc",
  callback = function()
    vim.bo.filetype = "cuda"
  end
})
vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
  pattern = "*.inc",
  callback = function()
    vim.bo.filetype = "cpp"
  end
})

vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
  pattern = "*.mir",
  callback = function()
    vim.bo.filetype = "yaml"
  end
})

vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
  pattern = "*.ll",
  callback = function()
    vim.bo.filetype = "llvm"
  end
})

vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
  pattern = "*.td",
  callback = function()
    vim.bo.filetype = "tablegen"
  end
})

vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
  pattern = "*.fbs",
  callback = function()
    vim.bo.filetype = "fbs"
  end
})

vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
  pattern = "lit.*cfg",
  callback = function()
    vim.bo.filetype = "python"
  end
})

vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
  pattern = "*.onnxtxt",
  callback = function()
    vim.bo.filetype = "pbtxt"
  end
})

-- -- highlight
-- vim.api.nvim_create_autocmd('FileType', {
--   pattern = { 'c', 'cpp', 'python', 'cuda', 'pbtxt' },
--   callback = function()
--     vim.treesitter.start()
--   end,
-- })

-- Restore last cursor position
local group = vim.api.nvim_create_augroup("RestoreCursor", {
  clear = true,
})

local skip = {
  gitcommit = true,
  gitrebase = true,
  hgcommit = true,
  svn = true,
  xxd = true,
}

local function eligible(buf)
  local bo = vim.bo[buf]
  return bo.buftype == "" and not skip[bo.filetype] and not vim.wo.diff
end

vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  callback = function(ev)
    if not eligible(ev.buf) then return end

    local row = vim.api.nvim_buf_get_mark(ev.buf, '"')[1]
    local last = vim.api.nvim_buf_line_count(ev.buf)
    if row < 1 or row > last then return end

    local height = vim.api.nvim_win_get_height(0)

    if last <= height then
      vim.cmd([[normal! g`"]])
    elseif last - row < height / 2 then
      vim.cmd([[keepjumps normal! Gzb`"]])
    else
      vim.cmd([[normal! g`"zz]])
    end
  end,
})

-- Open folds containing the cursor
vim.api.nvim_create_autocmd("BufWinEnter", {
  group = group,
  callback = function(ev)
    if not eligible(ev.buf) then return end

    if vim.fn.foldclosed(".") ~= -1 then
      vim.cmd("normal! zvzz")
    end
  end,
})
