-- check-escape-sequences.luau
-- Checks string escape sequence behavior.

assert("\n" == string.char(10), "newline escape mismatch")
assert("\t" == string.char(9), "tab escape mismatch")
assert("\65" == "A", "decimal escape mismatch")
assert("\x41" == "A", "hex escape mismatch")
assert("\z   x" == "x", "skip escape mismatch")

print("hooray")