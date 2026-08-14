do
    local mod = obj.module("au2math")
    local T = require("testlib")

    T.test("version", function()
        local v = mod.version()
        T.assert_equal(type(v), "string")
    end)
end
