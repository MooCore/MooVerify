local TARGET_PLACE = 11276071411

if game.PlaceId ~= TARGET_PLACE then
    return warn("[MooVerify] Access denied. Wrong game.")
end

local url = "https://raw.githubusercontent.com/MooCore/MooVerify/refs/heads/main/Main.lua"
local source = game:HttpGet(url)

local run = loadstring(source)
run()
