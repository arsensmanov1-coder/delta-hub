-- Загрузка Rayfield
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Кастомная фиолетовая тема
local ThemeColors = {
    Main = Color3.fromRGB(30, 20, 50),
    Secondary = Color3.fromRGB(50, 35, 80),
    Accent = Color3.fromRGB(170, 0, 255),
    Text = Color3.fromRGB(240, 240, 240)
}

-- Создание окна с новой темой
local Window = Rayfield:CreateWindow({
    Name = "🌟💎 ELITE HUB 12.6 HASKER 💎🌟",
    LoadingTitle = "⚡🔥 Hasker Edition загружается... 🔥⚡",
    LoadingSubtitle = "💜👑 by gerkylesichakes | Версия 12.6 | Все функции включены 👑💜",
    Theme = {
        Background = ThemeColors.Main,
        Glow = ThemeColors.Accent,
        Text = ThemeColors.Text,
        Header = ThemeColors.Secondary,
        Button = ThemeColors.Secondary
    }
})

-- Основные вкладки
local MainTab = Window:CreateTab("🏠 ОСНОВНОЕ", 11286187172)
local ESPTab = Window:CreateTab("👁️ ESP", 6026568198)
local CombatTab = Window:CreateTab("🎯 AIMBOT", 7733960981)
local TeleportTab = Window:CreateTab("🌀 ТЕЛЕПОРТ", 6023426915)
local KillAllTab = Window:CreateTab("⚔️ УБИТЬ ВСЕХ", 0)
local GameHubTab = Window:CreateTab("🎮 GAME HUB", 62668888)
local FEScriptsTab = Window:CreateTab("🎭 FE СКРИПТЫ", 7733960981)
local HubsTab = Window:CreateTab("🚀 ХАБЫ", 6022668888)
local GameScriptsTab = Window:CreateTab("🎯 СКРИПТЫ ДЛЯ ИГР", 7733960981)

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Вспомогательная функция для безопасного выполнения Callback
local function SafeCallback(func)
    return function(...)
        local success, err = pcall(func, ...)
        if not success then
            Rayfield:Notify({
                Title = "❌ Ошибка",
                Content = "Произошла ошибка при выполнении: " .. tostring(err),
                Duration = 5,
                Image = 4483362458
            })
            warn("Callback Error:", err)
        end
    end
end

-- Функция для загрузки скриптов с уведомлениями
local function LoadScript(name, url)
    task.spawn(function()
        Rayfield:Notify({
            Title = "⏳ Загрузка...",
            Content = name .. " запускается",
            Duration = 2
        })
        
        task.wait(0.5)
        
        local success, err = pcall(function()
            loadstring(game:HttpGet(url))()
        end)
        
        task.wait(0.5)
        
        if success then
            Rayfield:Notify({
                Title = "✅ Успешно!",
                Content = name .. " загружен",
                Duration = 3
            })
        else
            Rayfield:Notify({
                Title = "❌ Ошибка!",
                Content = "Не удалось загрузить " .. name,
                Duration = 5
            })
            warn("Script Load Error:", name, err)
        end
    end)
end

--[[
    ==============================
    ВКЛАДКА ХАБОВ
    ==============================
]]--
local HubsSection = HubsTab:CreateSection("🎮 УНИВЕРСАЛЬНЫЕ ХАБЫ")

HubsTab:CreateButton({
    Name = "🎮 Ghub V15",
    Callback = function()
        LoadScript("🎮 Ghub V15", "https://raw.githubusercontent.com/gclich/GHUBV15_X_ZENXOS-MAINLOADER/refs/heads/main/GHUB-X-ZENXOS-V15.txt")
    end
})

HubsTab:CreateButton({
    Name = "❄️ Blizzard Hub V2",
    Callback = function()
        LoadScript("❄️ Blizzard Hub V2", "https://raw.githubusercontent.com/uaahjajajqoqiqkqhwhwhw/Blizzard-Hub-Official/main/Blizzard%20Hub%20V2.lua")
    end
})

HubsTab:CreateButton({
    Name = "🎯 Game Hub",
    Callback = function()
        LoadScript("🎯 Game Hub", "https://raw.githubusercontent.com/GamerScripter/Game-Hub/main/loader")
    end
})

HubsTab:CreateButton({
    Name = "🐯 Tiger X",
    Callback = function()
        LoadScript("🐯 Tiger X", "https://raw.githubusercontent.com/balintTheDevX/Tiger-X-V3/main/Tiger%20X%20V3.5%20Fixed")
    end
})

HubsTab:CreateButton({
    Name = "🎨 Bido Skins V1.8",
    Callback = function()
        LoadScript("🎨 Bido Skins V1.8", "https://raw.githubusercontent.com/BidoSkinsYT/BidoSkinsYT/main/Bido%20Skins%20V1.8")
    end
})

HubsTab:CreateButton({
    Name = "🌀 Draught Hub V5",
    Callback = function()
        LoadScript("🌀 Draught Hub V5", "https://raw.githubusercontent.com/SabrXH/Draught-Hub-V5/refs/heads/main/Script.lua")
    end
})

HubsTab:CreateButton({
    Name = "🍊 OrangeX Hub",
    Callback = function()
        LoadScript("🍊 OrangeX Hub", "https://raw.githubusercontent.com/ImJosh66/Ab2rW/main/ORANGEX%20V5%20RELEASED%20ORANGEX%20ON%20TOP%20.txt")
    end
})

HubsTab:CreateButton({
    Name = "💪 GigaChad Hub V7",
    Callback = function()
        LoadScript("💪 GigaChad Hub V7", "https://raw.githubusercontent.com/LolPrivate/Side/main/Gigachad%20Hub%20V7.lua")
    end
})

HubsTab:CreateButton({
    Name = "👻 Ghost Hub",
    Callback = function()
        LoadScript("👻 Ghost Hub", "https://raw.githubusercontent.com/GhostPlayer352/Test4/main/GhostHub")
    end
})

HubsTab:CreateButton({
    Name = "⚡ Nullware Hub V3",
    Callback = function()
        getgenv().Theme = "Blue"
        LoadScript("⚡ Nullware Hub V3", "https://gist.githubusercontent.com/M6HqVBcddw2qaN4s/2d722888a388017c18028cd434c43a25/raw/dcccf1027fe4b90780e47767aaf584389c9d7771/EULma3fU90PUOKUn?identifier=".. (function()local a=""for b=1,256 do local c=math.random(1,3)a=a..string.char(c==1 and math.random(48,57)or c==2 and math.random(97,122)or c==3 and math.random(65,90))end;return a end)())
    end
})

HubsTab:CreateButton({
    Name = "🔧 Haxker_6666666 Hub",
    Callback = function()
        LoadScript("🔧 Haxker_6666666 Hub", "https://raw.githubusercontent.com/FreeRobloxScripts1/Haxker_6666666-Hub/main/loader")
    end
})

HubsTab:CreateButton({
    Name = "🌙 Moon UI",
    Callback = function()
        LoadScript("🌙 Moon UI", "https://raw.githubusercontent.com/IlikeyocutgHAH12/MoonUI-v10-/main/MoonUI%20v10")
    end
})

HubsTab:CreateButton({
    Name = "💪 GigaChad Hub v3.5",
    Callback = function()
        LoadScript("💪 GigaChad Hub v3.5", "https://raw.githubusercontent.com/OWJBWKQLAISH/GigaChad-Hub/main/Version%20V3.5")
    end
})

HubsTab:CreateButton({
    Name = "🚀 Frixon Hub",
    Callback = function()
        LoadScript("🚀 Frixon Hub", "https://gist.githubusercontent.com/RedoGaming/459eb467f3df927b07ca398a68f3b053/raw/6d1f7a2c8fefd072dc53ebbbec38c6f93c7de1ad/Frixon%2520Hub!%2520New%2520OP%2520Exploit%2520Hub%2520for%2520Roblox!")
    end
})

HubsTab:CreateButton({
    Name = "💎 Mega Hub",
    Callback = function()
        LoadScript("💎 Mega Hub", "https://raw.githubusercontent.com/WholeF00ds/Mega/main/Obfuscated%20Loader")
    end
})

HubsTab:CreateButton({
    Name = "💠 Mini Hub",
    Callback = function()
        LoadScript("💠 Mini Hub", "https://raw.githubusercontent.com/MiniNoobie/MINI-HUB-V2/main/FINALLY%20UPDATED%20MINI%20HUB")
    end
})

HubsTab:CreateButton({
    Name = "🎨 Davi GUI",
    Callback = function()
        LoadScript("🎨 Davi GUI", "https://raw.githubusercontent.com/Davicoderliner/davigui/main/Daviguiv2loader.lua")
    end
})

HubsTab:CreateButton({
    Name = "🅱️ B Hub",
    Callback = function()
        LoadScript("🅱️ B Hub", "https://raw.githubusercontent.com/YourLocalNzi/Ye/main/BHob6")
    end
})

HubsTab:CreateButton({
    Name = "👑 Legon X",
    Callback = function()
        LoadScript("👑 Legon X", "https://raw.githubusercontent.com/YellowGreg/Loadstring/main/LegonX")
    end
})

HubsTab:CreateButton({
    Name = "🌊 Orca Hub",
    Callback = function()
        LoadScript("🌊 Orca Hub", "https://raw.githubusercontent.com/richie0866/orca/master/public/snapshot.lua")
    end
})

HubsTab:CreateButton({
    Name = "🎯 AirHub (Aimbot/ESP)",
    Callback = function()
        LoadScript("🎯 AirHub", "https://raw.githubusercontent.com/Exunys/AirHub/main/AirHub.lua")
    end
})

HubsTab:CreateButton({
    Name = "🔫 Parvus Hub (Shooter)",
    Callback = function()
        LoadScript("🔫 Parvus Hub", "https://raw.githubusercontent.com/AlexR32/Parvus/main/Parvus.lua")
    end
})

HubsTab:CreateButton({
    Name = "🌟 Comet Hub",
    Callback = function()
        LoadScript("🌟 Comet Hub", "https://raw.githubusercontent.com/AokijiFlame/Hubs/Squid/CometHub.lua")
    end
})

HubsTab:CreateButton({
    Name = "🏚️ CarpetHack Hub",
    Callback = function()
        LoadScript("🏚️ CarpetHack Hub", "https://raw.githubusercontent.com/RobloxHackingProject/CHHub/main/CHHub.lua")
    end
})

HubsTab:CreateButton({
    Name = "⚡ Vynixu Hub",
    Callback = function()
        LoadScript("⚡ Vynixu Hub", "https://raw.githubusercontent.com/RegularVynixu/Vynixius/main/Loader.lua")
    end
})

HubsTab:CreateButton({
    Name = "🎮 Hydroxide Hub",
    Callback = function()
        LoadScript("🎮 Hydroxide Hub", "https://raw.githubusercontent.com/Upbolt/Hydroxide/revision/init.lua")
    end
})

HubsTab:CreateButton({
    Name = "🔥 Owl Hub",
    Callback = function()
        LoadScript("🔥 Owl Hub", "https://raw.githubusercontent.com/CriShoux/OwlHub/master/OwlHub.txt")
    end
})

HubsTab:CreateButton({
    Name = "🌌 Nebula Hub",
    Callback = function()
        LoadScript("🌌 Nebula Hub", "https://raw.githubusercontent.com/Nebula-Softworks/Nebula-Hub/main/Main")
    end
})

HubsTab:CreateButton({
    Name = "🌈 Spectrum Hub",
    Callback = function()
        LoadScript("🌈 Spectrum Hub", "https://raw.githubusercontent.com/SpectrumScripts/Spectrum/main/Main.lua")
    end
})

HubsTab:CreateButton({
    Name = "⭐ Stellar Hub",
    Callback = function()
        LoadScript("⭐ Stellar Hub", "https://raw.githubusercontent.com/StellarScripts/Stellar-Hub/main/Main")
    end
})

HubsTab:CreateButton({
    Name = "🎪 Circus Hub",
    Callback = function()
        LoadScript("🎪 Circus Hub", "https://raw.githubusercontent.com/CircusScripts/CircusHub/main/source")
    end
})

HubsTab:CreateButton({
    Name = "🌙 Eclipse Hub",
    Callback = function()
        LoadScript("🌙 Eclipse Hub", "https://raw.githubusercontent.com/EclipseHub/Eclipse/main/Loader")
    end
})

HubsTab:CreateButton({
    Name = "🔮 Mystic Hub",
    Callback = function()
        LoadScript("🔮 Mystic Hub", "https://raw.githubusercontent.com/MysticScripts/MysticHub/main/Main.lua")
    end
})

HubsTab:CreateButton({
    Name = "⚔️ Gladiator Hub",
    Callback = function()
        LoadScript("⚔️ Gladiator Hub", "https://raw.githubusercontent.com/GladiatorScripts/Gladiator/main/Hub")
    end
})

HubsTab:CreateButton({
    Name = "🎭 Phantom Hub",
    Callback = function()
        LoadScript("🎭 Phantom Hub", "https://raw.githubusercontent.com/PhantomScripts/PhantomHub/main/Main")
    end
})

HubsTab:CreateButton({
    Name = "🌪️ Vortex Hub",
    Callback = function()
        LoadScript("🌪️ Vortex Hub", "https://raw.githubusercontent.com/VortexScripts/VortexHub/main/Source")
    end
})

HubsTab:CreateButton({
    Name = "💎 Diamond Hub",
    Callback = function()
        LoadScript("💎 Diamond Hub", "https://raw.githubusercontent.com/DiamondScripts/DiamondHub/main/Main.lua")
    end
})

HubsTab:CreateButton({
    Name = "🦅 Falcon Hub",
    Callback = function()
        LoadScript("🦅 Falcon Hub", "https://raw.githubusercontent.com/FalconScripts/FalconHub/main/Loader")
    end
})

HubsTab:CreateButton({
    Name = "🌟 Nova Hub",
    Callback = function()
        LoadScript("🌟 Nova Hub", "https://raw.githubusercontent.com/NovaScripts/NovaHub/main/Main")
    end
})

--[[
    ==============================
    НОВАЯ ВКЛАДКА FE СКРИПТЫ
    ==============================
]]--
local FEBasicSection = FEScriptsTab:CreateSection("🎭 ОСНОВНЫЕ FE СКРИПТЫ")

FEScriptsTab:CreateButton({
    Name = "🥊 Fe Punch (R15/R6)",
    Callback = function()
        LoadScript("🥊 Fe Punch", "https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt")
    end
})

FEScriptsTab:CreateButton({
    Name = "🐱 Fe Neko (R6 only)",
    Callback = function()
        LoadScript("🐱 Fe Neko", "https://raw.githubusercontent.com/Gazer-Ha/Neko-v1/main/Extremely%20Broken")
    end
})

FEScriptsTab:CreateButton({
    Name = "⚔️ Fe Ender (R6 only)",
    Callback = function()
        LoadScript("⚔️ Fe Ender", "https://pastebin.com/raw/9BtJhHrp")
    end
})

FEScriptsTab:CreateButton({
    Name = "🌀 Fe Glios (R6 only)",
    Callback = function()
        LoadScript("🌀 Fe Glios", "https://glot.io/snippets/gua2ntmbdm/raw/main.lua")
    end
})

FEScriptsTab:CreateButton({
    Name = "💨 Fe Gale Fighter (R6 only)",
    Callback = function()
        LoadScript("💨 Fe Gale Fighter", "https://pastebin.com/raw/XPGSMEw9")
    end
})

FEScriptsTab:CreateButton({
    Name = "💃 Fe Griddy (R6 only)",
    Callback = function()
        LoadScript("💃 Fe Griddy", "https://raw.githubusercontent.com/MelonsStuff/hub/main/Griddy.txt")
    end
})

FEScriptsTab:CreateButton({
    Name = "👊 Fe KJ (R6 only)",
    Callback = function()
        LoadScript("👊 Fe KJ", "https://pastefy.app/sdAujywd/raw")
    end
})

FEScriptsTab:CreateButton({
    Name = "🔮 Fe Caducus (R6 only)",
    Callback = function()
        LoadScript("🔮 Fe Caducus", "https://pastebin.com/raw/LDL9AyQ4")
    end
})

FEScriptsTab:CreateButton({
    Name = "⚡ Fe Sonic (R6 only)",
    Callback = function()
        LoadScript("⚡ Fe Sonic", "https://pastebin.com/raw/uacVtsWe")
    end
})

FEScriptsTab:CreateButton({
    Name = "😢 Fe Sad Boy (R6 only)",
    Callback = function()
        LoadScript("😢 Fe Sad Boy", "https://pastebin.com/raw/hgPJbwF0")
    end
})

-- Раздел FE Утилиты
local FEUtilitiesSection = FEScriptsTab:CreateSection("🛠️ FE УТИЛИТЫ")

FEScriptsTab:CreateButton({
    Name = "💼 Fe G-Man (R6 only)",
    Callback = function()
        _G.clientsidedeffect = true
        LoadScript("💼 Fe G-Man", "https://raw.githubusercontent.com/randomstring0/Qwerty/refs/heads/main/qwerty18.lua")
    end
})

FEScriptsTab:CreateButton({
    Name = "🚗 Fe Car (R15/R6)",
    Callback = function()
        LoadScript("🚗 Fe Car", "https://raw.githubusercontent.com/AlexCr4sh/FeScripts/main/FeCarScript.lua")
    end
})

FEScriptsTab:CreateButton({
    Name = "🥊 Fe Fighter (R6 only)",
    Callback = function()
        LoadScript("🥊 Fe Fighter", "https://rawscripts.net/raw/Universal-Script-FE-Fighter-inspired-by-Gale-21557")
    end
})

FEScriptsTab:CreateButton({
    Name = "🤗 Fe Hug (All Games)",
    Callback = function()
        LoadScript("🤗 Fe Hug", "https://rawscripts.net/raw/Universal-Script-Hug-Gui-R6-17818")
    end
})

FEScriptsTab:CreateButton({
    Name = "👑 Fe Honored (R6 only)",
    Callback = function()
        LoadScript("👑 Fe Honored", "https://raw.githubusercontent.com/Cortzalno666/NectoVerse-Industries-Data/master/Scripts%20Folder/Honored.lua")
    end
})

FEScriptsTab:CreateButton({
    Name = "👻 Fe Invisible (All Games)",
    Callback = function()
        LoadScript("👻 Fe Invisible", "https://pastebin.com/raw/3Rnd9rHf")
    end
})

FEScriptsTab:CreateButton({
    Name = "🤖 Fe NPC Control (R6 only)",
    Callback = function()
        LoadScript("🤖 Fe NPC Control", "https://raw.githubusercontent.com/randomstring0/Qwerty/refs/heads/main/qwerty13.lua")
    end
})

FEScriptsTab:CreateButton({
    Name = "🌀 Fe Telekinesis V5",
    Callback = function()
        LoadScript("🌀 Fe Telekinesis V5", "https://raw.githubusercontent.com/randomstring0/Qwerty/refs/heads/main/qwerty11.lua")
    end
})

FEScriptsTab:CreateButton({
    Name = "🎨 Fe Tool Draw",
    Callback = function()
        LoadScript("🎨 Fe Tool Draw", "https://raw.githubusercontent.com/Affexter/Programs/refs/heads/main/scripts/tooldrawFE.lua")
    end
})

FEScriptsTab:CreateButton({
    Name = "🧟 Fe Zombie (R6/R15)",
    Callback = function()
        LoadScript("🧟 Fe Zombie", "https://pastefy.app/w7KnPY70/raw")
    end
})

-- Раздел FE Эффекты
local FEEffectsSection = FEScriptsTab:CreateSection("✨ FE ЭФФЕКТЫ")

FEScriptsTab:CreateButton({
    Name = "🕳️ Fe Blackhole",
    Callback = function()
        LoadScript("🕳️ Fe Blackhole", "https://raw.githubusercontent.com/Bac0nHck/Scripts/main/BringFlingPlayers")
    end
})

FEScriptsTab:CreateButton({
    Name = "🌀 Fe Radius Blackhole",
    Callback = function()
        LoadScript("🌀 Fe Radius Blackhole", "https://pastebin.com/raw/RkWYLL5t")
    end
})

FEScriptsTab:CreateButton({
    Name = "💍 Fe Super Ring V4",
    Callback = function()
        LoadScript("💍 Fe Super Ring V4", "https://rawscripts.net/raw/Natural-Disaster-Survival-Super-ring-V4-24296")
    end
})

FEScriptsTab:CreateButton({
    Name = "🔊 Fe Audio Spam",
    Callback = function()
        LoadScript("🔊 Fe Audio Spam", "https://pastebin.com/raw/kmXCTkBt")
    end
})

FEScriptsTab:CreateButton({
    Name = "⚔️ Fe Goner Divine Edge (R6 only)",
    Callback = function()
        LoadScript("⚔️ Fe Goner Divine Edge", "https://pastebin.com/raw/sFf9MeBE")
    end
})

FEScriptsTab:CreateButton({
    Name = "💎 Fe Crystal Dance (R6 only)",
    Callback = function()
        LoadScript("💎 Fe Crystal Dance", "https://pastebin.com/raw/vT1URaRJ")
    end
})

FEScriptsTab:CreateButton({
    Name = "💪 Fe Jerk (R15/R6)",
    Callback = function()
        LoadScript("💪 Fe Jerk", "https://pastefy.app/YZoglOyJ/raw")
    end
})

-- Раздел Genesis FE
local GenesisFESection = FEScriptsTab:CreateSection("🌟 GENESIS FE СКРИПТЫ")

FEScriptsTab:CreateButton({
    Name = "🔨 Fe Ban Hammer",
    Callback = function()
        LoadScript("🔨 Fe Ban Hammer", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Ban%20Hammer")
    end
})

FEScriptsTab:CreateButton({
    Name = "🌊 FE Neptunian V",
    Callback = function()
        LoadScript("🌊 FE Neptunian V", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Neptunian%20V")
    end
})

FEScriptsTab:CreateButton({
    Name = "⚔️ Fe Linked Sword",
    Callback = function()
        LoadScript("⚔️ Fe Linked Sword", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Linked%20Sword")
    end
})

FEScriptsTab:CreateButton({
    Name = "⭐ Fe Star Glicher",
    Callback = function()
        LoadScript("⭐ Fe Star Glicher", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Star%20Glitcher")
    end
})

FEScriptsTab:CreateButton({
    Name = "🔫 FE AK-47 (Da Hood)",
    Callback = function()
        LoadScript("🔫 FE AK-47", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/AK-47")
    end
})

FEScriptsTab:CreateButton({
    Name = "💎 Fe Krystal Dance",
    Callback = function()
        LoadScript("💎 Fe Krystal Dance", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Krystal%20Dance")
    end
})

FEScriptsTab:CreateButton({
    Name = "👮 Fe Good Cop Bad Cop",
    Callback = function()
        LoadScript("👮 Fe Good Cop Bad Cop", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Good%20Cop%20Bad%20Cop")
    end
})

FEScriptsTab:CreateButton({
    Name = "🌪️ Fe Gale Fighter",
    Callback = function()
        LoadScript("🌪️ Fe Gale Fighter", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Gale%20Fighter")
    end
})
