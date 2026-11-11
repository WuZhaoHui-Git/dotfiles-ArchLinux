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
    config = function()
      local mc = require("multicursor-nvim")
      mc.setup()

      local set = vim.keymap.set
      set("x", "I", function()
        require("multicursor-nvim").insertVisual()
      end, { desc = "Insert cursors at visual selection" })
      set("x", "A", function()
        require("multicursor-nvim").appendVisual()
      end, { desc = "Append cursors at visual selection" })
      -- 在主光标 上/下一行 添加 光标
      set({ "n", "x" }, "<A-k>", function()
        mc.lineAddCursor(-1)
      end, { desc = "Add cursor above the main cursor" })
      set({ "n", "x" }, "<A-j>", function()
        mc.lineAddCursor(1)
      end, { desc = "Add cursor below the main cursor" })
      -- 在主光标 上/下一行 跳过 光标
      set({ "n", "x" }, "<A-S-k>", function()
        mc.lineSkipCursor(-1)
      end, { desc = "Skip cursor above the main cursor" })
      set({ "n", "x" }, "<A-S-j>", function()
        mc.lineSkipCursor(1)
      end, { desc = "Skip cursor below the main cursor" })
      -- 在匹配项目 添加 光标
      set({ "n", "x" }, "<A-p>", function()
        mc.matchAddCursor(-1)
      end, { desc = "Add cursor above the main cursor" })
      set({ "n", "x" }, "<A-n>", function()
        mc.matchAddCursor(1)
      end, { desc = "Add cursor below the main cursor" })
      -- 在匹配项目 跳过 光标
      set({ "n", "x" }, "<A-S-p>", function()
        mc.matchSkipCursor(-1)
      end, { desc = "Skip cursor above the main cursor" })
      set({ "n", "x" }, "<A-S-n>", function()
        mc.matchSkipCursor(1)
      end, { desc = "Skip cursor below the main cursor" })
      -- 支持通过鼠标添加光标
      set("n", "A-leftmouse", mc.handleMouse, { desc = "And or remove cursors with ALT + left click" })
      set("n", "<c-leftdrag>", mc.handleMouseDrag, { desc = "And or remove cursors with ALT + left click" })
      set("n", "<c-leftrelease>", mc.handleMouseRelease, { desc = "And or remove cursors with ALT + left click" })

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
    end,
  },
  -- 系统剪贴板监控
  {
    "gbprod/yanky.nvim",
    opts = {
      system_clipboard = {
        clipboard_register = "0",
      },
    },
  },
  {
    "diegodox/fcitx5.nvim",
  },
}
