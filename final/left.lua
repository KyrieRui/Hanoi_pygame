local TweenService = game:GetService("TweenService")

local platform = script.Parent

local info = TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local goal = { Position = platform.Position + Vector3.new(0, 12, 0) }

local tween = TweenService:Create(platform, info, goal)
tween:Play()
