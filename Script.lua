-- Forsaken Hub | Fixed + Opensource Title
if game.PlaceId ~= 18687417158 then
    warn("This script only works for Forsaken")
    return
end

-- Load Rayfield UI library
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

-- Create Window
local Window = Rayfield:CreateWindow({
    Name = "Forsaken Hub",
    LoadingTitle = "Forsaken | ScriptSource",
    LoadingSubtitle = "Custom UI",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "ForsakenHub",
        FileName = "Config"
    },
    Discord = { Enabled = false },
    KeySystem = false
})

-- Main Tab
local MainTab = Window:CreateTab("Main", 4483362458)

-- Infinite Stamina
local InfStamina = false
MainTab:CreateToggle({
    Name = "Infinite Stamina",
    CurrentValue = false,
    Flag = "InfStamina",
    Callback = function(Value)
        InfStamina = Value
        task.spawn(function()
            while InfStamina do
                task.wait(0.2)
                local char = game.Players.LocalPlayer.Character
                if char then
                    local stamina = char:FindFirstChild("Stamina") or char:FindFirstChildWhichIsA("NumberValue")
                    if stamina then
                        stamina.Value = stamina.MaxValue or 100
                    end
                end
            end
        end)
    end
})

-- WalkSpeed Changer
MainTab:CreateInput({
    Name = "Change WalkSpeed",
    PlaceholderText = "Enter speed (e.g. 16)",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        local speed = tonumber(Text)
        if speed then
            local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = speed
                -- enforce against game resetting it
                task.spawn(function()
                    while hum and hum.Parent and hum.WalkSpeed ~= speed do
                        hum.WalkSpeed = speed
                        task.wait(0.2)
                    end
                end)
            end
        end
    end
})

-- Auto Chat
MainTab:CreateInput({
    Name = "Auto Chat",
    PlaceholderText = "Enter message",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local chatRemote = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
        if chatRemote and chatRemote:FindFirstChild("SayMessageRequest") then
            chatRemote.SayMessageRequest:FireServer(Text, "All")
        else
            warn("Chat remote not found")
        end
    end
})

-- Credits
local Credits = Window:CreateTab("Credits", 4483362458)
Credits:CreateLabel("Forsaken Hub | ScriptSource")
Credits:CreateLabel("Fixed by sitRix")
