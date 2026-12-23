-- check-concat-boolean.luau
-- Checks concatenation with booleans and nil.

local ok, err = pcall(function() return "v" .. true end)
assert(not ok and type(err) == "string", "concatenation with boolean should fail")

local ok2, err2 = pcall(function() return "v" .. nil end)
assert(not ok2 and type(err2) == "string", "concatenation with nil should fail")

print("hooray")