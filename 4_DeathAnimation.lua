local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")
local TweenService = game:GetService("TweenService")

humanoid.BreakJointsOnDeath = false

humanoid.Died:Connect(function()
	local deathPos = root.Position
	root.Anchored = true

	for _, item in ipairs(character:GetChildren()) do
		if item:IsA("Tool") then
			item.Parent = workspace
		end
	end

	root.CFrame = root.CFrame * CFrame.Angles(math.rad(35), 0, 0)
	local head = character:FindFirstChild("Head")
	if head and head:FindFirstChild("Neck") then
		head.Neck.C0 = head.Neck.C0 * CFrame.Angles(math.rad(50), 0, 0)
	end
	
	task.wait(2.5)

	for _, part in ipairs(character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Transparency = 1
		end
	end

	local cyanStar = Instance.new("Part", workspace)
	cyanStar.Shape = Enum.PartType.Ball
	cyanStar.Size = Vector3.new(60, 60, 60)
	cyanStar.Position = deathPos + Vector3.new(0, 50, 0)
	cyanStar.Anchored = true
	cyanStar.CanCollide = false
	cyanStar.Material = Enum.Material.Neon
	cyanStar.Color = Color3.fromRGB(0, 255, 255)
	task.wait(1.5)

	cyanStar.Color = Color3.fromRGB(0, 0, 0)
	cyanStar.Material = Enum.Material.SmoothPlastic
	TweenService:Create(cyanStar, TweenInfo.new(1), {
		Position = deathPos + Vector3.new(0, 220, 0),
		Size = Vector3.new(100, 100, 100)
	}):Play()
	task.wait(1)

	local deathBeam = Instance.new("Part", workspace)
	deathBeam.Shape = Enum.PartType.Cylinder
	deathBeam.Size = Vector3.new(300, 80, 80)
	deathBeam.CFrame = CFrame.new(deathPos + Vector3.new(0, 75, 0)) * CFrame.Angles(0, 0, math.rad(90))
	deathBeam.Anchored = true
	deathBeam.CanCollide = false
	deathBeam.Material = Enum.Material.Neon
	deathBeam.Color = Color3.fromRGB(0, 200, 255)
	deathBeam.Transparency = 0.2

	local baseAtk = math.max(character:GetAttribute("BaseAttack") or 1, 1)
	local damagePerSecond = baseAtk * 1000000

	for sec = 1, 10 do
		local offset = Vector3.new(math.random(-120, 120), 100, math.random(-120, 120))
		local lightning = Instance.new("Part", workspace)
		lightning.Size = Vector3.new(6, 250, 6)
		lightning.Position = deathPos + offset
		lightning.Anchored = true
		lightning.CanCollide = false
		lightning.Material = Enum.Material.Neon
		lightning.Color = Color3.fromRGB(180, 255, 255)
		game.Debris:AddItem(lightning, 0.25)

		local parts = workspace:GetPartBoundsInRadius(deathPos, 150)
		local hitList = {}
		for _, p in ipairs(parts) do
			local hum = p.Parent and p.Parent:FindFirstChild("Humanoid")
			if hum and p.Parent ~= character and not hitList[hum] then
				hitList[hum] = true
				hum:TakeDamage(damagePerSecond)
			end
		end
		task.wait(1)
	end

	deathBeam:Destroy()
	cyanStar:Destroy()
end)
