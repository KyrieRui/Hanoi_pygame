local TweenService = game:GetService("TweenService")

local platform = script.Parent
local info = TweenInfo.new(0.5)
local busy = false

platform.Touched:Connect(function(hit)
	if busy then
		return
	end
	if hit.Parent:FindFirstChild("Humanoid") == nil then
		return
	end
	busy = true

	task.wait(0.5)
	local fadeOut = TweenService:Create(platform, info, { Transparency = 1 })
	fadeOut:Play()
	fadeOut.Completed:Wait()
	platform.CanCollide = false

	task.wait(3)
	platform.CanCollide = true
	TweenService:Create(platform, info, { Transparency = 0 }):Play()
	busy = false
end)
