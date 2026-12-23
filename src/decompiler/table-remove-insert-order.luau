-- table-remove-insert-order.luau
-- table.remove and table.insert at various positions, including removing
-- from the middle and inserting at the end. The shift operations are easy
-- to mis-recover.

local t = { 1, 2, 3, 4, 5 }

local removed = table.remove(t)
assert(removed == 5 and #t == 4, "remove from end failed")

local removed2 = table.remove(t, 1)
assert(removed2 == 1 and #t == 3, "remove from start failed")
assert(t[1] == 2, "after remove, first should be 2")

table.insert(t, 99)
assert(t[#t] == 99, "insert at end failed")

table.insert(t, 2, 50)
assert(t[2] == 50, "insert at position 2 failed")
assert(t[3] == 3, "after insert, third should be 3")