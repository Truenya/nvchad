-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "gruvbox",
  hl_override = {
    -- активный параметр в окне signature-help
    LspSignatureActiveParameter = { fg = "#ffffff", bg = "#264f78", bold = true },

    -- по желанию: фон и рамка всего float-окна
    NormalFloat = { bg = "#1e1e1e", fg = "#d4d4d4" },
    FloatBorder = { fg = "#569cd6", bg = "#1e1e1e" },
  },
}

return M
