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

    for _, next_target in pairs(chars) do
        print(next_target)
        local found = false
        while not found and (current_position ~= next_target) do
            current_position
            print(path[next_target])
            print(#path)
        end
        -- while loop that starts at letter, then counts until it finds next letter
    end
end
-- start at current position
-- loop through path 
-- while not found: add one to position and distance traveled, if found, break else loop to next
-- if at end of list, set index to 1

Main()
