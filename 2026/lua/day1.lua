f = io.open("input.txt", "r")
ids = {}
ids_and_count = {}
function main()
    -- Read each line
    for id in f:lines() do
        table.insert(ids, id)
    end
    for _, id in pairs(ids) do
        local found, idx = checkIdExists(ids_and_count, id)
    end
end

function checkIdExists(table, idToFind) 
    for i, id in pairs(table) do
        if id == idToFind then
            return true, i
        end
    end
    return false, -1
end
main()
