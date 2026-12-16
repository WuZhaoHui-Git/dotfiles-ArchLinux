return {
  -- 文档地址 https://cmp.saghen.dev/configuration/reference.html
  {
    "saghen/blink.cmp",
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      keymap = { preset = "super-tab", ["<C-y>"] = false },
      completion = {
        list = {
          selection = {
            auto_insert = false,
          },
        },
        trigger = {
          show_in_snippet = false,
        },
      },
      -- 模糊匹配器
      fuzzy = {
        implementation = "prefer_rust",
        sorts = {
          "exact", -- 精确文本匹配
          "score", -- 模糊文本匹配
          "sort_text", -- 通过 依赖源/Lsp 匹配
        },
      },
    },
    keys = {
      { "<C-y>", false },
    },
  },
  -- 自动闭包括号
  {
    "nvim-mini/mini.pairs",
    opts = {
      mappings = {
        ["《"] = { action = "open", pair = "《》", neigh_pattern = "[^\\]." },
        ["》"] = { action = "close", pair = "《》", neigh_pattern = "[^\\]." },
      },
    },
  },
  -- 注释内容
  {
    "folke/ts-comments.nvim",
    event = "VeryLazy",
    keys = {
      { "<A-/>", "<Cmd>normal gcc<CR><CR>", mode = "n", { desc = "Toggle comment line" } },
      { "<A-/>", "<Cmd>normal gc<CR>", mode = { "v", "x" }, { desc = "Toggle comment visual line" } },
    },
  },
  -- 多光标编辑
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    event = "VeryLazy",
    keys = {
      -- Visual 模式下在每一行进行插入
      {
        "I",
        function()
          require("multicursor-nvim").insertVisual()
        end,
        mode = { "x" },
        { desc = "Insert cursors at visual selection" },
      },
      -- Visual 模式下在每一行进行追加
      {
        "A",
        function()
          require("multicursor-nvim").appendVisual()
        end,
        mode = { "x" },
        { desc = "Append cursors at visual selection" },
      },
      -- 在主光标 下一行 添加 光标
      {
        "<A-j>",
        function()
          require("multicursor-nvim").lineAddCursor(1)
        end,
        mode = { "n", "x" },
        { desc = "Add cursor below the main cursor" },
      },
      -- 在主光标 上一行 添加 光标
      {
        "<A-k>",
        function()
          require("multicursor-nvim").lineAddCursor(-1)
        end,
        mode = { "n", "x" },
        { desc = "Add cursor above the main cursor" },
      },
      -- 在主光标 下一行 跳过添加 光标
      {
        "<A-S-j>",
        function()
          require("multicursor-nvim").lineSkipCursor(1)
        end,
        mode = { "n", "x" },
        { desc = "Skip cursor below the main cursor" },
      },
      -- 在主光标 上一行 跳过添加 光标
      {
        "<A-S-k>",
        function()
          require("multicursor-nvim").lineSkipCursor(-1)
        end,
        mode = { "n", "x" },
        { desc = "Skip cursor above the main cursor" },
      },
      -- 在主光标 下一个匹配文本 添加 光标
      {
        "<A-n>",
        function()
          require("multicursor-nvim").matchAddCursor(1)
        end,
        mode = { "n", "x" },
        { desc = "Add cursor by next matching word/selection" },
      },
      -- 在主光标 上一个匹配文本 添加 光标
      {
        "<A-p>",
        function()
          require("multicursor-nvim").matchAddCursor(-1)
        end,
        mode = { "n", "x" },
        { desc = "Add cursor by previous matching word/selection" },
      },
      -- 在主光标 下一个匹配文本 跳过添加 光标
      {
        "<A-S-n>",
        function()
          require("multicursor-nvim").matchSkipCursor(1)
        end,
        mode = { "n", "x" },
        { desc = "Skip cursor by next matching word/selection" },
      },
      -- 在主光标 上一个匹配文本 跳过添加 光标
      {
        "<A-S-p>",
        function()
          require("multicursor-nvim").matchSkipCursor(-1)
        end,
        mode = { "n", "x" },
        { desc = "Skip cursor by previous matching word/selection" },
      },
      -- 支持通过鼠标添加光标
      {
        "<A-leftmouse>",
        function()
          require("multicursor-nvim").handleMouse()
        end,
        mode = { "n" },
        { desc = "Add or remove cursor with alt + mouse left click" },
      },
      {
        "<A-leftdrag>",
        function()
          require("multicursor-nvim").handleMouseDrag()
        end,
        mode = { "n" },
      },
      {
        "<A-leftrelease>",
        function()
          require("multicursor-nvim").handleMouseRelease()
        end,
        mode = { "n" },
      },
      -- 在所有匹配文本 添加 光标
      {
        "<C-A-n>",
        function()
          require("multicursor-nvim").matchAllAddCursors()
        end,
        mode = { "n", "x" },
        { desc = "Add cursor by all matching word/selection" },
      },
    },
    config = function()
      local mc = require("multicursor-nvim")
      mc.setup()

      -- Mappings defined in a keymap layer only apply when there are multiple cursors. This lets you have overlapping mappings.
      mc.addKeymapLayer(function(layerSet)
        -- Select a different cursor as the main one.
        layerSet({ "n", "x" }, "<left>", mc.prevCursor)
        layerSet({ "n", "x" }, "<right>", mc.nextCursor)
        -- Delete the main cursor.
        layerSet({ "n", "x" }, "<leader>x", mc.deleteCursor)
        -- Enable and clear cursors using escape.
        layerSet("n", "<esc>", function()
          if not mc.cursorsEnabled() then
            mc.enableCursors()
          else
            mc.clearCursors()
          end
        end)
      end)

      vim.api.nvim_set_hl(0, "MultiCursorCursor", { reverse = true })
      vim.api.nvim_set_hl(0, "MultiCursorVisual", { link = "Visual" })
      vim.api.nvim_set_hl(0, "MultiCursorSign", { link = "SignColumn" })
      vim.api.nvim_set_hl(0, "MultiCursorMatchPreview", { link = "Search" })
      vim.api.nvim_set_hl(0, "MultiCursorDisabledCursor", { reverse = true })
      vim.api.nvim_set_hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
      vim.api.nvim_set_hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
    end,
  },
}
