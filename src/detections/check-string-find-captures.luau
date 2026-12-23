-- check-string-find-captures.luau
-- Checks string.find capture positions.

local start, stop = string.find("john doe", "(%w+) (%w+)")
assert(start == 1 and stop == 8, "string.find capture range mismatch")

local s2, e2, first, second = string.find("key=value", "(%w+)=(%w+)")
assert(first == "key" and second == "value", "string.find captures mismatch")

print("hooray")