local M = {}

---@class LuaVec2
---@field x number
---@field y number
local LuaVec2 = {}
LuaVec2.__index = LuaVec2

---@param x number
---@param y number
---@return LuaVec2
function M.vec2(x, y)
    return setmetatable({ x = x, y = y }, LuaVec2)
end

---@return number
function LuaVec2:length()
    return math.sqrt(self.x * self.x + self.y * self.y)
end

---@return LuaVec2
function LuaVec2:normalize()
    local len = self:length()
    return M.vec2(self.x / len, self.y / len)
end

return M
