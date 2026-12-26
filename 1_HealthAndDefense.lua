local tool = script.Parent
local lastHealth = nil

tool.Equipped:Connect(function()
	local character = tool.Parent
	local humanoid = character:FindFirstChild("Humanoid")
	
	if humanoid then
		local currentBaseHP = humanoid.MaxHealth
		if currentBaseHP < 100 then
			currentBaseHP = 100
		end
		
		humanoid.MaxHealth = currentBaseHP * 40000
		humanoid.Health = humanoid.MaxHealth
		lastHealth = humanoid.Health
		
		humanoid.HealthChanged:Connect(function(newHealth)
			if lastHealth and newHealth < lastHealth then
				local damageTaken = lastHealth - newHealth
				local actualDamage = damageTaken * 0.01
				lastHealth = lastHealth - actualDamage
				humanoid.Health = lastHealth
			else
				lastHealth = newHealth
			end
		end)
	end
end)
