local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local winEvent = ReplicatedStorage:WaitForChild("WinEvent")
local restartEvent = ReplicatedStorage:WaitForChild("RestartEvent")
local label = script.Parent:WaitForChild("WinLabel")
local button = script.Parent:WaitForChild("RestartButton")
local startTime = time()

winEvent.OnClientEvent:Connect(function()
	local seconds = time() - startTime
	label.Text = "You Win! " .. string.format("%.1f", seconds) .. "s"

	label.Size = UDim2.new(0, 0, 0, 0)
	label.Visible = true
	local info = TweenInfo.new(0.5, Enum.EasingStyle.Back)
	local pop = TweenService:Create(label, info, { Size = UDim2.new(0.5, 0, 0.2, 0) })
	pop:Play()

	task.wait(4)
	label.Visible = false
end)

button.Activated:Connect(function()
	startTime = time()
	restartEvent:FireServer()
end)
