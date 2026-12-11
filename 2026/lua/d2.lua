-- luarocks install split
local split = require 'split'.split

function Main()
    local f = io.open("d2.txt", "r")
    local path = {r="r", o="o", y="y", g="g", b="b", v="v"}
    local current_postion = "r"
    local distance_traveled = 0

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
        while not found do
            -- modulo the 

        end
        -- while loop that starts at letter, then counts until it finds next letter
    end


end

Main()