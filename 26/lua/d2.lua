-- luarocks install split
local split = require 'split'.split

function Main()
    local f = io.open("d2.txt", "r")
    local path = { "r","o","y","g","b","v" }
    local distance_traveled = 0
    local current_position = "r"

    if f == nil then
        return
    end

    local chars = {}
    -- Read each line
    for program in f:lines() do
        chars = split(program, "")
    end

    -- todo
    -- below calculation into a function
    -- then sort based on aoc sorting rules
    -- recalculate distance traveled
    for _, next_target in pairs(chars) do
        local current_pos_idx = getTargetIndex(path, current_position)
        local next_pos_idx = getTargetIndex(path, next_target)

        -- print("Current Position: " .. current_position .. " - Idx: " .. current_pos_idx)
        -- print("Next Position: " .. next_target .. " - Idx: " .. next_pos_idx)
        if current_pos_idx > next_pos_idx then
            -- need to wrap table 
            -- algorithm is length of table - (currposidx - targetposidx)
            distance_traveled = distance_traveled + (#path - (current_pos_idx - next_pos_idx ))
        elseif current_pos_idx < next_pos_idx then
            distance_traveled = distance_traveled + (next_pos_idx - current_pos_idx)
        else -- equal index
            -- travel a full loop equals the length
            distance_traveled = distance_traveled + #path
        end

        -- set current to the next position
        current_position = next_target
    end
    print("Distance traveled: " .. distance_traveled)
end

-- Return the index of a value in a table or -1 if not found
function getTargetIndex(tbl, next_target)
    -- index, target 
    for i, _ in pairs(tbl) do
        if tbl[i] == next_target then
            return i
        end
    end
    -- should *never* happen
    return -1
end
Main()
