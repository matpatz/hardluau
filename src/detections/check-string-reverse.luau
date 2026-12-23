-- check-string-reverse.luau
-- Checks string.reverse behavior.

assert(string.reverse("hello") == "olleh", "string.reverse mismatch")
assert(string.reverse("") == "", "string.reverse of empty string mismatch")
assert(string.reverse("a") == "a", "string.reverse of single character mismatch")

print("hooray")