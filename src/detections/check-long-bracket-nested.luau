-- check-long-bracket-nested.luau
-- Checks nested long bracket levels.

assert([==[a [===[inner]===] b]==] == "a [===[inner]===] b", "nested long bracket mismatch")

print("hooray")