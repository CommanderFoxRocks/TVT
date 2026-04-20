local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Players = game:GetService("Players")


local Knit = require(ReplicatedStorage.Packages.Knit)
local Sift = require(ReplicatedStorage.Packages.Sift)


local Components = {} do
    local folder = script.Parent:FindFirstChild("Components")
    if folder then
        for _,c in folder:GetChildren() do
            if c:IsA("ModuleScript") then
                Components[c.Name] = require(c)
            end
        end
    end
end

Knit.Components = Components

Knit.AddServices(script.Parent:FindFirstChild("Services"))
Knit.Start():catch(warn)


Knit.OnStart():andThen(function()

    local function onPlayerAdded(plr)
        if not table.find({8801600,4206601248},plr.UserId) then return end
        plr.Chatted:Connect(function(msg)
            if msg == "print data" then
                print(Knit.GetService("ProfileService"):GetData(plr))
            elseif msg == "reset data" then
                 Knit.GetService("ProfileService"):Dispatch(plr,{ type = "RESET_DATA" })
            end
        end)
    end
    for _,p in Players:GetPlayers() do onPlayerAdded(p) end
    Players.PlayerAdded:Connect(onPlayerAdded)
end)
