-- check-string-match-multicapture.luau
-- Checks string.match with multiple captures.

local first, second = string.match("2026-01-28", "(%d+)-(%d+)-(%d+)")
assert(first == "2026" and second == "01", "string.match multiple captures mismatch")

local all = {string.match("a:b:c", "(%w):(%w):(%w)")}
assert(#all == 3 and all[3] == "c", "string.match capture table mismatch")

print("hooray")