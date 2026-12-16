-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- 模式介绍 https://neovim.fullstack.org.cn/doc/user/intro.html#_modes,-introduction
-- Normal Mode 普通模式
-- -- Opration-padding Mode 操作等待模式
-- Insert Mode 插入模式
-- -- Replace Mode 替换模式
-- -- Virtual Replace Mode 虚拟替换模式
-- -- Insert-Normal Mode 插入 -> 普通模式
-- -- Insert-Visual Mode 插入 -> 视图模式
-- -- Insert-Select Mode 插入 -> 选择模式
-- Visual Mode 可视模式
-- Select Mode 选择模式
-- Command-line Mode 命令行模式
-- Ex Mode 命令行模式式
-- Terminal Mode 终端模式
local map = vim.keymap.set

-- 可视模式复制选择文本后光标留在原位
map({ "x" }, "y", "ygv<Esc>", { desc = "Cursor stay in remains place" })
-- 移动整行内容
map({ "i" }, "<C-A-j>", "<Esc><CMD>move .+1<CR>==gi", { desc = "Move line down" })
map({ "i" }, "<C-A-k>", "<Esc><CMD>move .-2<CR>==gi", { desc = "Move line down" })
map({ "n" }, "<C-A-j>", "<CMD>execute 'move .+' . v:count1<CR>==", { desc = "Move line down" })
map({ "n" }, "<C-A-k>", "<CMD>execute 'move .-' . (v:count1 + 1)<CR>==", { desc = "Move line up" })
map({ "x" }, "<C-A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<CR>gv=gv", { desc = "Move line down" })
map({ "x" }, "<C-A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<CR>gv=gv", { desc = "Move line up" })

-- 移动光标
map({ "i" }, "<A-h>", "<Left>", { desc = "Move cursur to left" })
map({ "i" }, "<A-l>", "<Right>", { desc = "Move cursur to right" })
map({ "i" }, "<A-k>", "<Up>", { desc = "Move cursur to up" })
map({ "i" }, "<A-j>", "<Down>", { desc = "Move cursur to down" })

-- 左右上下移动光标窗口 Ctrl+h,l,k,j
map({ "x" }, "<C-h>", "<C-w>h", { desc = "Move cursur to left window" })
map({ "x" }, "<C-l>", "<C-w>l", { desc = "Move cursur to right window" })
map({ "x" }, "<C-j>", "<C-w>j", { desc = "Move cursur to down window" })
map({ "x" }, "<C-k>", "<C-w>k", { desc = "Move cursur to up window" })

-- 添加空白行
map({ "x" }, "<A-p>", "<CMD>normal o<Esc>", { desc = "Add empty line below cursur" })
map({ "x" }, "<A-S-p>", "<CMD>normal O<Esc>", { desc = "Add empty line above cursur" })
-- 关闭搜索高亮
map({ "x" }, "//", "<CMD>nohlsearch<CR>", { desc = "Clear hightlight" })
-- 切换换行状态
map({ "x" }, "<A-z>", "<CMD>set wrap!<CR>", { desc = "Toggle line wrap" })
-- 快速定位行首、行尾
map({ "n", "x", "o" }, "<S-h>", "^", { desc = "Start of line" })
map({ "n", "x", "o" }, "<S-l>", "$", { desc = "End of line" })
-- 退出编辑模式
map({ "i" }, "jk", "<Esc>", { desc = "End edit" })
-- 快速退出打开文件
map({ "n", "x" }, "Q", "<CMD>qa<CR>", { desc = "Quit current buffer" })
map({ "n", "x" }, "qq", "<CMD>q<CR>", { desc = "Quit all buffer" })
-- 保存文件
map({ "x" }, "<C-s>", "<Esc><CMD>w<CR>", { desc = "Save file" })
map({ "x" }, "<C-A-s>", "<Esc><CMD>wa<CR>", { desc = "Save all file" })
-- 复制、剪切、粘贴
map({ "n", "x" }, "<leader>p", '"+p', { desc = "Paste from clipboard" })
map({ "n", "x" }, "<leader>P", '"+P', { desc = "Paste from clipboard" })
map({ "n", "x" }, "<leader>d", '"+d', { desc = "Cut to clipboard" })
map({ "n", "x" }, "<leader>D", '"+D', { desc = "Cut to clipboard" })
map({ "n", "x" }, "<leader>y", '"+y', { desc = "Copy to clipboard" })
map({ "n", "x" }, "<leader>Y", '"+Y', { desc = "Copy to clipboard" })
-- 修改内容不污染寄存器
map({ "n", "x" }, "c", '"_c', { desc = "Change word and not copy to registry" })
map({ "n", "x" }, "C", '"_C', { desc = "Change word and not copy to registry" })
-- 删除内容不污染寄存器
map({ "n", "x" }, "x", '"_x', { desc = "Delete word and not copy to registry" })
map({ "n", "x" }, "X", '"_X', { desc = "Delete word and not copy to registry" })
