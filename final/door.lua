local TweenService = game:GetService("TweenService")

local door = script.Parent
local prompt = door:WaitForChild("ProximityPrompt")

local closedPos = door.Position
local openPos = closedPos + Vector3.new(0, door.Size.Y, 0)
local info = TweenInfo.new(1)

prompt.Triggered:Connect(function(player)
	prompt.Enabled = false

	local openTween = TweenService:Create(door, info, { Position = openPos })
	openTween:Play()
	openTween.Completed:Wait()

	task.wait(3)

	local closeTween = TweenService:Create(door, info, { Position = closedPos })
	closeTween:Play()
	closeTween.Completed:Wait()

	prompt.Enabled = true
end)
