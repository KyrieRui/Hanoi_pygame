local ReplicatedStorage = game:GetService("ReplicatedStorage")

local restartEvent = ReplicatedStorage:WaitForChild("RestartEvent")

restartEvent.OnServerEvent:Connect(function(player)
	player.RespawnLocation = workspace.SpawnLocation
	player.leaderstats.Stage.Value = 1
	player:LoadCharacter()
end)
