repeat task.wait() until game:IsLoaded()
local CG = game:GetService("CoreGui")
local PG = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local parent = CG
if not pcall(function() local f = Instance.new("Folder", CG) f:Destroy() end) then
	parent = PG
end

if parent:FindFirstChild("BlackScreenTest") then
	parent.BlackScreenTest:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "BlackScreenTest"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 99999
gui.Parent = parent

local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, 0, 1, 0)
frame.Position = UDim2.new(0, 0, 0, 0)
frame.BackgroundColor3 = Color3.new(0, 0, 0)
frame.BorderSizePixel = 0
frame.Parent = gui

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 40, 0, 40)
closeBtn.Position = UDim2.new(1, -50, 0, 10)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 20
closeBtn.Parent = gui
closeBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)
