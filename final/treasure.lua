local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local winEvent = ReplicatedStorage:WaitForChild("WinEvent")
local treasure = script.Parent
local winners = {}

treasure.Touched:Connect(function(hit)
	local character = hit.Parent
	local player = Players:GetPlayerFromCharacter(character)
	if player == nil then
		return
	end
	if winners[character] then
		return
	end
	winners[character] = true

	player.leaderstats.Stage.Value = 3
	player.leaderstats.Wins.Value = player.leaderstats.Wins.Value + 1

	winEvent:FireClient(player)
end)
