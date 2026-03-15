-- variables
local players = game.Players
local player = players.LocalPlayer
local mouse = player:GetMouse()

-- library
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()
local Options = Fluent.Options


-- code
local Window = Fluent:CreateWindow({
	Title = "Get tall for brainrots",
	SubTitle = "V 1.0.0",
	TabWidth = 160,
	Size = UDim2.fromOffset(580, 460),
	Acrylic = true, -- The blur may be detectable, setting this to false disables blur entirely
	Theme = "Dark",
	MinimizeKey = Enum.KeyCode.Insert -- Used when theres no MinimizeKeybind
})

AutoFarmTab = Window:AddTab({ Title = "AutoFarm", Icon = "" })









SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)

-- You can add indexes of elements the save manager should ignore
SaveManager:SetIgnoreIndexes({})

-- use case for doing it this way:
-- a script hub could have themes in a global folder
-- and game configs in a separate folder per game
InterfaceManager:SetFolder("GetTallForBrainrots")
SaveManager:SetFolder("GetTallForBrainrots/Brainrot")

local settingsTab = Window:AddTab({ Title = "Settings", Icon = "rbxassetid://9753762469" })
InterfaceManager:BuildInterfaceSection(settingsTab)
SaveManager:BuildConfigSection(settingsTab)


Window:SelectTab(1)

Fluent:Notify({
	Title = "Get tall for brainrot script",
	Content = "The gui has been loaded.",
	Duration = 5
})

-- You can use the SaveManager:LoadAutoloadConfig() to load a config
-- which has been marked to be one that auto loads!
SaveManager:LoadAutoloadConfig()
