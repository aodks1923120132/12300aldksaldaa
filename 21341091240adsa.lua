-- Sqays Hub - Rayfield UI (Automation + Summer Event + Misc)
-- Script by Sqays

-- ★ Executor Tespiti
local execName = "Unknown"
if identifyexecutor then execName = identifyexecutor() end
if execName == "Unknown" then
    if syn then execName = "Synapse Z"
    elseif KRNL then execName = "KRNL"
    elseif Fluxus then execName = "Fluxus"
    elseif Wave then execName = "Wave"
    elseif Solara then execName = "Solara"
    elseif Seliware then execName = "Seliware"
    elseif Xeno then execName = "Xeno"
    elseif Volt then execName = "Volt"
    elseif Potassium then execName = "Potassium"
    elseif Madium then execName = "Madium"
    elseif Cosmic then execName = "Cosmic"
    elseif Velocity then execName = "Velocity"
    elseif SirHurt then execName = "SirHurt"
    elseif Serotonin then execName = "Serotonin"
    elseif Severe then execName = "Severe"
    elseif RbxCli then execName = "RbxCli"
    elseif Lumen then execName = "Lumen"
    elseif Ronin then execName = "Ronin"
    elseif Matcha then execName = "Matcha"
    elseif MatrixHub then execName = "Matrix Hub"
    elseif Photon then execName = "Photon"
    elseif DX9WARE then execName = "DX9WARE V2"
    elseif getgenv and getgenv().SeliwareLoaded then execName = "Seliware"
    elseif getgenv and getgenv().NihonLoaded then execName = "Nihon"
    elseif MacSploit then execName = "MacSploit"
    elseif Opiumware then execName = "Opiumware"
    elseif Delta then execName = "Delta"
    elseif Codex then execName = "Codex"
    elseif VegaX then execName = "Vega X"
    elseif Electron then execName = "Electron"
    elseif SW then execName = "ScriptWare"
    end
end
local gameName = "Unknown"
pcall(function() gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name end)
warn("[Sqays Hub] Executor: " .. execName)
warn("[Sqays Hub] Game: " .. gameName)

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
local localPlayer = game:GetService("Players").LocalPlayer

-- Eski UI varsa temizle
local existingUI = localPlayer:WaitForChild("PlayerGui"):FindFirstChild("GameFarmUI")
if existingUI then
    _G.AutoCollectScraps = false
    _G.AutoClickActive = false
    _G.CashUpgradesActive = false
    _G.AutoConvertCashActive = false
    _G.RebirthUpgradesActive = false
    _G.AutoRebirthActive = false
    _G.ClicksUpgradesActive = false
    _G.UT1Active = false
    _G.AutoPrestigeActive = false
    _G.BronzeUpgradesActive = false
    _G.IronUpgradesActive = false
    _G.AutoIronResetActive = false
    _G.AutoGoldResetActive = false
    _G.UT2Active = false
    _G.SteakUpgradesActive = false
    _G.AutoNextActive = false
    _G.UT3Active = false
    _G.SausageUpgradesActive = false
    _G.AutoSausageResetActive = false
    _G.AutoAscensionActive = false
    _G.WoodUpgradesActive = false
    _G.PlankUpgradesActive = false
    _G.AutoPlanksResetActive = false
    _G.AutoClassesActive = false
    _G.PaperUpgradesActive = false
    _G.UT4Active = false
    _G.CoinsUpgradesActive = false
    _G.AutoCoinsResetActive = false
    _G.AutoRuneForgeActive = false
    _G.AutoBronzeActive = false  -- ★ YENİ
    existingUI:Destroy()
    task.wait(0.1)
end

-- Servis ve Remote referansları
local replicatedStorage = game:GetService("ReplicatedStorage")
local tweenService = game:GetService("TweenService")
local userInputService = game:GetService("UserInputService")
local players = game:GetService("Players")
local player = players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local remotes = replicatedStorage:WaitForChild("Remotes")
local features = remotes:WaitForChild("Features")
local others = remotes:WaitForChild("Others")

local clicksRemote = features:WaitForChild("Clicks")
local collectScrapRemote = features:WaitForChild("CollectScrap")
local teleportRemote = others:WaitForChild("Teleport")
local upgradesRemote = others:WaitForChild("Upgrades")
local resetLayersRemote = others:WaitForChild("ResetLayers")
local upgradeTreeRemote = features:WaitForChild("UpgradeTree")
local convertCashRemote = features:WaitForChild("ConvertCash")
local prestigeRemote = features:WaitForChild("Prestige")
local noobInfoRemote = others:WaitForChild("NoobINFO")
local ascensionRemote = features:WaitForChild("Ascension")
local classesRemote = features:WaitForChild("Classes")
local coinsRemote = features:WaitForChild("Coins")
local runeForgeRemote = features:WaitForChild("RuneForge")
local clientScraps = workspace:WaitForChild("ClientScraps")

-- Başlangıçta tüm toggle'lar false
_G.AutoCollectScraps = false
_G.AutoClickActive = false
_G.CashUpgradesActive = false
_G.AutoConvertCashActive = false
_G.RebirthUpgradesActive = false
_G.AutoRebirthActive = false
_G.ClicksUpgradesActive = false
_G.UT1Active = false
_G.AutoPrestigeActive = false
_G.BronzeUpgradesActive = false
_G.IronUpgradesActive = false
_G.AutoIronResetActive = false
_G.AutoGoldResetActive = false
_G.UT2Active = false
_G.SteakUpgradesActive = false
_G.AutoNextActive = false
_G.UT3Active = false
_G.SausageUpgradesActive = false
_G.AutoSausageResetActive = false
_G.AutoAscensionActive = false
_G.WoodUpgradesActive = false
_G.PlankUpgradesActive = false
_G.AutoPlanksResetActive = false
_G.AutoClassesActive = false
_G.PaperUpgradesActive = false
_G.UT4Active = false
_G.CoinsUpgradesActive = false
_G.AutoCoinsResetActive = false
_G.AutoRuneForgeActive = false
_G.AutoBronzeActive = false  -- ★ YENİ

-- Yardımcı hareket fonksiyonları
local function moveToCFrame(cframe, duration)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        local tweenInfo = TweenInfo.new(duration or 0.4, Enum.EasingStyle.Linear)
        local tween = tweenService:Create(root, tweenInfo, {CFrame = cframe})
        tween:Play()
        tween.Completed:Wait()
    end
end

local function moveToPosition(position, duration)
    moveToCFrame(CFrame.new(position.X, position.Y + 2.5, position.Z), duration)
end

-- Obby özel (cooldown)
local obbyCooldown = false

-- ---------- RAYFIELD UI ----------
local Window = Rayfield:CreateWindow({
    Name = "Sqays Hub",
    Icon = 0,
    LoadingTitle = "Sqays Hub",
    LoadingSubtitle = "Script by Sqays",
    ConfigurationSaving = { Enabled = false }
})

-- Sekmeler
local automationTab = Window:CreateTab("Automation", 0)
local utTab = Window:CreateTab("Upgrade Tree", 0)
local summerTab = Window:CreateTab("Summer Event", 0)
local miscTab = Window:CreateTab("Misc", 0)

-- ------------------------------
-- AUTOMATION TAB
-- ------------------------------

-- 1) GENERAL (Auto Collect Scraps + Obby)
local generalSec = automationTab:CreateSection("General")

automationTab:CreateToggle({
    Name = "Auto Collect Scraps",
    CurrentValue = false,
    Flag = "AutoCollectScraps",
    Callback = function(value)
        _G.AutoCollectScraps = value
        if value then
            task.spawn(function()
                while _G.AutoCollectScraps do
                    local scraps = clientScraps:GetChildren()
                    if #scraps > 0 then
                        local scrap = scraps[1]
                        if scrap and scrap.Parent == clientScraps then
                            local pos = scrap:IsA("BasePart") and scrap.Position or (scrap:IsA("Model") and scrap.PrimaryPart and scrap.PrimaryPart.Position)
                            if pos then
                                moveToPosition(pos)
                                local attempts = 0
                                while scrap.Parent == clientScraps and _G.AutoCollectScraps and attempts < 10 do
                                    pcall(function()
                                        collectScrapRemote:FireServer(scrap.Name, pos)
                                    end)
                                    attempts = attempts + 1
                                    task.wait(0.15)
                                end
                            end
                        end
                    end
                    task.wait(0.1)
                end
            end)
        end
    end
})

-- Obby Cooldown Durum Göstergesi (Paragraph)
local obbyStatusPara = automationTab:CreateParagraph({
    Title = "Obby Cooldown",
    Content = "Bekleniyor..."
})

-- Teleport to Obby (Button)
automationTab:CreateButton({
    Name = "Teleport to Obby (15min cooldown)",
    Callback = function()
        if obbyCooldown then return end
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local originalCFrame = root.CFrame
        obbyCooldown = true
        pcall(function() teleportRemote:FireServer("Obby") end)
        task.wait(0.5)
        moveToPosition(Vector3.new(2174, 75.1999512, -328), 0.4)
        task.wait(0.2)
        moveToCFrame(originalCFrame, 0.4)
        task.spawn(function()
            task.wait(900) -- 15 dakika
            obbyCooldown = false
        end)
    end
})

-- Obby durumunu sürekli güncelle (cooldown tracker)
task.spawn(function()
    while true do
        task.wait(1)
        local obbyInfo = playerGui:FindFirstChild("Features") and playerGui.Features:FindFirstChild("Diamonds") and playerGui.Features.Diamonds:FindFirstChild("Board") and playerGui.Features.Diamonds.Board:FindFirstChild("Container") and playerGui.Features.Diamonds.Board.Container:FindFirstChild("ObbyInfo")
        local statusText = "UI Bulunamadı"
        if obbyInfo then
            statusText = obbyInfo.Text or "Metin Yok"
        end
        if obbyStatusPara then
            obbyStatusPara:Set({
                Title = "Obby Cooldown",
                Content = statusText
            })
        end
    end
end)

-- ------------------------------
-- AUTOMATION: CASH
-- ------------------------------
local cashSec = automationTab:CreateSection("Cash")
automationTab:CreateToggle({
    Name = "More Cash Upgrade",
    CurrentValue = false,
    Flag = "CashUpgrade1",
    Callback = function(value)
        _G.CashUpgrade1Active = value
        if value then
            task.spawn(function()
                while _G.CashUpgrade1Active do
                    pcall(function() upgradesRemote:FireServer("CashUpgrade1", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
automationTab:CreateToggle({
    Name = "Scrap Capacity Upgrade",
    CurrentValue = false,
    Flag = "CashUpgrade2",
    Callback = function(value)
        _G.CashUpgrade2Active = value
        if value then
            task.spawn(function()
                while _G.CashUpgrade2Active do
                    pcall(function() upgradesRemote:FireServer("CashUpgrade2", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
automationTab:CreateToggle({
    Name = "Scrap Respawn Upgrade",
    CurrentValue = false,
    Flag = "CashUpgrade3",
    Callback = function(value)
        _G.CashUpgrade3Active = value
        if value then
            task.spawn(function()
                while _G.CashUpgrade3Active do
                    pcall(function() upgradesRemote:FireServer("CashUpgrade3", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
automationTab:CreateButton({
    Name = "Convert Cash (Manual)",
    Callback = function()
        pcall(function() convertCashRemote:FireServer() end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Convert Cash",
    CurrentValue = false,
    Flag = "AutoConvertCash",
    Callback = function(value)
        _G.AutoConvertCashActive = value
        if value then
            task.spawn(function()
                while _G.AutoConvertCashActive do
                    pcall(function() convertCashRemote:FireServer() end)
                    task.wait(5)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: REBIRTH
-- ------------------------------
local rebirthSec = automationTab:CreateSection("Rebirth")
automationTab:CreateToggle({
    Name = "More Cash",
    CurrentValue = false,
    Flag = "RebirthUpgrade1",
    Callback = function(value)
        _G.RebirthUpgrade1Active = value
        if value then
            task.spawn(function()
                while _G.RebirthUpgrade1Active do
                    pcall(function() upgradesRemote:FireServer("RebirthUpgrade1", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
automationTab:CreateToggle({
    Name = "More Rebirth",
    CurrentValue = false,
    Flag = "RebirthUpgrade2",
    Callback = function(value)
        _G.RebirthUpgrade2Active = value
        if value then
            task.spawn(function()
                while _G.RebirthUpgrade2Active do
                    pcall(function() upgradesRemote:FireServer("RebirthUpgrade2", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
automationTab:CreateToggle({
    Name = "More Scrap",
    CurrentValue = false,
    Flag = "RebirthUpgrade3",
    Callback = function(value)
        _G.RebirthUpgrade3Active = value
        if value then
            task.spawn(function()
                while _G.RebirthUpgrade3Active do
                    pcall(function() upgradesRemote:FireServer("RebirthUpgrade3", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
automationTab:CreateButton({
    Name = "Rebirth (Manual)",
    Callback = function()
        pcall(function() resetLayersRemote:FireServer("Rebirth") end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Rebirth",
    CurrentValue = false,
    Flag = "AutoRebirth",
    Callback = function(value)
        _G.AutoRebirthActive = value
        if value then
            task.spawn(function()
                while _G.AutoRebirthActive do
                    pcall(function() resetLayersRemote:FireServer("Rebirth") end)
                    task.wait(10)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: CLICKS
-- ------------------------------
local clicksSec = automationTab:CreateSection("Clicks")
automationTab:CreateToggle({
    Name = "Auto Click",
    CurrentValue = false,
    Flag = "AutoClick",
    Callback = function(value)
        _G.AutoClickActive = value
        if value then
            task.spawn(function()
                while _G.AutoClickActive do
                    pcall(function() clicksRemote:FireServer() end)
                    task.wait(0.1)
                end
            end)
        end
    end
})
automationTab:CreateToggle({
    Name = "More Clicks",
    CurrentValue = false,
    Flag = "ClicksUpgrade1",
    Callback = function(value)
        _G.ClicksUpgrade1Active = value
        if value then
            task.spawn(function()
                while _G.ClicksUpgrade1Active do
                    pcall(function() upgradesRemote:FireServer("ClicksUpgrade1", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
automationTab:CreateToggle({
    Name = "More Cash",
    CurrentValue = false,
    Flag = "ClicksUpgrade2",
    Callback = function(value)
        _G.ClicksUpgrade2Active = value
        if value then
            task.spawn(function()
                while _G.ClicksUpgrade2Active do
                    pcall(function() upgradesRemote:FireServer("ClicksUpgrade2", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
automationTab:CreateToggle({
    Name = "Faster Clicks",
    CurrentValue = false,
    Flag = "ClicksUpgrade3",
    Callback = function(value)
        _G.ClicksUpgrade3Active = value
        if value then
            task.spawn(function()
                while _G.ClicksUpgrade3Active do
                    pcall(function() upgradesRemote:FireServer("ClicksUpgrade3", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: BRONZE
-- ------------------------------
local bronzeSec = automationTab:CreateSection("Bronze")
for i = 1, 3 do
    automationTab:CreateToggle({
        Name = "Bronze Upgrade " .. i,
        CurrentValue = false,
        Flag = "BronzeUpgrade" .. i,
        Callback = function(value)
            _G["BronzeUpgrade" .. i .. "Active"] = value
            if value then
                task.spawn(function()
                    while _G["BronzeUpgrade" .. i .. "Active"] do
                        pcall(function() upgradesRemote:FireServer("BronzeUpgrade" .. i, "Max") end)
                        task.wait(0.5)
                    end
                end)
            end
        end
    })
end

-- ★ AUTO BRONZE (toggle olarak eklendi)
automationTab:CreateToggle({
    Name = "Auto Bronze",
    CurrentValue = false,
    Flag = "AutoBronze",
    Callback = function(value)
        _G.AutoBronzeActive = value
        if value then
            task.spawn(function()
                while _G.AutoBronzeActive do
                    local char = player.Character
                    local rootPart = char and char:FindFirstChild("HumanoidRootPart")
                    local button = workspace:FindFirstChild("World") and workspace.World:FindFirstChild("Features") and workspace.World.Features:FindFirstChild("Bronze") and workspace.World.Features.Bronze:FindFirstChild("Button") and workspace.World.Features.Bronze.Button:FindFirstChild("TouchPart")
                    if rootPart and button then
                        pcall(function()
                            firetouchinterest(button, rootPart, 0)
                            task.wait(0.1)
                            firetouchinterest(button, rootPart, 1)
                        end)
                    end
                    task.wait(0.1)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: IRON
-- ------------------------------
local ironSec = automationTab:CreateSection("Iron")
for i = 1, 3 do
    automationTab:CreateToggle({
        Name = "Iron Upgrade " .. i,
        CurrentValue = false,
        Flag = "IronUpgrade" .. i,
        Callback = function(value)
            _G["IronUpgrade" .. i .. "Active"] = value
            if value then
                task.spawn(function()
                    while _G["IronUpgrade" .. i .. "Active"] do
                        pcall(function() upgradesRemote:FireServer("IronUpgrade" .. i, "Max") end)
                        task.wait(0.5)
                    end
                end)
            end
        end
    })
end
automationTab:CreateButton({
    Name = "Iron Reset (Manual)",
    Callback = function()
        pcall(function() resetLayersRemote:FireServer("Iron") end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Iron Reset",
    CurrentValue = false,
    Flag = "AutoIronReset",
    Callback = function(value)
        _G.AutoIronResetActive = value
        if value then
            task.spawn(function()
                while _G.AutoIronResetActive do
                    pcall(function() resetLayersRemote:FireServer("Iron") end)
                    task.wait(10)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: GOLD
-- ------------------------------
local goldSec = automationTab:CreateSection("Gold")
automationTab:CreateButton({
    Name = "Gold Reset (Manual)",
    Callback = function()
        pcall(function() resetLayersRemote:FireServer("Gold") end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Gold Reset",
    CurrentValue = false,
    Flag = "AutoGoldReset",
    Callback = function(value)
        _G.AutoGoldResetActive = value
        if value then
            task.spawn(function()
                while _G.AutoGoldResetActive do
                    pcall(function() resetLayersRemote:FireServer("Gold") end)
                    task.wait(60)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: STEAK
-- ------------------------------
local steakSec = automationTab:CreateSection("Steak")
for i = 1, 4 do
    automationTab:CreateToggle({
        Name = "Steak Upgrade " .. i,
        CurrentValue = false,
        Flag = "SteakUpgrade" .. i,
        Callback = function(value)
            _G["SteakUpgrade" .. i .. "Active"] = value
            if value then
                task.spawn(function()
                    while _G["SteakUpgrade" .. i .. "Active"] do
                        pcall(function() upgradesRemote:FireServer("SteakUpgrade" .. i, "Max") end)
                        task.wait(0.5)
                    end
                end)
            end
        end
    })
end

-- ------------------------------
-- AUTOMATION: SAUSAGE
-- ------------------------------
local sausageSec = automationTab:CreateSection("Sausage")
for i = 1, 3 do
    automationTab:CreateToggle({
        Name = "Sausage Upgrade " .. i,
        CurrentValue = false,
        Flag = "SausageUpgrade" .. i,
        Callback = function(value)
            _G["SausageUpgrade" .. i .. "Active"] = value
            if value then
                task.spawn(function()
                    while _G["SausageUpgrade" .. i .. "Active"] do
                        pcall(function() upgradesRemote:FireServer("SausageUpgrade" .. i, "Max") end)
                        task.wait(0.5)
                    end
                end)
            end
        end
    })
end
automationTab:CreateButton({
    Name = "Sausage Reset (Manual)",
    Callback = function()
        pcall(function() resetLayersRemote:FireServer("Sausage") end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Sausage Reset",
    CurrentValue = false,
    Flag = "AutoSausageReset",
    Callback = function(value)
        _G.AutoSausageResetActive = value
        if value then
            task.spawn(function()
                while _G.AutoSausageResetActive do
                    pcall(function() resetLayersRemote:FireServer("Sausage") end)
                    task.wait(60)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: WOOD
-- ------------------------------
local woodSec = automationTab:CreateSection("Wood")
for i = 1, 4 do
    automationTab:CreateToggle({
        Name = "Wood Upgrade " .. i,
        CurrentValue = false,
        Flag = "WoodUpgrade" .. i,
        Callback = function(value)
            _G["WoodUpgrade" .. i .. "Active"] = value
            if value then
                task.spawn(function()
                    while _G["WoodUpgrade" .. i .. "Active"] do
                        pcall(function() upgradesRemote:FireServer("WoodUpgrade" .. i, "Max") end)
                        task.wait(0.5)
                    end
                end)
            end
        end
    })
end

-- ------------------------------
-- AUTOMATION: PLANK
-- ------------------------------
local plankSec = automationTab:CreateSection("Plank")
for i = 1, 3 do
    automationTab:CreateToggle({
        Name = "Plank Upgrade " .. i,
        CurrentValue = false,
        Flag = "PlankUpgrade" .. i,
        Callback = function(value)
            _G["PlankUpgrade" .. i .. "Active"] = value
            if value then
                task.spawn(function()
                    while _G["PlankUpgrade" .. i .. "Active"] do
                        pcall(function() upgradesRemote:FireServer("PlanksUpgrade" .. i, "Max") end)
                        task.wait(0.5)
                    end
                end)
            end
        end
    })
end
automationTab:CreateButton({
    Name = "Planks Reset (Manual)",
    Callback = function()
        pcall(function() resetLayersRemote:FireServer("Planks") end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Planks Reset",
    CurrentValue = false,
    Flag = "AutoPlanksReset",
    Callback = function(value)
        _G.AutoPlanksResetActive = value
        if value then
            task.spawn(function()
                while _G.AutoPlanksResetActive do
                    pcall(function() resetLayersRemote:FireServer("Planks") end)
                    task.wait(60)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: PAPER
-- ------------------------------
local paperSec = automationTab:CreateSection("Paper")
for i = 1, 3 do
    automationTab:CreateToggle({
        Name = "Paper Upgrade " .. i,
        CurrentValue = false,
        Flag = "PaperUpgrade" .. i,
        Callback = function(value)
            _G["PaperUpgrade" .. i .. "Active"] = value
            if value then
                task.spawn(function()
                    while _G["PaperUpgrade" .. i .. "Active"] do
                        pcall(function() upgradesRemote:FireServer("PaperUpgrade" .. i, "Max") end)
                        task.wait(0.5)
                    end
                end)
            end
        end
    })
end

-- ------------------------------
-- AUTOMATION: COINS
-- ------------------------------
local coinsSec = automationTab:CreateSection("Coins")
for i = 1, 3 do
    automationTab:CreateToggle({
        Name = "Coins Upgrade " .. i,
        CurrentValue = false,
        Flag = "CoinsUpgrade" .. i,
        Callback = function(value)
            _G["CoinsUpgrade" .. i .. "Active"] = value
            if value then
                task.spawn(function()
                    while _G["CoinsUpgrade" .. i .. "Active"] do
                        pcall(function() upgradesRemote:FireServer("CoinsUpgrade" .. i, "Max") end)
                        task.wait(0.5)
                    end
                end)
            end
        end
    })
end
automationTab:CreateButton({
    Name = "Coins Reset (Manual)",
    Callback = function()
        pcall(function() coinsRemote:FireServer() end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Coins Reset",
    CurrentValue = false,
    Flag = "AutoCoinsReset",
    Callback = function(value)
        _G.AutoCoinsResetActive = value
        if value then
            task.spawn(function()
                while _G.AutoCoinsResetActive do
                    pcall(function() coinsRemote:FireServer() end)
                    task.wait(10)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: PRESTIGE
-- ------------------------------
local prestigeSec = automationTab:CreateSection("Prestige")
automationTab:CreateButton({
    Name = "Prestige (Manual)",
    Callback = function()
        pcall(function() prestigeRemote:FireServer() end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Prestige",
    CurrentValue = false,
    Flag = "AutoPrestige",
    Callback = function(value)
        _G.AutoPrestigeActive = value
        if value then
            task.spawn(function()
                while _G.AutoPrestigeActive do
                    pcall(function() prestigeRemote:FireServer() end)
                    task.wait(0.5)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: ASCENSION
-- ------------------------------
local ascensionSec = automationTab:CreateSection("Ascension")
automationTab:CreateButton({
    Name = "Ascension (Manual)",
    Callback = function()
        pcall(function() ascensionRemote:FireServer() end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Ascension",
    CurrentValue = false,
    Flag = "AutoAscension",
    Callback = function(value)
        _G.AutoAscensionActive = value
        if value then
            task.spawn(function()
                while _G.AutoAscensionActive do
                    pcall(function() ascensionRemote:FireServer() end)
                    task.wait(0.5)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: CLASSES
-- ------------------------------
local classesSec = automationTab:CreateSection("Classes")
automationTab:CreateButton({
    Name = "Classes (Manual)",
    Callback = function()
        pcall(function() classesRemote:FireServer() end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Classes",
    CurrentValue = false,
    Flag = "AutoClasses",
    Callback = function(value)
        _G.AutoClassesActive = value
        if value then
            task.spawn(function()
                while _G.AutoClassesActive do
                    pcall(function() classesRemote:FireServer() end)
                    task.wait(0.5)
                end
            end)
        end
    end
})

-- ------------------------------
-- AUTOMATION: RUNE FORGE
-- ------------------------------
local runeSec = automationTab:CreateSection("Rune Forge")
automationTab:CreateButton({
    Name = "Rune Forge (Manual)",
    Callback = function()
        pcall(function() runeForgeRemote:FireServer() end)
    end
})
automationTab:CreateToggle({
    Name = "Auto Rune Forge",
    CurrentValue = false,
    Flag = "AutoRuneForge",
    Callback = function(value)
        _G.AutoRuneForgeActive = value
        if value then
            task.spawn(function()
                while _G.AutoRuneForgeActive do
                    pcall(function() runeForgeRemote:FireServer() end)
                    task.wait(0.5)
                end
            end)
        end
    end
})

-- ------------------------------
-- UPGRADE TREE TAB
-- ------------------------------
local utSection = utTab:CreateSection("Upgrade Tree (UT1-UT4)")

utTab:CreateToggle({
    Name = "UT1 (Upg1-20)",
    CurrentValue = false,
    Flag = "UT1",
    Callback = function(value)
        _G.UT1Active = value
        if value then
            task.spawn(function()
                while _G.UT1Active do
                    for i = 1, 20 do
                        if not _G.UT1Active then break end
                        pcall(function() upgradeTreeRemote:FireServer("Upg"..i) end)
                    end
                    task.wait(0.3)
                end
            end)
        end
    end
})

utTab:CreateToggle({
    Name = "UT2 (Upg21-47)",
    CurrentValue = false,
    Flag = "UT2",
    Callback = function(value)
        _G.UT2Active = value
        if value then
            task.spawn(function()
                while _G.UT2Active do
                    for i = 21, 47 do
                        if not _G.UT2Active then break end
                        pcall(function() upgradeTreeRemote:FireServer("Upg"..i) end)
                    end
                    task.wait(0.3)
                end
            end)
        end
    end
})

utTab:CreateToggle({
    Name = "UT3 (Upg48-65)",
    CurrentValue = false,
    Flag = "UT3",
    Callback = function(value)
        _G.UT3Active = value
        if value then
            task.spawn(function()
                while _G.UT3Active do
                    for i = 48, 65 do
                        if not _G.UT3Active then break end
                        pcall(function() upgradeTreeRemote:FireServer("Upg"..i) end)
                    end
                    task.wait(0.3)
                end
            end)
        end
    end
})

utTab:CreateToggle({
    Name = "UT4 (Upg66-95)",
    CurrentValue = false,
    Flag = "UT4",
    Callback = function(value)
        _G.UT4Active = value
        if value then
            task.spawn(function()
                while _G.UT4Active do
                    for i = 66, 95 do
                        if not _G.UT4Active then break end
                        pcall(function() upgradeTreeRemote:FireServer("Upg"..i) end)
                    end
                    task.wait(0.3)
                end
            end)
        end
    end
})

-- ------------------------------
-- SUMMER EVENT TAB
-- ------------------------------

-- Shells
local shellsSec = summerTab:CreateSection("Shells")
summerTab:CreateToggle({
    Name = "Auto Shells",
    CurrentValue = false,
    Flag = "AutoShells",
    Callback = function(value)
        _G.AutoShellsActive = value
        if value then
            task.spawn(function()
                while _G.AutoShellsActive do
                    local shellsClickRemote = replicatedStorage:FindFirstChild("Remotes") and replicatedStorage.Remotes:FindFirstChild("SummerFeatures") and replicatedStorage.Remotes.SummerFeatures:FindFirstChild("ShellsClick")
                    if shellsClickRemote then
                        pcall(function() shellsClickRemote:FireServer() end)
                    end
                    task.wait(0.05)
                end
            end)
        end
    end
})
summerTab:CreateToggle({
    Name = "More Shells",
    CurrentValue = false,
    Flag = "ShellsUpgrade1",
    Callback = function(value)
        _G.ShellsUpgrade1Active = value
        if value then
            task.spawn(function()
                while _G.ShellsUpgrade1Active and upgradesRemote do
                    pcall(function() upgradesRemote:FireServer("ShellsUpgrade1", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
summerTab:CreateToggle({
    Name = "More Shells 2",
    CurrentValue = false,
    Flag = "ShellsUpgrade2",
    Callback = function(value)
        _G.ShellsUpgrade2Active = value
        if value then
            task.spawn(function()
                while _G.ShellsUpgrade2Active and upgradesRemote do
                    pcall(function() upgradesRemote:FireServer("ShellsUpgrade2", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
summerTab:CreateToggle({
    Name = "Faster Shells",
    CurrentValue = false,
    Flag = "ShellsUpgrade3",
    Callback = function(value)
        _G.ShellsUpgrade3Active = value
        if value then
            task.spawn(function()
                while _G.ShellsUpgrade3Active and upgradesRemote do
                    pcall(function() upgradesRemote:FireServer("ShellsUpgrade3", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
summerTab:CreateToggle({
    Name = "More Cash",
    CurrentValue = false,
    Flag = "ShellsUpgrade4",
    Callback = function(value)
        _G.ShellsUpgrade4Active = value
        if value then
            task.spawn(function()
                while _G.ShellsUpgrade4Active and upgradesRemote do
                    pcall(function() upgradesRemote:FireServer("ShellsUpgrade4", "Max") end)
                    task.wait(0.5)
                end
            end)
        end
    end
})

-- Sand
local sandSec = summerTab:CreateSection("Sand")
summerTab:CreateToggle({
    Name = "Sand Upgrades",
    CurrentValue = false,
    Flag = "SandUpgrades",
    Callback = function(value)
        _G.SandUpgradesActive = value
        if value then
            task.spawn(function()
                while _G.SandUpgradesActive and upgradesRemote do
                    pcall(function()
                        upgradesRemote:FireServer("SandUpgrade1", "Max")
                        upgradesRemote:FireServer("SandUpgrade2", "Max")
                    end)
                    task.wait(0.5)
                end
            end)
        end
    end
})
summerTab:CreateButton({
    Name = "Sand Reset (Manual)",
    Callback = function()
        if resetLayersRemote then
            pcall(function() resetLayersRemote:FireServer("Sand") end)
        end
    end
})
summerTab:CreateToggle({
    Name = "Auto Sand Reset (30s)",
    CurrentValue = false,
    Flag = "AutoSandReset",
    Callback = function(value)
        _G.AutoSandResetActive = value
        if value then
            task.spawn(function()
                while _G.AutoSandResetActive do
                    if resetLayersRemote then
                        pcall(function() resetLayersRemote:FireServer("Sand") end)
                    end
                    task.wait(30)
                end
            end)
        end
    end
})

-- Sun
local sunSec = summerTab:CreateSection("Sun")
summerTab:CreateButton({
    Name = "Sun Reset (Manual)",
    Callback = function()
        if resetLayersRemote then
            pcall(function() resetLayersRemote:FireServer("Sun") end)
        end
    end
})
summerTab:CreateToggle({
    Name = "Auto Sun Reset (60s)",
    CurrentValue = false,
    Flag = "AutoSunReset",
    Callback = function(value)
        _G.AutoSunResetActive = value
        if value then
            task.spawn(function()
                while _G.AutoSunResetActive do
                    if resetLayersRemote then
                        pcall(function() resetLayersRemote:FireServer("Sun") end)
                    end
                    task.wait(60)
                end
            end)
        end
    end
})

-- Summer Tier & Tree
local tierSec = summerTab:CreateSection("Summer Tier & Tree")
summerTab:CreateToggle({
    Name = "Summer Tier",
    CurrentValue = false,
    Flag = "SummerTier",
    Callback = function(value)
        _G.SummerTierActive = value
        if value then
            task.spawn(function()
                while _G.SummerTierActive do
                    local summerTierRemote = replicatedStorage:FindFirstChild("Remotes") and replicatedStorage.Remotes:FindFirstChild("SummerFeatures") and replicatedStorage.Remotes.SummerFeatures:FindFirstChild("SummerTier")
                    if summerTierRemote then
                        pcall(function() summerTierRemote:FireServer() end)
                    end
                    task.wait(0.5)
                end
            end)
        end
    end
})
summerTab:CreateToggle({
    Name = "Summer Tree (Upg1-50)",
    CurrentValue = false,
    Flag = "SummerTree",
    Callback = function(value)
        _G.SummerTreeActive = value
        if value then
            task.spawn(function()
                while _G.SummerTreeActive do
                    local summerTreeRemote = replicatedStorage:FindFirstChild("Remotes") and replicatedStorage.Remotes:FindFirstChild("SummerFeatures") and replicatedStorage.Remotes.SummerFeatures:FindFirstChild("SummerUpgradeTree")
                    if summerTreeRemote then
                        for i = 1, 50 do
                            if not _G.SummerTreeActive then break end
                            pcall(function() summerTreeRemote:FireServer("Upg"..i) end)
                        end
                    end
                    task.wait(0.3)
                end
            end)
        end
    end
})

-- Fish
local fishSec = summerTab:CreateSection("Fish")
summerTab:CreateToggle({
    Name = "Auto Fish",
    CurrentValue = false,
    Flag = "AutoFish",
    Callback = function(value)
        _G.AutoFishActive = value
        if value then
            task.spawn(function()
                while _G.AutoFishActive do
                    local fishingScreen = playerGui:FindFirstChild("FishingScreen", true)
                    local fishContainer = fishingScreen and fishingScreen:FindFirstChild("FishContainer", true)
                    if fishContainer then
                        for _, element in ipairs(fishContainer:GetChildren()) do
                            if element:IsA("ImageButton") and tonumber(element.Name) then
                                local summerDropRemote = replicatedStorage:FindFirstChild("Remotes") and replicatedStorage.Remotes:FindFirstChild("SummerFeatures") and replicatedStorage.Remotes.SummerFeatures:FindFirstChild("SummerDrop")
                                if summerDropRemote then
                                    pcall(function() summerDropRemote:FireServer("Collect", tostring(element.Name)) end)
                                end
                            end
                        end
                    end
                    task.wait(0.1)
                end
            end)
        end
    end
})
summerTab:CreateToggle({
    Name = "Fish Upgrades",
    CurrentValue = false,
    Flag = "FishUpgrades",
    Callback = function(value)
        _G.FishUpgradesActive = value
        if value then
            task.spawn(function()
                while _G.FishUpgradesActive and upgradesRemote do
                    pcall(function()
                        upgradesRemote:FireServer("FishUpgrade1", "Max")
                        upgradesRemote:FireServer("FishUpgrade2", "Max")
                        upgradesRemote:FireServer("FishUpgrade3", "Max")
                    end)
                    task.wait(0.5)
                end
            end)
        end
    end
})

-- Coconuts
local coconutsSec = summerTab:CreateSection("Coconuts")
summerTab:CreateToggle({
    Name = "Auto Coconuts",
    CurrentValue = false,
    Flag = "AutoCoconuts",
    Callback = function(value)
        _G.AutoCoconutsActive = value
        if value then
            task.spawn(function()
                local recentlyCollected = {}
                while _G.AutoCoconutsActive do
                    local folder = workspace:FindFirstChild("World") and workspace.World:FindFirstChild("SummerFeatures") and workspace.World.SummerFeatures:FindFirstChild("COCONUTSSPAWN")
                    if folder then
                        local char = player.Character
                        local hrp = char and char:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            local closest = nil
                            local shortest = math.huge
                            for _, coconut in ipairs(folder:GetChildren()) do
                                local cid = coconut:GetAttribute("CId") or coconut.Name
                                if coconut:GetAttribute("TouchConnected") == true and not recentlyCollected[cid] then
                                    local pos = coconut:IsA("BasePart") and coconut.Position or coconut:GetPivot().Position
                                    local dist = (hrp.Position - pos).Magnitude
                                    if dist < shortest then
                                        shortest = dist
                                        closest = coconut
                                    end
                                end
                            end
                            if closest then
                                local pos = closest:IsA("BasePart") and closest.Position or closest:GetPivot().Position
                                local cid = closest:GetAttribute("CId") or closest.Name
                                recentlyCollected[cid] = true
                                task.delay(4, function() recentlyCollected[cid] = nil end)
                                moveToPosition(pos)
                                local collectCoconutRemote = replicatedStorage:FindFirstChild("CollectCoconut")
                                if collectCoconutRemote then
                                    pcall(function() collectCoconutRemote:FireServer(tostring(cid)) end)
                                end
                            end
                        end
                    end
                    task.wait(0.15)
                end
            end)
        end
    end
})
summerTab:CreateToggle({
    Name = "Coconut Upgrades",
    CurrentValue = false,
    Flag = "CoconutUpgrades",
    Callback = function(value)
        _G.CoconutUpgradesActive = value
        if value then
            task.spawn(function()
                while _G.CoconutUpgradesActive and upgradesRemote do
                    pcall(function()
                        upgradesRemote:FireServer("CoconutsUpgrade1", "Max")
                        upgradesRemote:FireServer("CoconutsUpgrade2", "Max")
                        upgradesRemote:FireServer("CoconutsUpgrade3", "Max")
                    end)
                    task.wait(0.5)
                end
            end)
        end
    end
})

-- ------------------------------
-- MISC TAB
-- ------------------------------
local miscSection = miscTab:CreateSection("Other")

miscTab:CreateToggle({
    Name = "Auto Next",
    CurrentValue = false,
    Flag = "AutoNext",
    Callback = function(value)
        _G.AutoNextActive = value
        if value then
            task.spawn(function()
                while _G.AutoNextActive do
                    pcall(function() noobInfoRemote:FireServer("Next") end)
                    task.wait(11)
                end
            end)
        end
    end
})

-- ★ İsim değişikliği: Potato Mode → Low Graphics
miscTab:CreateButton({
    Name = "Low Graphics",
    Callback = function()
        for _, v in ipairs(game:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Material = Enum.Material.Plastic
                v.Reflectance = 0
            elseif v:IsA("Decal") or v:IsA("Texture") then
                v.Transparency = 1
            end
        end
        Rayfield:Notify({
            Title = "Low Graphics",
            Content = "Grafikler düşürüldü!",
            Duration = 3
        })
    end
})

miscTab:CreateButton({
    Name = "Teleport to Spawn",
    Callback = function()
        moveToPosition(Vector3.new(-2.365, 3.35, 45.785))
    end
})

miscTab:CreateButton({
    Name = "Teleport to Summer Area",
    Callback = function()
        moveToPosition(Vector3.new(-6184.451, 3.35, -108.335))
    end
})

-- I tuşu ile UI aç/kapa
userInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.I then
        Rayfield:Toggle()
    end
end)

print("Sqays Hub loaded successfully!")

))()
