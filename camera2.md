local TweenService = game:GetService("TweenService")

local camera = workspace.CurrentCamera
local door = workspace:WaitForChild("Door")
local prompt = door:WaitForChild("ProximityPrompt")
local camPoint = workspace:WaitForChild("DoorCamPoint")

prompt.Triggered:Connect(function()
    camera.CameraType = Enum.CameraType.Scriptable
    local info = TweenInfo.new(1, Enum.EasingStyle.Sine)
    local goal = { CFrame = CFrame.lookAt(camPoint.Position, door.Position) }
    local flyIn = TweenService:Create(camera, info, goal)
    flyIn:Play()
    flyIn.Completed:Wait()
    task.wait(2)
    camera.CameraType = Enum.CameraType.Custom
end)
