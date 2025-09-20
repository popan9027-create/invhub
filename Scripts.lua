local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 300, 0, 200)
Frame.Position = UDim2.new(0.5, -150, 0.4, -100)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 2
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Title.Text = "Проверка ключа"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 24
Title.Parent = Frame

local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(0.8, 0, 0, 30)
TextBox.Position = UDim2.new(0.1, 0, 0.4, 0)
TextBox.PlaceholderText = "Введите ключ"
TextBox.Text = ""
TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.Parent = Frame

local CheckButton = Instance.new("TextButton")
CheckButton.Size = UDim2.new(0.4, -5, 0, 40)
CheckButton.Position = UDim2.new(0, 5, 1, -45)
CheckButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
CheckButton.Text = "Проверить ключ"
CheckButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckButton.Parent = Frame

local GetButton = Instance.new("TextButton")
GetButton.Size = UDim2.new(0.4, -5, 0, 40)
GetButton.Position = UDim2.new(0.6, 0, 1, -45)
GetButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
GetButton.Text = "Получить ключ"
GetButton.TextColor3 = Color3.fromRGB(255, 255, 255)
GetButton.Parent = Frame

CheckButton.MouseButton1Click:Connect(function()
    TextBox.Text = ""
    TextBox.PlaceholderText = "Неверный ключ!"
end)

-- Кнопка "Получить ключ" — телепортирует в приватный сервер
GetButton.MouseButton1Click:Connect(function()
    GetButton.Text = "Получение ключа..."
    task.wait(1)
    -- Сюда вставляешь свой privateServerLinkCode
    local privateServerCode = "adcca2da22e5a34a8218718e867b82ce"
    TeleportService:TeleportToPrivateServer(109983668079237, privateServerCode, {player})
end)
