f = io.open("input.txt", "r")
ids = {}
-- Read each line
for id in f:lines() do
    -- first time seen
    -- check if id already exists
    local found, idx = checkIdExists(id)
    if found and idx ~= -1 then
        ids[idx] = ids[idx].count + 1
    end
    if ids[id] == nil then
       ids[id] = {count=1}
    else
       ids[id].count = ids[id].count + 1
    end
end
-- table.sort(ids, function(a,b) return a.id > b.id end)
for k, v in pairs(ids)do
    -- print(string.format("{%s, %d}", k ,v.count))
end

-- Read nums into a list
for k, v in pairs(ids) do 
print(  k..v)
end
print(#ids)

-- returns boolean and index found
function checkIdExists(id)
    for i = 1, #ids do
        if ids[i] == id then
            return true, i
        end
    end
    return false, -1
end