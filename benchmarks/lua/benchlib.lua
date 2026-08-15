local M = {}

---ベンチマークを実行
---@param name string
---@param n integer
---@param fn fun(n: integer): any
local function bench(name, n, fn)
    ---ウォームアップ
    fn(math.min(n, 10000))

    local times = {}
    local result

    for i = 1, 7 do
        local start = obj.getinfo("clock")
        result = fn(n)
        local elapsed = obj.getinfo("clock") - start

        times[i] = elapsed
    end

    table.sort(times)
    local elapsed = times[4]

    print(("%s: %.1f ns/op (result=%s)"):format(name, elapsed * 1e9 / n, tostring(result)))
end
M.bench = bench

return M
