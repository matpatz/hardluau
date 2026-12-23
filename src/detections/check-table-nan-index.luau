-- check-table-nan-index.luau
-- Checks NaN table index rejection.

local ok, err = pcall(function()
    local t = {}
    t[math.nan] = 1
end)
assert(not ok and type(err) == "string" and err:find("table index is NaN", 1, true) ~= nil, "NaN index error mismatch")

local ok2 = pcall(function()
    local t = {}
    t[0 / 0] = 1
end)
assert(not ok2, "computed NaN index should also fail")

print("hooray")