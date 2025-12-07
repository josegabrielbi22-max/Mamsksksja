--[[  
======================================================
🌀 JG HUB X - MAIN ENGINE
Theme: Hoho Hub Style UI
Owner: JoseGabriel (@josegabrielbi22-max)
Executor: Delta, Hydrogen, Arceus X Neo
======================================================
]]

repeat task.wait() until game:IsLoaded()

-- UI Library (Hoho Style)
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()

local Window = Library.CreateLib("JG HUB X 🌙 • Blox Fruits", "Midnight")

-- Tabs
local TabMain = Window:NewTab("Main")
local TabCombat = Window:NewTab("PvP")
local TabRaid = Window:NewTab("Raids")
local TabFruit = Window:NewTab("Fruits")
local TabMisc = Window:NewTab("Misc")
local TabSettings = Window:NewTab("Settings")

local SectionFarm = TabMain:NewSection("Auto Farm")
local SectionCombat = TabCombat:NewSection("PvP System")
local SectionRaid = TabRaid:NewSection("Dungeon / Raids")
local SectionFruit = TabFruit:NewSection("Fruit System")
local SectionMisc = TabMisc:NewSection("Extra Tools")
local SectionSettings = TabSettings:NewSection("Config / Loader")


-- ========= AUTO FARM =========
getgenv().AutoFarm = false

SectionFarm:NewToggle("Auto Farm Level", "Similar Hoho Farm", function(v)
    getgenv().AutoFarm = v

    while getgenv().AutoFarm do
        task.wait()

        pcall(function()
            local plr = game.Players.LocalPlayer
            local char = plr.Character
            local hrp = char:WaitForChild("HumanoidRootPart")

            for i,v in pairs(workspace.Enemies:GetChildren()) do
                if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                    
                    hrp.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0,6,0)
                    game:GetService("VirtualUser"):CaptureController()
                    game:GetService("VirtualUser"):Button1Down(Vector2.new(1000,1000))
                    
                end
            end
        end)
    end
end)


SectionFarm:NewButton("Auto Bosses", "Kill all bosses", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/jq7GdG1b"))()
end)

SectionFarm:NewToggle("Auto Haki", "Always enable haki", function(v)
    while v do
        pcall(function()
            game.Players.LocalPlayer.Character:FindFirstChild("Buso Haki"):Activate()
        end)
        task.wait(3)
    end
end)


-- ========= PVP =========

SectionCombat:NewButton("Enable Aimlock", "Lock target like Hoho", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/robi-hack/AimLock/main/script.txt"))()
end)

SectionCombat:NewButton("Hitbox Expander", "Better PvP", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/eGxb2XyT"))()
end)


-- ========= RAIDS =========

SectionRaid:NewToggle("Auto Raid", "Farm raid chips + complete", function(v)
    if v then
        loadstring(game:HttpGet("https://pastebin.com/raw/LAiEYAxt"))()
    end
end)


SectionRaid:NewButton("Auto Godhuman", "Unlock fully", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/MememasterXD/GH/main.lua"))()
end)


-- ========= FRUITS =========

SectionFruit:NewToggle("Auto Fruit Sniper", "Buy rare fruit when spawn", function(v)
    if v then
        loadstring(game:HttpGet("https://pastebin.com/raw/HMLVeRsk"))()
    end
end)


-- ========= EXTRA =========

SectionMisc:NewButton("Fly", "Delta Fly stable", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/00Y1zP9g"))()
end)

SectionMisc:NewSlider("Walk Speed", "Movement speed", 300, 16, function(value)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = value
end)

SectionMisc:NewButton("Invisible Mode", "Semi Godmode", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/Yp2BRf3v"))()
end)


-- ========= SETTINGS =========

SectionSettings:NewButton("Save Settings", "Save Hub Config", function()
    writefile("JGHUBX_Config.txt", "Saved!")
end)

SectionSettings:NewButton("Unload Hub", "Remove UI", function()
    for i,v in pairs(game.CoreGui:GetChildren()) do
        if v.Name == "JGHUBX_Loader" then
            v:Destroy()
        end
    end
end)--[[  
======================================================
🌀 JG HUB X - MAIN ENGINE
Theme: Hoho Hub Style UI
Owner: JoseGabriel (@josegabrielbi22-max)
Executor: Delta, Hydrogen, Arceus X Neo
======================================================
]]

repeat task.wait() until game:IsLoaded()

-- UI Library (Hoho Style)
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()

local Window = Library.CreateLib("JG HUB X 🌙 • Blox Fruits", "Midnight")

-- Tabs
local TabMain = Window:NewTab("Main")
local TabCombat = Window:NewTab("PvP")
local TabRaid = Window:NewTab("Raids")
local TabFruit = Window:NewTab("Fruits")
local TabMisc = Window:NewTab("Misc")
local TabSettings = Window:NewTab("Settings")

local SectionFarm = TabMain:NewSection("Auto Farm")
local SectionCombat = TabCombat:NewSection("PvP System")
local SectionRaid = TabRaid:NewSection("Dungeon / Raids")
local SectionFruit = TabFruit:NewSection("Fruit System")
local SectionMisc = TabMisc:NewSection("Extra Tools")
local SectionSettings = TabSettings:NewSection("Config / Loader")


-- ========= AUTO FARM =========
getgenv().AutoFarm = false

SectionFarm:NewToggle("Auto Farm Level", "Similar Hoho Farm", function(v)
    getgenv().AutoFarm = v

    while getgenv().AutoFarm do
        task.wait()

        pcall(function()
            local plr = game.Players.LocalPlayer
            local char = plr.Character
            local hrp = char:WaitForChild("HumanoidRootPart")

            for i,v in pairs(workspace.Enemies:GetChildren()) do
                if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                    
                    hrp.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0,6,0)
                    game:GetService("VirtualUser"):CaptureController()
                    game:GetService("VirtualUser"):Button1Down(Vector2.new(1000,1000))
                    
                end
            end
        end)
    end
end)


SectionFarm:NewButton("Auto Bosses", "Kill all bosses", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/jq7GdG1b"))()
end)

SectionFarm:NewToggle("Auto Haki", "Always enable haki", function(v)
    while v do
        pcall(function()
            game.Players.LocalPlayer.Character:FindFirstChild("Buso Haki"):Activate()
        end)
        task.wait(3)
    end
end)


-- ========= PVP =========

SectionCombat:NewButton("Enable Aimlock", "Lock target like Hoho", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/robi-hack/AimLock/main/script.txt"))()
end)

SectionCombat:NewButton("Hitbox Expander", "Better PvP", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/eGxb2XyT"))()
end)


-- ========= RAIDS =========

SectionRaid:NewToggle("Auto Raid", "Farm raid chips + complete", function(v)
    if v then
        loadstring(game:HttpGet("https://pastebin.com/raw/LAiEYAxt"))()
    end
end)


SectionRaid:NewButton("Auto Godhuman", "Unlock fully", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/MememasterXD/GH/main.lua"))()
end)


-- ========= FRUITS =========

SectionFruit:NewToggle("Auto Fruit Sniper", "Buy rare fruit when spawn", function(v)
    if v then
        loadstring(game:HttpGet("https://pastebin.com/raw/HMLVeRsk"))()
    end
end)


-- ========= EXTRA =========

SectionMisc:NewButton("Fly", "Delta Fly stable", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/00Y1zP9g"))()
end)

SectionMisc:NewSlider("Walk Speed", "Movement speed", 300, 16, function(value)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = value
end)

SectionMisc:NewButton("Invisible Mode", "Semi Godmode", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/Yp2BRf3v"))()
end)


-- ========= SETTINGS =========

SectionSettings:NewButton("Save Settings", "Save Hub Config", function()
    writefile("JGHUBX_Config.txt", "Saved!")
end)

SectionSettings:NewButton("Unload Hub", "Remove UI", function()
    for i,v in pairs(game.CoreGui:GetChildren()) do
        if v.Name == "JGHUBX_Loader" then
            v:Destroy()
        end
    end
end)
