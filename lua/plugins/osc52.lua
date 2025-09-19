return {
  "ojroques/nvim-osc52",
  config = function()
    local osc52 = require("osc52")

    osc52.setup({
      max_length = 0,  -- 0 = 不限制
      silent = true,   -- 不弹提示
      trim = false,    -- 不自动去掉末尾换行
    })

    -- 每次 yank 时自动复制到 Mac 剪贴板
    vim.api.nvim_create_autocmd("TextYankPost", {
      callback = function()
        if vim.v.event.operator == "y" and vim.v.event.regname == "" then
          osc52.copy_register('"')
        end
      end,
    })
  end,
}

