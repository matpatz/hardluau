-- check-string-reverse-empty.luau
-- Checks string.reverse on empty strings.

assert(string.reverse("") == "", "string.reverse empty mismatch")
assert(string.reverse("a") == "a", "string.reverse single mismatch")

print("hooray")