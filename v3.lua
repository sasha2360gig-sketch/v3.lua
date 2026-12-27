# v3.lua
--[[ v3 script | Delta + Real ]]
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Универсальный идентификатор инжектора
local function getExecutor()
    if syn then return "Synapse" end
    if KRNL_LOADED then return "Krnl" end
    if is_sirhurt_closure then return "SirHurt" end
    if identifyexecutor then
        local ok, name = pcall(identifyexecutor)
        if ok then return name end
    end
    return "Unknown"
end

local exec = getExecutor()
print("[v3] Executor:", exec)

-- Состояние
local state = {
    speed = false,
    teleport = false,
    highlight = true
}

local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- Подсветка
local function makeHighlight()
    local h = Instance.new("Highlight")
    h.Name = "v3_Highlight"
    h.Parent = Character
    h.FillColor = Color3.fromRGB(138, 43, 226)
    h.OutlineColor = Color3.fromRGB(255, 255, 255)
    h.FillTransparency = 0.5
    return h
end
local hl = makeHighlight()

-- Спидхак
local function setSpeed(on)
    if on then
        Humanoid.WalkSpeed = 120
    else
        Humanoid.WalkSpeed = 16
    end
end

-- Телепорт к случайной точке (пример)
local function teleport()
    local pos = Vector3.new(math.random(-100,100), 50, math.random(-100,100))
    HRP.CFrame = CFrame.new(pos)
end

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "v3_GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 200, 0, 160)
Frame.Position = UDim2.new(0, 10, 0, 100)
Frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
Frame.BackgroundTransparency = 0.2
Frame.Parent = ScreenGui

local function makeButton(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 180, 0, 30)
    b.Position = UDim2.new(0, 10, 0, y)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(255,255,255)
    b.BackgroundColor3 = Color3.fromRGB(60,60,60)
    b.Parent = Frame
    b.MouseButton1Click:Connect(callback)
    return b
end

makeButton("Спидхак", 10, function() state.speed = not state.speed; setSpeed(state.speed) end)
makeButton("Телепорт", 50, function() teleport() end)
makeButton("Подсветка", 90, function() hl.Enabled = not hl.Enabled end)

-- Горячие клавиши
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.F then
        state.speed = not state.speed
        setSpeed(state.speed)
    end
end)
