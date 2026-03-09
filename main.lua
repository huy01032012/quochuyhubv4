repeat task.wait() until game:IsLoaded()

local player = game.Players.LocalPlayer
repeat task.wait() until player.Character

local function char()
	return player.Character or player.CharacterAdded:Wait()
end

-- GUI
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()

local Window = OrionLib:MakeWindow({
	Name = "QuocHuyHubV4 | Blox Fruits",
	HidePremium = false,
	SaveConfig = true,
	ConfigFolder = "QuocHuyHubV4"
})

-- MAIN
local Main = Window:MakeTab({
	Name = "Main",
	Icon = "rbxassetid://4483345998"
})

Main:AddButton({
	Name = "Rejoin",
	Callback = function()
		game:GetService("TeleportService"):Teleport(game.PlaceId,player)
	end
})

Main:AddButton({
	Name = "Server Hop",
	Callback = function()
		game:GetService("TeleportService"):Teleport(game.PlaceId)
	end
})

-- FARM
local Farm = Window:MakeTab({
	Name = "Farm",
	Icon = "rbxassetid://4483345998"
})

Farm:AddToggle({
	Name = "Auto Farm NPC",
	Default = false,
	Callback = function(v)

		_G.AutoFarm = v

		task.spawn(function()

			while _G.AutoFarm do
				task.wait()

				for _,enemy in pairs(workspace.Enemies:GetChildren()) do
					if enemy:FindFirstChild("HumanoidRootPart")
					and enemy:FindFirstChild("Humanoid")
					and enemy.Humanoid.Health > 0 then

						char().HumanoidRootPart.CFrame =
						enemy.HumanoidRootPart.CFrame * CFrame.new(0,0,3)

					end
				end

			end

		end)

	end
})

Farm:AddToggle({
	Name = "Auto Chest",
	Default = false,
	Callback = function(v)

		_G.AutoChest = v

		task.spawn(function()

			while _G.AutoChest do
				task.wait(1)

				for _,v in pairs(workspace:GetDescendants()) do
					if v.Name == "Chest1" or v.Name == "Chest2" then
						char().HumanoidRootPart.CFrame = v.CFrame
					end
				end

			end

		end)

	end
})

-- FRUIT
local Fruit = Window:MakeTab({
	Name = "Fruit",
	Icon = "rbxassetid://4483345998"
})

Fruit:AddButton({
	Name = "Fruit Sniper",
	Callback = function()

		for _,v in pairs(workspace:GetChildren()) do
			if string.find(v.Name,"Fruit") then
				char().HumanoidRootPart.CFrame = v.CFrame
			end
		end

	end
})

-- PLAYER
local PlayerTab = Window:MakeTab({
	Name = "Player",
	Icon = "rbxassetid://4483345998"
})

PlayerTab:AddSlider({
	Name = "WalkSpeed",
	Min = 16,
	Max = 200,
	Default = 16,
	Increment = 1,
	Callback = function(v)
		char().Humanoid.WalkSpeed = v
	end
})

PlayerTab:AddSlider({
	Name = "JumpPower",
	Min = 50,
	Max = 200,
	Default = 50,
	Increment = 1,
	Callback = function(v)
		char().Humanoid.JumpPower = v
	end
})

-- TELEPORT
local Teleport = Window:MakeTab({
	Name = "Teleport",
	Icon = "rbxassetid://4483345998"
})

Teleport:AddButton({
	Name = "Jungle",
	Callback = function()
		char().HumanoidRootPart.CFrame = CFrame.new(-1600,36,150)
	end
})

Teleport:AddButton({
	Name = "Desert",
	Callback = function()
		char().HumanoidRootPart.CFrame = CFrame.new(900,6,4300)
	end
})

Teleport:AddButton({
	Name = "Marine",
	Callback = function()
		char().HumanoidRootPart.CFrame = CFrame.new(-2600,6,2050)
	end
})

OrionLib:Init()
