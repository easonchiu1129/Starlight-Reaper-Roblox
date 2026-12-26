local character = script.Parent
local root = character:WaitForChild("HumanoidRootPart")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

Lighting.ClockTime = 0
Lighting.Brightness = 0.5
Lighting.OutdoorAmbient = Color3.fromRGB(40, 50, 90)

if not Lighting:FindFirstChild("StarlightSky") then
	local sky = Instance.new("Sky", Lighting)
	sky.Name = "StarlightSky"
	sky.SkyboxBk = "rbxassetid://159454299"
	sky.SkyboxDn = "rbxassetid://159454296"
	sky.SkyboxFt = "rbxassetid://159454293"
	sky.SkyboxLf = "rbxassetid://159454286"
	sky.SkyboxRt = "rbxassetid://159454300"
	sky.SkyboxUp = "rbxassetid://159454288"
end

local magicCircle = Instance.new("Part", workspace)
magicCircle.Shape = Enum.PartType.Cylinder
magicCircle.Size = Vector3.new(1, 180, 180)
magicCircle.CFrame = CFrame.new(root.Position - Vector3.new(0, 75, 0)) * CFrame.Angles(0, 0, math.rad(90))
magicCircle.Anchored = true
magicCircle.CanCollide = false
magicCircle.Material = Enum.Material.Neon
magicCircle.Color = Color3.fromRGB(255, 255, 255)

local blackHole = Instance.new("Part", workspace)
blackHole.Shape = Enum.PartType.Ball
blackHole.Size = Vector3.new(90, 90, 90)
blackHole.Position = root.Position + Vector3.new(0, 220, 0)
blackHole.Anchored = true
blackHole.CanCollide = false
blackHole.Material = Enum.Material.SmoothPlastic
blackHole.Color = Color3.fromRGB(0, 0, 0)

local beam = Instance.new("Part", workspace)
beam.Shape = Enum.PartType.Cylinder
beam.Size = Vector3.new(300, 65, 65)
beam.CFrame = CFrame.new(root.Position + Vector3.new(0, 75, 0)) * CFrame.Angles(0, 0, math.rad(90))
beam.Anchored = true
beam.CanCollide = false
beam.Material = Enum.Material.Neon
beam.Color = Color3.fromRGB(255, 255, 255)
beam.Transparency = 0.2

task.wait(2.5)
TweenService:Create(beam, TweenInfo.new(1), {Transparency = 1}):Play()
TweenService:Create(magicCircle, TweenInfo.new(1), {Transparency = 1}):Play()
TweenService:Create(blackHole, TweenInfo.new(1), {Size = Vector3.new(0.1, 0.1, 0.1)}):Play()
game.Debris:AddItem(beam, 1)
game.Debris:AddItem(magicCircle, 1)
game.Debris:AddItem(blackHole, 1)
