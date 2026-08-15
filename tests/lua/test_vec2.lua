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

    T.test("Vec2 from_angle", function()
        local v = mod.vec2_from_angle(math.pi / 2)
        T.assert_vec2_near(v, 0, 1)
    end)

    T.test("Vec2 abs", function()
        local v = mod.vec2(-1, -2):abs()
        T.assert_vec2_equal(v, 1, 2)

        v = mod.vec2(1, 2):abs()
        T.assert_vec2_equal(v, 1, 2)

        v = mod.vec2_zero():abs()
        T.assert_vec2_equal(v, 0, 0)
    end)

    T.test("Vec2 sign", function()
        local v = mod.vec2(5, -5):sign()
        T.assert_vec2_equal(v, 1, -1)

        v = mod.vec2(0, -0.0):sign()
        T.assert_vec2_equal(v, 0, 0)
    end)

    T.test("Vec2 length", function()
        local v = mod.vec2(3, 4):length()
        T.assert_near(v, 5, T.DEFAULT_EPSILON)
    end)

    T.test("Vec2 length_squared", function()
        local v = mod.vec2(3, 4):length_squared()
        T.assert_near(v, 25, T.DEFAULT_EPSILON)
    end)

    T.test("Vec2 normalize", function()
        local v = mod.vec2(3, 4):normalize()
        T.assert_vec2_near(v, 0.6, 0.8)
        T.assert_near(v:length(), 1, T.DEFAULT_EPSILON)
    end)

    T.test("Vec2 normalize_or_zero", function()
        local v = mod.vec2(3, 4):normalize_or_zero()
        T.assert_vec2_near(v, 0.6, 0.8)
        T.assert_near(v:length(), 1, T.DEFAULT_EPSILON)

        v = mod.vec2_zero():normalize_or_zero()
        T.assert_vec2_equal(v, 0, 0)

        v = mod.vec2(1 / 0, 0):normalize_or_zero()
        T.assert_vec2_equal(v, 0, 0)
    end)

    T.test("Vec2 round", function()
        local v = mod.vec2(1.1, 2.9):round()
        T.assert_vec2_near(v, 1, 3)
    end)

    T.test("Vec2 floor", function()
        local v = mod.vec2(1.1, 2.9):floor()
        T.assert_vec2_near(v, 1, 2)
    end)

    T.test("Vec2 ceil", function()
        local v = mod.vec2(1.1, 2.9):ceil()
        T.assert_vec2_near(v, 2, 3)
    end)

    T.test("Vec2 trunc", function()
        local v = mod.vec2(1.1, -1.1):trunc()
        T.assert_vec2_near(v, 1, -1)
    end)

    T.test("Vec2 saturate", function()
        local v = mod.vec2(0.0, 0.9):saturate()
        T.assert_vec2_near(v, 0.0, 0.9)

        v = mod.vec2(-1, 2):saturate()
        T.assert_vec2_near(v, 0.0, 1.0)
    end)

    T.test("Vec2 exp", function()
        local v = mod.vec2(0, 1):exp()
        T.assert_vec2_near(v, 1, math.exp(1))
    end)

    T.test("Vec2 exp2", function()
        local v = mod.vec2(0, 1):exp2()
        T.assert_vec2_near(v, 1, 2)
    end)

    T.test("Vec2 ln", function()
        local v = mod.vec2(1, math.exp(1)):ln()
        T.assert_vec2_near(v, 0, 1)
    end)

    T.test("Vec2 log10", function()
        local v = mod.vec2(1, 10):log10()
        T.assert_vec2_near(v, 0, 1)
    end)

    T.test("Vec2 log2", function()
        local v = mod.vec2(1, 2):log2()
        T.assert_vec2_near(v, 0, 1)
    end)

    T.test("Vec2 sqrt", function()
        local v = mod.vec2(1, 4):sqrt()
        T.assert_vec2_near(v, 1, 2)
    end)

    T.test("Vec2 radians", function()
        local v = mod.vec2(180, 360):radians()
        T.assert_vec2_near(v, math.pi, math.pi * 2)
    end)

    T.test("Vec2 degrees", function()
        local v = mod.vec2(math.pi, math.pi * 2):degrees()
        T.assert_vec2_near(v, 180, 360)
    end)

    T.test("Vec2 sin", function()
        local v = mod.vec2(0, math.pi / 2):sin()
        T.assert_vec2_near(v, 0, 1)
    end)

    T.test("Vec2 cos", function()
        local v = mod.vec2(0, math.pi / 2):cos()
        T.assert_vec2_near(v, 1, 0)
    end)

    T.test("Vec2 tan", function()
        local v = mod.vec2(0, math.pi / 4):tan()
        T.assert_vec2_near(v, 0, 1)
    end)

    T.test("Vec2 asin", function()
        local v = mod.vec2(0, 1):asin()
        T.assert_vec2_near(v, 0, math.pi / 2)
    end)

    T.test("Vec2 acos", function()
        local v = mod.vec2(1, 0):acos()
        T.assert_vec2_near(v, 0, math.pi / 2)
    end)

    T.test("Vec2 atan", function()
        local v = mod.vec2(0, 1):atan()
        T.assert_vec2_near(v, 0, math.pi / 4)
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

    T.test("Vec2 invalid setter", function()
        local v = mod.vec2(1, 2)
        T.assert_error_contains("Vec2 does not have 'z'", function()
            ---@diagnostic disable-next-line: inject-field
            v.z = 3
        end)
    end)

    T.test("Vec2 swizzle", function()
        local v = mod.vec2(1, 2)

        T.assert_vec2_equal(v.xx, 1, 1)
        T.assert_vec2_equal(v.xy, 1, 2)
        T.assert_vec2_equal(v.yx, 2, 1)
        T.assert_vec2_equal(v.yy, 2, 2)
    end)

    T.test("Vec2 unpack", function()
        local v = mod.vec2(1, 2)
        local x, y = v:unpack()

        T.assert_equal(x, 1)
        T.assert_equal(y, 2)
    end)

    T.test("Vec2 tostring", function()
        local v = mod.vec2(1, 2)
        T.assert_equal(tostring(v), "au2math.Vec2(1, 2)")
    end)
end
