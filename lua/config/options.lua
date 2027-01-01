-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- neovide 字体设置
if vim.g.neovide then
  vim.opt.guifont = "Maple Mono NF CN:h12"
  -- vim.g.neovide_opacity = 0.8
  -- vim.g.neovide_window_blurred = true
end

-- 关闭 LazyVim 的保存时自动格式化
vim.g.autoformat = false

-- 界面使用英文
-- vim.cmd("language en_US")
