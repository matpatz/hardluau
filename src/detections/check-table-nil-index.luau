-- check-table-nil-index.luau
-- Checks nil table index rejection.

local ok, err = pcall(function()
    local t = {}
    t[nil] = 1
end)
assert(not ok and type(err) == "string" and err:find("table index is nil", 1, true) ~= nil, "nil index error mismatch")

local t = {}
t["key"] = 1
assert(t.key == 1, "valid index assignment mismatch")

print("hooray")