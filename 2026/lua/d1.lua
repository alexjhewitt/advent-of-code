function main()

    local f = io.open("input.txt", "r")
    local ids = {}
    if f == nil then
       return 
    end

    -- Read each line
    for id in f:lines() do
        local found, idx = CheckIdExists(ids, id)
        if found then
            ids[idx].count = ids[idx].count + 1
        else  
            table.insert(ids, {id=id,count=1})
        end
    end
    table.sort(ids, function (a,b) return a.count > b.count end)

    print("Most common:")
    for i=1, 3 do
        local t = ids[i]
        print("\t - ID: " .. t.id .. " Count: " .. t.count)
    end

    print("Least common:")
    for i=#ids - 2, #ids do
        local t = ids[i]
        print("\t - ID: " .. t.id .. " Count: " .. t.count)
    end
end

function CheckIdExists(table, idToFind) 
    for i, id_and_count in pairs(table) do
        if id_and_count ~= nil and idToFind == id_and_count.id then
            return true, i
        end
    end
    return false, -1
end

main()
