local M = {}
local colors = require("deltafruit.palette")

M.setup = function()
  return {
    -- Base y fondo (ajusta los nombres según tu palette.lua)
    Normal = { fg = colors.fg, bg = colors.bg },
    NormalFloat = { fg = colors.fg, bg = colors.bg },

    -- Standard
    Comment = { fg = colors.comment, italic = true },

    -- Treesitter
    ["@string"] = { fg = colors.string },
  }
end

return M
