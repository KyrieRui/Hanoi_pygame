local Players = game:GetService("Players")

local checkpoint = script.Parent

checkpoint.Touched:Connect(function(hit)
	local player = Players:GetPlayerFromCharacter(hit.Parent)
	if player == nil then
		return
	end

	player.RespawnLocation = checkpoint

	local stage = player.leaderstats.Stage
	if stage.Value < 2 then
		stage.Value = 2
	end
end)
