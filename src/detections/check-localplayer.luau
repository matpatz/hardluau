-- check-localplayer.luau
-- The first player in Players:GetPlayers() should be the LocalPlayer.

local Players = game.Players
local Player1: string = Players:GetPlayers()[1].Name
local Player2: string = Players.LocalPlayer.Name

if Player1 ~= Player2 then
    error("dtc")
else
    print("hooray")
end
