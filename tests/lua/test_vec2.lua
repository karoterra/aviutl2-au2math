do
    local mod = obj.module("au2math")
    local T = require("testlib")

    T.test("Vec2 constructor", function()
        local v = mod.vec2(1, 2)
        T.assert_vec2_equal(v, 1, 2)
    end)

    T.test("Vec2 zero", function()
        local v = mod.vec2_zero()
        T.assert_vec2_equal(v, 0, 0)
    end)

    T.test("Vec2 one", function()
        local v = mod.vec2_one()
        T.assert_vec2_equal(v, 1, 1)
    end)

    T.test("Vec2 splat", function()
        local v = mod.vec2_splat(3)
        T.assert_vec2_equal(v, 3, 3)
    end)

    T.test("Vec2 length", function()
        local v = mod.vec2(3, 4):length()
        T.assert_near(v, 5, T.DEFAULT_EPSILON)
    end)

    T.test("Vec2 normalize", function()
        local v = mod.vec2(3, 4):normalize()
        T.assert_vec2_near(v, 0.6, 0.8)
        T.assert_near(v:length(), 1, T.DEFAULT_EPSILON)
    end)

    T.test("Vec2 negation", function()
        local v = -mod.vec2(1, 2)
        T.assert_vec2_equal(v, -1, -2)
    end)

    T.test("Vec2 setter", function()
        local v = mod.vec2(1, 2)

        v.x = 10
        v.y = 20

        T.assert_vec2_equal(v, 10, 20)
    end)

    T.test("Vec2 swizzle", function()
        local v = mod.vec2(1, 2)

        T.assert_vec2_equal(v.xx, 1, 1)
        T.assert_vec2_equal(v.xy, 1, 2)
        T.assert_vec2_equal(v.yx, 2, 1)
        T.assert_vec2_equal(v.yy, 2, 2)
    end)

    T.test("Vec2 tostring", function()
        local v = mod.vec2(1, 2)
        T.assert_equal(tostring(v), "au2math.Vec2(1, 2)")
    end)
end
