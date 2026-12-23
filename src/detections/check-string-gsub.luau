-- check-string-gsub.luau
-- Checks string.gsub replacement and count behavior.

local result, count = string.gsub("hello", "l", "L")
assert(result == "heLLo" and count == 2, "string.gsub replacement mismatch")

local ok, err = pcall(string.gsub, "hello", "l", "%")
assert(not ok and type(err) == "string", "string.gsub bare percent error mismatch")

local captured = string.gsub("key=value", "(%w+)=(%w+)", "%2:%1")
assert(captured == "value:key", "string.gsub capture reference mismatch")

print("hooray")