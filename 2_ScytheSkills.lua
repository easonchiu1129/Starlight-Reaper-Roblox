local tool = script.Parent
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local function getBaseAttack(character)
	local baseAtk = character:GetAttribute("BaseAttack") or 1
	if baseAtk < 1 then
		baseAtk = 1
	end
	return baseAtk
end

local function unleashAttack(multiplier, size, color, isSpin)
	local character = tool.Parent
	if not character or not character:FindFirstChild("HumanoidRootPart") then return end
	local root = character.HumanoidRootPart

	local finalDamage = getBaseAttack(character) * multiplier

	local effect = Instance.new("Part", workspace)
	effect.Shape = Enum.PartType.Ball
	effect.Size = Vector3.new(2, 2, 2)
	effect.CFrame = root.CFrame
	effect.Anchored = true
	effect.CanCollide = false
	effect.Material = Enum.Material.Neon
	effect.Color = color
	effect.Transparency = 0.3

	TweenService:Create(effect, TweenInfo.new(0.5), {
		Size = Vector3.new(size, size, size),
		Transparency = 1
	}):Play()
	game.Debris:AddItem(effect, 0.5)

	if isSpin then
		for i = 1, 12 do
			root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(30), 0)
			task.wait(0.02)
		end
	end

	local parts = workspace:GetPartBoundsInRadius(root.Position, size / 2)
	local hitHumanoids = {}
	for _, part in ipairs(parts) do
		local hum = part.Parent and part.Parent:FindFirstChild("Humanoid")
		if hum and part.Parent ~= character and not hitHumanoids[hum] then
			hitHumanoids[hum] = true
			hum:TakeDamage(finalDamage)
		end
	end
end

tool.Activated:Connect(function()
	unleashAttack(600000, 15, Color3.fromRGB(255, 255, 255), false)
end)

UserInputService.InputBegan:Connect(function(input, isTyping)
	if isTyping or tool.Parent.Name == "Backpack" then return end
	
	if input.KeyCode == Enum.KeyCode.X then
		unleashAttack(2000000, 30, Color3.fromRGB(0, 255, 255), true)
	elseif input.KeyCode == Enum.KeyCode.C then
		unleashAttack(5000000, 60, Color3.fromRGB(130, 80, 255), false)
	end
end)
