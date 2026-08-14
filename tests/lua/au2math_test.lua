--label:Test

local T = require("testlib")

---$include "test_version.lua"
---$include "test_vec2.lua"

local passed, failed = T.run()

local text = ""
if failed > 0 then
    text = ("au2math_test\npassed: %d\n<#ff0000>failed: %d<#>"):format(passed, failed)
else
    text = ("au2math_test\npassed: %d\nfailed: %d"):format(passed, failed)
end

obj.setfont("Consolas", 200)
obj.load("text", text, 0, 0, 0)
