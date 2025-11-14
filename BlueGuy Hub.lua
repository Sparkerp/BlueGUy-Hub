local msg = "BlueGuy HUB"
local displayTime = 4

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))

local blur = Instance.new("BlurEffect", game.Lighting)
blur.Size = 0

local label = Instance.new("TextLabel", gui)
label.Size = UDim2.new(1, 0, 0.2, 0)
label.Position = UDim2.new(0, 0, 0.45, 0)
label.BackgroundTransparency = 1
label.Text = msg
label.TextColor3 = Color3.new(1,1,1)
label.Font = Enum.Font.GothamBold
label.TextScaled = true
label.TextTransparency = 1
label.Rotation = 3

local ts = game:GetService("TweenService")

local function tween(obj, time, props)
	return ts:Create(obj, TweenInfo.new(time, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props)
end

-- fade + slide in
tween(label, .7, {TextTransparency = 0, Position = UDim2.new(0,0,0.4,0), Rotation = 0}):Play()
tween(blur, .7, {Size = 12}):Play()

task.wait(displayTime)

-- fade out
tween(label, .6, {TextTransparency = 1, Position = UDim2.new(0,0,0.45,0), Rotation = -4}):Play()
tween(blur, .6, {Size = 0}):Play()

task.wait(.6)
blur:Destroy()
gui:Destroy()


local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")