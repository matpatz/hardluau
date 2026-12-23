-- check-string-packsize.luau
-- Checks string.packsize format validation errors.

local ok, size = pcall(string.packsize, "i4")
assert(ok and size == 4, "string.packsize fixed size mismatch")

local ok2, err = pcall(string.packsize, "i17")
assert(not ok2 and type(err) == "string" and err:find("out of limits", 1, true) ~= nil, "integral size limit error mismatch")

local ok3, err3 = pcall(string.packsize, "k")
assert(not ok3 and type(err3) == "string" and err3:find("invalid format option", 1, true) ~= nil, "invalid format option error mismatch")

local ok4, err4 = pcall(string.packsize, "c")
assert(not ok4 and type(err4) == "string" and err4:find("missing size", 1, true) ~= nil, "missing size error mismatch")

print("hooray")