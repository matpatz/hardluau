-- string-split-join.luau
-- String splitting and joining with various separators and edge cases.
-- The split/join logic is easy to mis-recover.

local function split(s: string, sep: string)
	local result = {}
	for match in s:gmatch("([^" .. sep .. "]+)") do
		table.insert(result, match)
	end
	return result
end

local function join(t: { string }, sep: string): string
	return table.concat(t, sep)
end

local parts = split("a,b,c", ",")
assert(#parts == 3 and parts[1] == "a" and parts[3] == "c", "split failed")

local joined = join({ "x", "y", "z" }, "-")
assert(joined == "x-y-z", "join failed")

local emptySplit = split("", ",")
assert(#emptySplit == 0, "split empty should be empty")

local emptyJoin = join({}, ",")
assert(emptyJoin == "", "join empty should be empty")