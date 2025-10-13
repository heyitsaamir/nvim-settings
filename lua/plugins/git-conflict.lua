return {
  "sindrets/diffview.nvim",
  keys = {
    {
      "<leader>gm",
      function()
        local view = require("diffview.lib").get_current_view()
        if view then
          vim.cmd("DiffviewClose")
        else
          vim.cmd("DiffviewOpen")
        end
      end,
      desc = "Toggle Diffview",
    },
  },
  config = true,
}
