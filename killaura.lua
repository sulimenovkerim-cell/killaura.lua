local player = game.Players.LocalPlayer
local range = 20 -- радиус киллауры
local killMethod = "Health" -- Health или BreakJoints

local function kill(target)
    if not target or not target.Character then return end
    local hum = target.Character:FindFirstChild("Humanoid")
    if hum and hum.Health > 0 then
        if killMethod == "Health" then
            hum.Health = 0
        else
            for _, part in pairs(target.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    part:BreakJoints()
                end
            end
        end
    end
end

while task.wait(0.1) do
    if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then continue end
    local myRoot = player.Character.HumanoidRootPart
    
    for _, plr in ipairs(game.Players:GetPlayers()) do
        if plr \~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local theirRoot = plr.Character.HumanoidRootPart
            local dist = (theirRoot.Position - myRoot.Position).Magnitude
            if dist <= range then
                kill(plr)
            end
        end
    end
end
