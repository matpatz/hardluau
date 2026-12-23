-- check-utf8-codes-empty-string.luau
-- Checks utf8.codes on empty strings.

local count = 0
for _ in utf8.codes("") do
    count += 1
end
assert(count == 0, "utf8.codes empty mismatch")

print("hooray")