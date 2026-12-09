-- luarocks install split
local split = require 'split'.split

function Main()
    local f = io.open("d2.txt", "r")

    if f == nil then
       return
    end

    local chars = {}
    -- Read each line
    for path in f:lines() do
        chars = split(path, "")
    end
    for _, c in pairs(chars) do
        print(c)
    end


end

Main()
-- [[
-- Current position = r
-- Next position = path
-- Calculate distance to next position always (roygbv) 
--]]