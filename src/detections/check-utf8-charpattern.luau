-- check-utf8-charpattern.luau
-- Checks the utf8.charpattern constant.

assert(utf8.charpattern == "[\0-\127\194-\244][\128-\191]*", "utf8.charpattern mismatch")

local matched = string.match("a\208\133", utf8.charpattern)
assert(matched ~= nil, "utf8.charpattern should match a valid sequence")

print("hooray")