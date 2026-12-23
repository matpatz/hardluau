-- check-string-gmatch.luau
-- Checks string.gmatch iteration behavior.

local words = {}
for word in string.gmatch("one two three", "%a+") do
    table.insert(words, word)
end
assert(#words == 3 and words[1] == "one" and words[3] == "three", "string.gmatch iteration mismatch")

local ok, err = pcall(string.gmatch, "abc")
assert(not ok and type(err) == "string", "string.gmatch should require a pattern")

print("hooray")