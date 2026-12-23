-- table-freeze-immutability.luau
-- table.freeze makes tables read-only. The decompiler must preserve
-- the frozen state and the error-on-mutation behavior.

local frozen = table.freeze({ x = 1, y = 2 })
assert(table.isfrozen(frozen), "table should be frozen")

-- Reading works
assert(frozen.x == 1, "reading frozen table should work")

-- Mutation should error
local ok, err = pcall(function()
	frozen.x = 99
end)
assert(not ok, "mutation should error")

-- Adding new keys should error
local ok2, err2 = pcall(function()
	frozen.z = 3
end)
assert(not ok2, "adding keys should error")

-- Changing metatable should error
local ok3, err3 = pcall(function()
	setmetatable(frozen, {})
end)
assert(not ok3, "changing metatable should error")

-- Non-frozen table can be modified
local mutable = { a = 1 }
mutable.a = 2
assert(mutable.a == 2, "mutable table should be modifiable")