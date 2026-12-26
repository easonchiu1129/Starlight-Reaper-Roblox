local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")

local GAMEPASS_ID = 0
local TITAN_SCALE = 30

local function transformToStarlightReaper(character)
	local humanoid = character:WaitForChild("Humanoid")
	
	character:ScaleTo(TITAN_SCALE)
	
	for _, part in ipairs(character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Color = Color3.fromRGB(10, 15, 35)
			part.Material = Enum.Material.Neon
			local sparkles = Instance.new("Sparkles", part)
			sparkles.SparkleColor = Color3.fromRGB(100, 200, 255)
		end
	end

	local head = character:FindFirstChild("Head")
	if head then
		for _, side in ipairs({-1, 1}) do
			local eye = Instance.new("Part", character)
			eye.Name = "ReaperEye"
			eye.Size = Vector3.new(0.3 * TITAN_SCALE, 0.2 * TITAN_SCALE, 0.2 * TITAN_SCALE)
			eye.Material = Enum.Material.Neon
			eye.Color = Color3.fromRGB(180, 255, 255)
			eye.CanCollide = false
			eye.CFrame = head.CFrame * CFrame.new(side * 0.25 * TITAN_SCALE, 0.1 * TITAN_SCALE, -0.5 * TITAN_SCALE)
			
			local weld = Instance.new("WeldConstraint", eye)
			weld.Part0 = head
			weld.Part1 = eye
		end
	end

	local torso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
	if torso then
		local halo = Instance.new("Part", character)
		halo.Name = "GalaxyHalo"
		halo.Shape = Enum.PartType.Cylinder
		halo.Size = Vector3.new(0.2 * TITAN_SCALE, 6 * TITAN_SCALE, 6 * TITAN_SCALE)
		halo.Material = Enum.Material.Neon
		halo.Color = Color3.fromRGB(0, 180, 255)
		halo.Transparency = 0.4
		halo.CanCollide = false
		halo.CFrame = torso.CFrame * CFrame.new(0, 0.5 * TITAN_SCALE, 1.2 * TITAN_SCALE) * CFrame.Angles(0, math.rad(90), 0)
		
		local weld = Instance.new("WeldConstraint", halo)
		weld.Part0 = torso
		weld.Part1 = halo
	end
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		task.wait(0.5)
		local hasPass = false
		
		if GAMEPASS_ID == 0 then
			hasPass = true
		else
			pcall(function()
				hasPass = MarketplaceService:UserOwnsGamePassAsync(player.UserId, GAMEPASS_ID)
			end)
		end
		
		if hasPass then
			transformToStarlightReaper(character)
		end
	end)
end)
