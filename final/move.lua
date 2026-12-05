local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local platform = script.Parent

local info = TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local goal = { Position = platform.Position + Vector3.new(20, 0, 0) }

local tween = TweenService:Create(platform, info, goal)
tween:Play()

local lastPosition = platform.Position
RunService.Heartbeat:Connect(function(deltaTime)
	platform.AssemblyLinearVelocity = (platform.Position - lastPosition) / deltaTime
	lastPosition = platform.Position
end)
