-- U CAN USE TS IN UR ROBLOX GAME --
-- Mobile Support Added

local NeverLose = loadstring(game:HttpGet("https://raw.githubusercontent.com/4lpaca-pin/NeverLose/refs/heads/main/source.luau"))() --require(script:WaitForChild('ModuleScript'));

local Notification = NeverLose:CreateNotification();
local Logging = NeverLose:CreateLogger();
local Indicator = NeverLose:CreateIndicator();

-- Check if mobile
local isMobile = game:GetService("UserInputService").TouchEnabled

local window = NeverLose:CreateWindow({
	Logo = {
		Name = "kn4ght hub",
		Icon = "⚔️",
		Color = Color3.fromRGB(180, 50, 255)
	},
	Name = "kn4ght hub",
	Content = "Rivals | CS2",
	Size = isMobile and NeverLose.Scales.Mobile or NeverLose.Scales.Default,
	ConfigFolder = "kn4ghtHubConfigs",
	Enable3DRenderer = false,
	Keybind = isMobile and "None" or "Insert"
});

local Watermark = window:Watermark();

local HC = Indicator.new({
	Name = "HC",
	Icon = 'crosshairs',
	Color = 'Red',
})

window:AddTabLabel('AIMBOT')

local ping = Watermark:AddBlock("chart-four-vertical-bars" , "0MS");
local fps = Watermark:AddBlock("cpu", "0 FPS");
local UITogg = Watermark:AddBlock("cube-vertexes" , "kn4ght hub");

-- Mobile friendly toggle
UITogg:Input(function()
	window:ToggleInterface();
end);

task.spawn(function()
	while true do task.wait(1)
		ping:SetText(tostring(math.random(30,90))..'MS')
		fps:SetText(tostring(math.random(60,240))..' FPS')
	end
end)

-- ====================== TABS ======================
local Rage = window:AddTab({
	Icon = 'crosshairs',
	Name = "Rage",
})

local Legit = window:AddTab({
	Icon = 'mouse-scrollwheel',
	Name = "Legit"
})

local Visuals = window:AddTab({
    Icon = 'palette',
    Name = "Visuals"
})

local Misc = window:AddTab({
    Icon = 'settings',
    Name = "Misc"
})

local ComingSoon = window:AddTab({
    Icon = 'clock',
    Name = "Coming Soon"
})

-- ====================== RAGE TAB - MAIN ======================
local Raging = Rage:AddSection({
	Name = "MAIN"
})

Raging:AddLabel('⚔️ kn4ght Rage',true)

local EnabledRage = Raging:AddLabel('Enabled')
local SlientAim = Raging:AddLabel('Silent Aim')

EnabledRage:ToolTip("Dynamically adjusts grenade throw angles to counteract\nmovement velocity, allowing precise straight-line throws\neven while strafing")
EnabledRage:AddToggle({
	Default = false,
	Callback = print;
	Flag = "Ragebot",
})

EnabledRage:AddOption():AddLabel("Force Shoot"):AddToggle({
	Default = false,
	Callback = print,
	Flag = "FS"
})

SlientAim:AddToggle({
	Default = false,
	Callback = print,
	Flag = "SLIENTAIM",
})

local opt = SlientAim:AddOption();
opt:AddLabel('Perfect Silent-Aim'):AddToggle({
	Default = false,
	Callback = print,
	Flag = "HideShot",
})

opt:AddLabel('Perfect Silent-Aim'):AddToggle({
	Default = false,
	Callback = print,
	Flag = "HideShot2",
})

Raging:AddLabel('Automatic Fire'):AddToggle({
	Default = false,
	Flag = "AutoFire",
})

Raging:AddLabel('Aim Through Walls'):AddToggle({
	Default = false,
	Flag = "AWALLS",
})

Raging:AddLabel('Field of View'):AddSlider({
	Min = 0,
	Max = 2600,
	Rounding = 1,
	Default = 100,
	Type = "Lv",
	Size = 100,
	Callback = print,
	Flag = "fov",
})

-- ====================== SELECTION ======================
local Selection = Rage:AddSection({
	Name = "SELECTION",
	Position = 'left'
})

Selection:AddLabel("Target"):AddDropdown({
	Default = 'Hightest Damage',
	Values = {
		'Hightest Damage',
		'Automatic',
		'Lowest Damage'
	},
	Callback = print,
	Flag = "target_box",
})

Selection:AddLabel('Hitboxes'):AddDropdown({
	Default = {'Head'},
	Multi = true,
	Values = {
		'Head',
		'Body',
		'Arms',
		'Legs'
	},
	Flag = "hitboxes",
	Callback = print
})

local Multipoint = Selection:AddLabel('Multipoint')

Multipoint:AddOption():AddLabel('Multipoint'):AddSlider({
	Min = 0,
	Max = 100,
	Default = 75,
	Flag = "multipoint",
	Callback = print
})

Multipoint:AddDropdown({
	Default = {'Head'},
	Multi = true,
	Values = {
		'Head',
		'Body',
		'Arms',
		'Legs'
	},
	Flag = "hitboxmuklti",
	Callback = print
})

local hc = Selection:AddLabel('Hit Chance')

hc:AddSlider({
	Min = 0,
	Max = 100,
	Type = "%",
	Nums = {
		[0] = 'Auto',
	},
	Flag = "hc",
	Size = 95,
	Default = 50,
})

hc:AddOption():AddLabel('Something'):AddToggle({
	Default = false
})

local md = Selection:AddLabel('Min Damage')

md:AddSlider({
	Min = 0,
	Max = 100,
	Nums = {
		[0] = 'Auto',
	},
	Flag = "md",
	Size = 95,
	Default = 15,
})

md:AddOption():AddLabel('Something'):AddToggle({
	Default = false
})

local qs = Selection:AddLabel('Quick Stop')

qs:AddToggle({
	Default = false,
	Flag = "astop",
	Callback = print
})

qs:AddOption():AddLabel('Auto Stop'):AddDropdown({
	Default = {'Early'},
	Multi = true,
	Flag = "astop_module",
	Values = {'Early','In Air','Between Shot' , 'Force Accurate'},
	Callback = print
})

Selection:AddLabel('Quick Scope'):AddToggle({
	Default = false,
	Flag = "ascope",
	Callback = print
})

-- ====================== OTHER ======================
local Other = Rage:AddSection({
	Name = "OTHER",
	Position = 'right'
})

Other:AddLabel('History'):AddDropdown({
	Default = 'High',
	Values = {'Minimum','Low','High','Maximum'},
	Flag = "backtrack",
	Callback = print
})

Other:AddLabel('Delay Shot'):AddToggle({
	Default = false,
	Flag = "delayshoot",
	Callback = print
})

Other:AddLabel('Remove Recoil'):AddToggle({
	Default = false,
	Flag = "removerecoil",
	Callback = print
})

Other:AddLabel('Remove Spread'):AddToggle({
	Default = false,
	Flag = "removespread",
	Callback = print
})

Other:AddLabel('Duck Peek Assist'):AddToggle({
	Default = false,
	Callback = print
})

local qpa = Other:AddLabel('Quick Peek Assist');
qpa:AddToggle({
	Default = false,
	Flag = "qpa",
	Callback = print
})

qpa:AddOption():AddLabel('Something tung tung')

Other:AddLabel('Double Tap'):AddToggle({
	Default = false,
	Callback = print,
	Flag = "dt",
})

-- ====================== ANTI-AIM ======================
local AntiAim = Rage:AddSection({
	Name = "ANTI-AIM",
	Position = 'right'
})

local aa_enable = AntiAim:AddLabel('Enabled');
aa_enable:AddToggle({
	Default = false,
	Flag = "aa",
	Callback = print
})

aa_enable:AddOption():AddLabel('Resolvers tung tung'):AddToggle({
	Default = false,
	Callback = print
})

AntiAim:AddLabel('Pitch'):AddDropdown({
	Default = 'Down',
	Flag = "pitch",
	Values = {'Down','Center','Up','Fake Up','Fake Down'}
})

AntiAim:AddLabel('Yaw'):AddDropdown({
	Default = 'Backwards',
	Flag = "yaw",
	Values = {'Backwards','Left','Right','Forwards'}
})

AntiAim:AddLabel('Freestanding'):AddToggle({
	Default = false,
	Flag = "freestand",
	Callback = print
})

AntiAim:AddLabel('Mouse Override'):AddToggle({
	Default = false,
	Flag = "mouse_override",
	Callback = print
})

-- ====================== FEATURE 1: WALLBANG CONTROLLER (SIMPLIFIED) ======================
local RageFeatures = Rage:AddSection({
	Name = "RAGE FEATURES",
	Position = 'left'
})

-- Wallbang Controller Toggle (Simplified for mobile)
local wallbangEnabled = false

RageFeatures:AddLabel('Wallbang Controller'):AddToggle({
    Default = false,
    Flag = "wallbang_enabled",
    Callback = function(enabled)
        if enabled then
            -- Simple wallbang implementation
            pcall(function()
                local Players = game:GetService("Players")
                local RunService = game:GetService("RunService")
                local LocalPlayer = Players.LocalPlayer
                
                -- Store original functions
                local oldShoot = nil
                
                -- Find and override gun shooting
                for _, child in ipairs(LocalPlayer.PlayerScripts:GetDescendants()) do
                    if child:IsA("ModuleScript") and child.Name == "Gun" then
                        local gunModule = require(child)
                        if gunModule and gunModule.StartShooting then
                            oldShoot = gunModule.StartShooting
                            gunModule.StartShooting = function(...)
                                -- Modify shooting parameters for wallbang
                                local args = {...}
                                -- Add wallbang logic here
                                return oldShoot(unpack(args))
                            end
                        end
                    end
                end
            end)
            
            wallbangEnabled = true
            
            Notification.new({
                Title = "Wallbang Controller",
                Content = "Wallbang controller enabled!",
                Duration = 3,
            })
        else
            wallbangEnabled = false
            Notification.new({
                Title = "Wallbang Controller",
                Content = "Wallbang controller disabled!",
                Duration = 3,
            })
        end
    end
})

-- Wallbang Settings
RageFeatures:AddLabel('Wallbang Mode'):AddDropdown({
    Default = 'Default',
    Values = {'Default', 'Aggressive', 'Stealth'},
    Flag = "wallbang_mode",
    Callback = function(mode)
        print("Wallbang mode changed to: " .. mode)
    end
})

-- ====================== FEATURE 2: FAST FIRE & MELEE (SIMPLIFIED) ======================
local FastFireSection = Rage:AddSection({
    Name = "FAST FIRE",
    Position = 'right'
})

-- Store original items
local originalItems = {}
local isFastFireEnabled = false

-- Fast Fire/Melee Toggle
FastFireSection:AddLabel('Fast Fire & Melee'):AddToggle({
    Default = false,
    Flag = "fastfire_enabled",
    Callback = function(enabled)
        if enabled then
            pcall(function()
                -- Check if Rivals game
                if game.GameId == 6035872082 then
                    local Storage = game:GetService("ReplicatedStorage")
                    local Items = require(Storage.Modules.ItemLibrary).Items
                    
                    -- Fast Fire
                    for name, data in pairs(Items) do
                        if typeof(data) == "table" then
                            -- Store originals
                            if not originalItems[name] then
                                originalItems[name] = {
                                    ShootSpread = data.ShootSpread,
                                    ShootAccuracy = data.ShootAccuracy,
                                    ShootRecoil = data.ShootRecoil,
                                    ShootCooldown = data.ShootCooldown,
                                    ShootBurstCooldown = data.ShootBurstCooldown,
                                    AttackCooldown = data.AttackCooldown,
                                    SwingCooldown = data.SwingCooldown,
                                    MeleeCooldown = data.MeleeCooldown,
                                }
                            end
                            
                            -- Modify values
                            if data.ShootSpread then data.ShootSpread = 0 end
                            if data.ShootAccuracy then data.ShootAccuracy = 0 end
                            if data.ShootRecoil then data.ShootRecoil = 0 end
                            if data.ShootCooldown then data.ShootCooldown = 0.001 end
                            if data.ShootBurstCooldown then data.ShootBurstCooldown = 0.001 end
                            if data.AttackCooldown then data.AttackCooldown = 0.001 end
                            if data.SwingCooldown then data.SwingCooldown = 0.001 end
                            if data.MeleeCooldown then data.MeleeCooldown = 0.001 end
                        end
                    end
                    
                    isFastFireEnabled = true
                    
                    Notification.new({
                        Title = "Fast Fire",
                        Content = "Fast Fire & Melee enabled!",
                        Duration = 3,
                    })
                else
                    Notification.new({
                        Title = "Error",
                        Content = "Only works in Rivals!",
                        Duration = 3,
                    })
                end
            end)
        else
            -- Restore originals
            if game.GameId == 6035872082 and isFastFireEnabled then
                pcall(function()
                    local Storage = game:GetService("ReplicatedStorage")
                    local Items = require(Storage.Modules.ItemLibrary).Items
                    
                    for name, data in pairs(Items) do
                        if typeof(data) == "table" and originalItems[name] then
                            local orig = originalItems[name]
                            if orig.ShootSpread ~= nil then data.ShootSpread = orig.ShootSpread end
                            if orig.ShootAccuracy ~= nil then data.ShootAccuracy = orig.ShootAccuracy end
                            if orig.ShootRecoil ~= nil then data.ShootRecoil = orig.ShootRecoil end
                            if orig.ShootCooldown ~= nil then data.ShootCooldown = orig.ShootCooldown end
                            if orig.ShootBurstCooldown ~= nil then data.ShootBurstCooldown = orig.ShootBurstCooldown end
                            if orig.AttackCooldown ~= nil then data.AttackCooldown = orig.AttackCooldown end
                            if orig.SwingCooldown ~= nil then data.SwingCooldown = orig.SwingCooldown end
                            if orig.MeleeCooldown ~= nil then data.MeleeCooldown = orig.MeleeCooldown end
                        end
                    end
                end)
                
                isFastFireEnabled = false
                
                Notification.new({
                    Title = "Fast Fire",
                    Content = "Fast Fire & Melee disabled!",
                    Duration = 3,
                })
            end
        end
    end
})

-- Fast Fire Settings
FastFireSection:AddLabel('Fire Rate'):AddSlider({
    Min = 0.001,
    Max = 1,
    Default = 0.001,
    Flag = "fire_rate",
    Callback = function(value)
        if isFastFireEnabled then
            pcall(function()
                local Storage = game:GetService("ReplicatedStorage")
                local Items = require(Storage.Modules.ItemLibrary).Items
                
                for name, data in pairs(Items) do
                    if typeof(data) == "table" then
                        if data.ShootCooldown then data.ShootCooldown = value end
                        if data.ShootBurstCooldown then data.ShootBurstCooldown = value end
                        if data.AttackCooldown then data.AttackCooldown = value end
                        if data.SwingCooldown then data.SwingCooldown = value end
                        if data.MeleeCooldown then data.MeleeCooldown = value end
                    end
                end
            end)
        end
    end
})

FastFireSection:AddLabel('No Spread'):AddToggle({
    Default = true,
    Flag = "no_spread",
    Callback = function(enabled)
        if isFastFireEnabled then
            pcall(function()
                local Storage = game:GetService("ReplicatedStorage")
                local Items = require(Storage.Modules.ItemLibrary).Items
                
                for name, data in pairs(Items) do
                    if typeof(data) == "table" then
                        if data.ShootSpread then 
                            data.ShootSpread = enabled and 0 or (originalItems[name] and originalItems[name].ShootSpread or 0)
                        end
                        if data.ShootAccuracy then 
                            data.ShootAccuracy = enabled and 0 or (originalItems[name] and originalItems[name].ShootAccuracy or 0)
                        end
                        if data.ShootRecoil then 
                            data.ShootRecoil = enabled and 0 or (originalItems[name] and originalItems[name].ShootRecoil or 0)
                        end
                    end
                end
            end)
        end
    end
})

-- ====================== MENU CONFIGURATION ======================
window.UserSettings:AddLabel("Menu Keybind"):AddKeybind({
	Default = isMobile and "None" or "Insert",
	Callback = function(v)
		window.Keybind = v;
		Logging.new("ps4-touchpad",'Changed ui keybind to '..tostring(v),5)
	end,
})

window.UserSettings:AddLabel('Menu Scale'):AddDropdown({
	Default = isMobile and "Mobile" or "Default",
	Values = {"Default",'Large','Mobile','Small'},
	Callback = function(v)
		window:SetSize(NeverLose.Scales[v]);
		Logging.new("crop",'Changed ui size to '..tostring(v),5)
	end,
})

window.UserSettings:AddLabel('3D Menu'):AddToggle({
	Default = false,
	Callback = function(v)
		window:Set3DRender(v);
	end,
})

window.UserSettings:AddButton({
	Icon = 'discord',
	Name = 'Discord',
	Callback = function()
		setclipboard("https://discord.gg/dMuenjFP5v")
		print('invite')
		Logging.new("discord",'Copied discord invite link',5)
		Notification.new({
			Title = "Discord",
			Content = "Discord link copied to clipboard!",
			Duration = 3,
		})
	end,
})

-- ====================== COMING SOON TAB ======================
local FutureFeatures = ComingSoon:AddSection({
    Name = "UPCOMING FEATURES"
})

FutureFeatures:AddLabel("🚀 More Features Coming Soon!")
FutureFeatures:AddLabel("━━━━━━━━━━━━━━━━━━━━━━━")

local features = {
    {icon = "🎯", name = "Aimbot Improvements"},
    {icon = "👁️", name = "Advanced ESP"},
    {icon = "💀", name = "Triggerbot"},
    {icon = "🏃", name = "Movement Recorder"},
    {icon = "🎨", name = "Custom Skins"},
    {icon = "📊", name = "Stats Tracker"},
    {icon = "🤖", name = "Auto Play"},
    {icon = "🔮", name = "Prediction System"},
    {icon = "⚡", name = "Speed Hack"},
    {icon = "🛡️", name = "Anti-Ban Protection"},
}

for _, feature in ipairs(features) do
    FutureFeatures:AddLabel(feature.icon .. " " .. feature.name .. " (Soon)")
end

FutureFeatures:AddLabel("━━━━━━━━━━━━━━━━━━━━━━━")
FutureFeatures:AddLabel("💪 Stay tuned for updates!")
FutureFeatures:AddLabel("📅 Estimated: Q4 2024")

FutureFeatures:AddButton({
    Icon = 'discord',
    Name = '💬 Join Discord Community',
    Callback = function()
        setclipboard("https://discord.gg/dMuenjFP5v")
        Notification.new({
            Title = "Discord",
            Content = "Discord link copied! Join for updates!",
            Duration = 5,
        })
    end
})

-- ====================== INITIALIZATION ======================
Notification.new({
	Title = "Notification",
	Content = "This is Neverlose Notification",
	Duration = 5,
})

task.wait(1)
Notification.new({
	Title = "kn4ght hub",
	Content = "⚔️ Welcome to kn4ght hub!",
	Duration = 7,
})

Logging.new("crosshairs",'Hit thatguy in the neck for 100 damage',15)
task.wait(2)
Logging.new("crosshairs-slash",'Missed shot due to prediction error & YOUR NN',15)

HC:SetRender(true);

while true do task.wait(3)
	Watermark:SetRender(true);
	
	HC:SetColor('Red')
	HC:SetText("FL")
	task.wait(3);
	Watermark:SetRender(false);
	HC:SetColor('Green');
	HC:SetText("AUTO")
	task.wait(3)
	Watermark:SetRender(true);
	HC:SetColor('White')
	HC:SetText("HC")
	task.wait(1)
	Watermark:SetRender(false);
	HC:SetRender(false);
	task.wait(1)
	HC:SetRender(true);
end