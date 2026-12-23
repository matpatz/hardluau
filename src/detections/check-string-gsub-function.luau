-- check-string-gsub-function.luau
-- Checks string.gsub with a function replacement.

local result = string.gsub("1 2 3", "%d", function(digit)
    return tostring(tonumber(digit) * 10)
end)
assert(result == "10 20 30", "string.gsub function replacement mismatch")

print("hooray")