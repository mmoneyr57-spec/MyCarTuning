-- [[ BROOKHAVEN SUPRA BUILD ]] --
local player = game.Players.LocalPlayer
local runService = game:GetService("RunService")

local function applyFastTuning()
    local char = player.Character
    if not char then return end
    
    local hum = char:FindFirstChildOfClass("Humanoid")
    local seat = hum and hum.SeatPart
    
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        
        -- Performance Tuning (Client-side)
        seat.MaxSpeed = 185
        seat.Torque = 25000
        seat.TurnSpeed = 40
        
        -- Visual Styling (Some parts might be server-synced)
        for _, part in pairs(car:GetDescendants()) do
            if part:IsA("BasePart") then
                -- Orange Body Color
                if part.Name == "Body" or part.Name == "Main" then
                    part.Color = Color3.fromRGB(255, 120, 0)
                end
                
                -- Chrome Wheels & Drift Physics
                if part.Name:lower():find("wheel") or part.Name:lower():find("tire") then
                    part.Color = Color3.fromRGB(190, 190, 190)
                    part.CustomPhysicalProperties = PhysicalProperties.new(0.1, 0.3, 0.5)
                end
            end
        end
    end
end

-- Auto-apply loop
runService.Heartbeat:Connect(function()
    applyFastTuning()
end)

print("Supra Script Loaded Successfully")
