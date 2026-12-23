-- string-gsub-replacement.luau
-- string.gsub with function replacements, multiple patterns, and count
-- limits. The replacement logic is easy to mis-recover.

local s = "hello world"
local replaced = s:gsub("o", "0")
assert(replaced == "hell0 w0rld", "gsub all failed")

local limited = s:gsub("o", "0", 1)
assert(limited == "hell0 world", "gsub with limit failed")

local counted = s:gsub("o", function(match)
	return "<" .. match .. ">"
end)
assert(counted == "hell<o> w<o>rld", "gsub with function failed, got " .. counted)

local noMatch = s:gsub("z", "X")
assert(noMatch == s, "gsub with no match should return original")