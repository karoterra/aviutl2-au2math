--label:Benches

local B = require("benchlib")
local au2math = obj.module("au2math")
local cppmath = obj.module("benchmark_module")
local luamath = require("luamath")

local N = 1000000

print("--- START ---")

---@param n integer
---@return number
local function scalar_length(n)
    local sum = 0

    for i = 1, n do
        local x = 3 + i * 1e-6
        local y = 4 - i * 1e-6

        sum = sum + math.sqrt(x * x + y * y)
    end

    return sum
end
B.bench("scalar length", N, scalar_length)

---@param n integer
---@return number
local function scalar_normalize(n)
    local sum = 0

    for i = 1, n do
        local x = 3 + i * 1e-6
        local y = 4 - i * 1e-6

        local len = math.sqrt(x * x + y * y)
        local nx = x / len
        local ny = y / len

        sum = sum + nx + ny
    end

    return sum
end
B.bench("scalar normalize", N, scalar_normalize)

---@param n integer
---@return number
local function lua_vec2_length(n)
    local sum = 0

    for i = 1, n do
        local v = luamath.vec2(3 + i * 1e-6, 4 - i * 1e-6)

        sum = sum + v:length()
    end

    return sum
end
B.bench("Lua Vec2 length", N, lua_vec2_length)

---@param n integer
---@return number
local function lua_vec2_length_keep(n)
    local values = {}
    for i = 1, n do
        values[i] = luamath.vec2(3 + i * 1e-6, 4 - i * 1e-6)
    end

    local sum = 0
    for i = 1, n do
        sum = sum + values[i]:length()
    end

    return sum
end
B.bench("Lua Vec2 length (keep)", N, lua_vec2_length_keep)

---@param n integer
---@return number
local function lua_vec2_normalize(n)
    local sum = 0

    for i = 1, n do
        local v = luamath.vec2(3 + i * 1e-6, 4 - i * 1e-6)

        local unit = v:normalize()
        sum = sum + unit.x + unit.y
    end

    return sum
end
B.bench("Lua Vec2 normalize", N, lua_vec2_normalize)

---@param n integer
---@return number
local function lua_vec2_normalize_keep(n)
    local values = {}
    for i = 1, n do
        values[i] = luamath.vec2(3 + i * 1e-6, 4 - i * 1e-6)
    end

    local sum = 0
    for i = 1, n do
        local unit = values[i]:normalize()
        sum = sum + unit.x + unit.y
    end

    return sum
end
B.bench("Lua Vec2 normalize (keep)", N, lua_vec2_normalize_keep)

---@param n integer
---@return number
local function au2math_vec2_length(n)
    local sum = 0
    for i = 1, n do
        local v = au2math.vec2(3 + i * 1e-6, 4 - i * 1e-6)

        sum = sum + v:length()
    end

    return sum
end
B.bench("au2math Vec2 length", N, au2math_vec2_length)

---@param n integer
---@return number
local function au2math_vec2_length_reused(n)
    local sum = 0
    local v = au2math.vec2(3, 4)
    for i = 1, n do
        sum = sum + v:length()
    end

    return sum
end
B.bench("au2math Vec2 length (reused)", N, au2math_vec2_length_reused)

---@param n integer
---@return number
local function au2math_vec2_length_cached(n)
    local sum = 0
    local v = au2math.vec2(3, 4)
    ---@type fun(): number
    local length = v.length

    for i = 1, n do
        sum = sum + length()
    end

    return sum
end
B.bench("au2math Vec2 length (cached)", N, au2math_vec2_length_cached)

---@param n integer
---@return number
local function au2math_vec2_normalize(n)
    local sum = 0
    for i = 1, n do
        local v = au2math.vec2(3 + i * 1e-6, 4 - i * 1e-6)

        local unit = v:normalize()
        sum = sum + unit.x + unit.y
    end

    return sum
end
B.bench("au2math Vec2 normalize", N, au2math_vec2_normalize)

---@param n integer
---@return number
local function au2math_vec2_normalize_reused(n)
    local sum = 0
    local v = au2math.vec2(3, 4)
    for i = 1, n do
        local unit = v:normalize()
        sum = sum + unit.x + unit.y
    end

    return sum
end
B.bench("au2math Vec2 normalize (reused)", N, au2math_vec2_normalize_reused)

---@param n integer
---@return number
local function au2math_vec2_normalize_cached(n)
    local sum = 0
    local v = au2math.vec2(3, 4)
    ---@type fun(): au2math.Vec2
    local normalize = v.normalize

    for i = 1, n do
        local unit = normalize()
        sum = sum + unit.x + unit.y
    end

    return sum
end
B.bench("au2math Vec2 normalize (cached)", N, au2math_vec2_normalize_cached)

---@param n integer
---@return number
local function au2math_vec2_construct(n)
    local sum = 0
    for i = 1, n do
        local v = au2math.vec2(i, i + 1)
        sum = sum + v.x
    end

    return sum
end
B.bench("au2math Vec2 construct", N, au2math_vec2_construct)

---@param n integer
---@return au2math.Vec2
local function au2math_vec2_construct_only(n)
    local result
    for i = 1, n do
        local v = au2math.vec2(i, i + 1)
        result = v
    end

    return result
end
B.bench("au2math Vec2 construct (only)", N, au2math_vec2_construct_only)

---@param n integer
---@return function
local function au2math_vec2_method_read(n)
    local result
    local v = au2math.vec2(3, 4)

    for _ = 1, n do
        result = v.length
    end

    return result
end
B.bench("au2math Vec2 method read", N, au2math_vec2_method_read)

---@param n integer
---@return number
local function au2math_vec2_field_read(n)
    local sum = 0
    local v = au2math.vec2(3, 4)

    for i = 1, n do
        sum = sum + v.x
    end

    return sum
end
B.bench("au2math Vec2 field read", N, au2math_vec2_field_read)

---@param n integer
---@return number
local function au2math_vec2_field_write(n)
    local v = au2math.vec2(3, 4)

    for i = 1, n do
        v.x = i
    end

    return v.x
end
B.bench("au2math Vec2 field write", N, au2math_vec2_field_write)

--[[
benchmark_module (C++)
]]

---@param n integer
---@return number
local function cpp_vec2_length(n)
    local sum = 0
    for i = 1, n do
        local v = cppmath.vec2(3 + i * 1e-6, 4 - i * 1e-6)

        sum = sum + v:length()
    end

    return sum
end
B.bench("C++ Vec2 length", N, cpp_vec2_length)

---@param n integer
---@return number
local function cpp_vec2_length_reused(n)
    local sum = 0
    local v = cppmath.vec2(3, 4)
    for i = 1, n do
        sum = sum + v:length()
    end

    return sum
end
B.bench("C++ Vec2 length (reused)", N, cpp_vec2_length_reused)

---@param n integer
---@return number
local function cpp_vec2_length_cached(n)
    local sum = 0
    local v = cppmath.vec2(3, 4)
    ---@type fun(): number
    local length = v.length

    for i = 1, n do
        sum = sum + length()
    end

    return sum
end
B.bench("C++ Vec2 length (cached)", N, cpp_vec2_length_cached)

---@param n integer
---@return number
local function cpp_vec2_normalize(n)
    local sum = 0
    for i = 1, n do
        local v = cppmath.vec2(3 + i * 1e-6, 4 - i * 1e-6)

        local unit = v:normalize()
        sum = sum + unit.x + unit.y
    end

    return sum
end
B.bench("C++ Vec2 normalize", N, cpp_vec2_normalize)

---@param n integer
---@return number
local function cpp_vec2_normalize_reused(n)
    local sum = 0
    local v = cppmath.vec2(3, 4)
    for i = 1, n do
        local unit = v:normalize()
        sum = sum + unit.x + unit.y
    end

    return sum
end
B.bench("C++ Vec2 normalize (reused)", N, cpp_vec2_normalize_reused)

---@param n integer
---@return number
local function cpp_vec2_normalize_cached(n)
    local sum = 0
    local v = cppmath.vec2(3, 4)
    local normalize = v.normalize

    for i = 1, n do
        local unit = normalize()
        sum = sum + unit.x + unit.y
    end

    return sum
end
B.bench("C++ Vec2 normalize (cached)", N, cpp_vec2_normalize_cached)

---@param n integer
---@return number
local function cpp_vec2_construct(n)
    local sum = 0
    for i = 1, n do
        local v = cppmath.vec2(i, i + 1)
        sum = sum + v.x
    end

    return sum
end
B.bench("C++ Vec2 construct", N, cpp_vec2_construct)

---@param n integer
---@return any
local function cpp_vec2_construct_only(n)
    local result
    for i = 1, n do
        local v = cppmath.vec2(i, i + 1)
        result = v
    end

    return result
end
B.bench("C++ Vec2 construct (only)", N, cpp_vec2_construct_only)

---@param n integer
---@return any
local function cpp_vec2_construct_noalloc(n)
    local result
    for i = 1, n do
        local v = cppmath.vec2_noalloc(i, i + 1)
        result = v
    end

    return result
end
B.bench("C++ Vec2 construct (no alloc)", N, cpp_vec2_construct_noalloc)

---@param n integer
---@return function
local function cpp_vec2_method_read(n)
    local result
    local v = cppmath.vec2(3, 4)

    for _ = 1, n do
        result = v.length
    end

    return result
end
B.bench("C++ Vec2 method read", N, cpp_vec2_method_read)

---@param n integer
---@return number
local function cpp_vec2_field_read(n)
    local sum = 0
    local v = cppmath.vec2(3, 4)

    for i = 1, n do
        sum = sum + v.x
    end

    return sum
end
B.bench("C++ Vec2 field read", N, cpp_vec2_field_read)

---@param n integer
---@return number
local function cpp_vec2_field_write(n)
    local v = cppmath.vec2(3, 4)

    for i = 1, n do
        v.x = i
    end

    return v.x
end
B.bench("C++ Vec2 field write", N, cpp_vec2_field_write)

---@param n integer
---@return any
local function cpp_module_nop(n)
    local result

    for i = 1, n do
        result = cppmath.nop()
    end

    return result
end
B.bench("C++ module nop", N, cpp_module_nop)

---@param n integer
---@return any
local function cpp_module_return_double(n)
    local sum = 0

    for i = 1, n do
        sum = sum + cppmath.return_double(3 + i * 1e-6, 4 - i * 1e-6)
    end

    return sum
end
B.bench("C++ module return double", N, cpp_module_return_double)

print("--- END ---")
