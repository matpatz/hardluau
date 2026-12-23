-- string-pattern-captures.luau
-- Lua patterns with multiple captures, balanced captures, and anchors.
-- The capture positions are easy to mis-recover in decompiled output.

local s = "key=value;other=thing"
local k, v = s:match("^(%w+)=(%w+)")
assert(k == "key" and v == "value", "first capture failed")

local s2 = "2024-01-15"
local y, m, d = s2:match("^(%d+)-(%d+)-(%d+)$")
assert(y == "2024" and m == "01" and d == "15", "date capture failed")

local s3 = "hello world foo"
local replaced = s3:gsub("%w+", function(word)
	return word:upper()
end)
assert(replaced == "HELLO WORLD FOO", "gsub with function failed")

local count = 0
for _ in s3:gmatch("%w+") do
	count += 1
end
assert(count == 3, "gmatch should find 3 words")