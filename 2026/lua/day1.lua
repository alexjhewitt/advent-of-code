ids = {} -- {id: count}
function count_ids()
  for id in io.lines("day1.txt") do
    if table_contains(ids, id) then
      ids[id] = ids[id] + 1
    else
      ids.id = id
    end
  end
end

-- true if found, false if not
function table_contains(tbl, val)
  for k, v in pairs(tbl) do
    print(k, v)
    if k == val then
      return true
    end
  end
  return false
end

count_ids()
table.sort(ids, function(a, b)
  print(a, b)
  return true
end)
-- for i, v in ipairs(ids) do
--   print(i, v)
-- end
