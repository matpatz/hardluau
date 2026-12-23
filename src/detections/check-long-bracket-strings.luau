-- check-long-bracket-strings.luau
-- Checks long bracket string behavior.

assert([==[hello]==] == "hello", "level-1 long bracket mismatch")
assert([==[a]b]==] == "a]b", "embedded bracket mismatch")
assert([==[
multi
line
]==] == "multi\nline\n", "multiline long bracket mismatch")

print("hooray")