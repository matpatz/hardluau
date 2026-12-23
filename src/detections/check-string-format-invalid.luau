-- check-string-format-invalid.luau
-- Checks string.format invalid specifier behavior.

local ok, err = pcall(string.format, "%d", "not a number")
assert(not ok and type(err) == "string", "string.format %%d on string should fail")

print("hooray")