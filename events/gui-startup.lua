local wezterm = require('wezterm')
local mux = wezterm.mux

local M = {}

M.setup = function()
   wezterm.on('gui-startup', function(cmd)
      local _, _, window = mux.spawn_window(cmd or {})
      local screen = wezterm.gui.screens().active
      local width = math.floor(screen.width / 2)
      local height = math.floor(screen.height / 2)

      -- 宽、高各占活动屏幕的二分之一，窗口面积约为屏幕的四分之一。
      window:gui_window():set_inner_size(width, height)
   end)
end

return M
