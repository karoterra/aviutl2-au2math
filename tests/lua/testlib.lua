local M = {}

local DEFAULT_EPSILON = 1e-12
M.DEFAULT_EPSILON = DEFAULT_EPSILON

local tests = {}

---テストの登録
---@param name string
---@param fn function
local function test(name, fn)
    tests[#tests + 1] = {
        name = name,
        fn = fn,
    }
end
M.test = test

---テストの実行
---@return integer passed
---@return integer failed
local function run()
    local passed = 0
    local failed = 0

    for _, t in ipairs(tests) do
        local ok, err = pcall(t.fn)

        if ok then
            passed = passed + 1
            print(("[PASS] %s"):format(t.name))
        else
            failed = failed + 1
            print("@error", ("[FAIL] %s: %s"):format(t.name, err))
        end
    end

    tests = {}

    print(("au2math tests: %d passed, %d failed"):format(passed, failed))

    return passed, failed
end
M.run = run

---`actual == expected` ならパス
---@param actual any
---@param expected any
local function assert_equal(actual, expected)
    if actual ~= expected then
        error(("expected %s, got %s"):format(tostring(expected), tostring(actual)), 2)
    end
end
M.assert_equal = assert_equal

---`abs(actual - expected) <= epsilon` ならパス
---@param actual number
---@param expected number
---@param epsilon number
local function assert_near(actual, expected, epsilon)
    if not (math.abs(actual - expected) <= epsilon) then
        error(("expected %.17g ± %.17g, got %.17g"):format(expected, epsilon, actual), 2)
    end
end
M.assert_near = assert_near

---vec2 の near アサート
---@param v au2math.Vec2
---@param x number
---@param y number
local function assert_vec2_near(v, x, y)
    assert_near(v.x, x, DEFAULT_EPSILON)
    assert_near(v.y, y, DEFAULT_EPSILON)
end
M.assert_vec2_near = assert_vec2_near

---vec2 の equal アサート
---@param v au2math.Vec2
---@param x number
---@param y number
local function assert_vec2_equal(v, x, y)
    assert_equal(v.x, x)
    assert_equal(v.y, y)
end
M.assert_vec2_equal = assert_vec2_equal

return M
