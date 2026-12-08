f = io.open("input.txt", "r")
ids = {}
ids_and_count = {}
function main()
    -- Read each line
    for id in f:lines() do
        local found, idx = checkIdExists(ids, id)
        if found then
            ids[idx].count = ids[idx].count + 1
            table.insert(ids, idx, {id=id,count=count})
        else  
            table.insert(ids, {id=id,count=count})
        end
    end
    for i, v in ipairs(ids) do
        print(i, v.count)
    end
end

function checkIdExists(table, idToFind) 
    for i, id_and_count in pairs(table) do

        if id_and_count.id ~= nil then
            print(id_and_count.id .. id_and_count.count)
        end
        if idToFind == id_and_count.id then
            return true, i
        end
    end
    return false, -1
end
main()
