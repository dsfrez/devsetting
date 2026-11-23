return {
  -- Git commands
  { "tpope/vim-fugitive" },
  -- Git signs (replaces vim-signify)
  {
    "lewis6991/gitsigns.nvim",
    event = "BufReadPre",
    opts = {
      signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
      },
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end
        -- Hunk navigation: ]c next, [c prev (matches signify and vim diff-mode)
        map("]c", function() gs.nav_hunk("next") end, "Next git hunk")
        map("[c", function() gs.nav_hunk("prev") end, "Previous git hunk")
      end,
    },
  },
}
