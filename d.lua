local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
ScreenGui.ResetOnSpawn = false
ScreenGui.Name = "AbsoluteKeySystem"

local LoginFrame = Instance.new("Frame", ScreenGui)
LoginFrame.Size = UDim2.new(0, 350, 0, 200)
LoginFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
LoginFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Instance.new("UICorner", LoginFrame)

local KeyInput = Instance.new("TextBox", LoginFrame)
KeyInput.Size = UDim2.new(0.8, -40, 0, 40)
KeyInput.Position = UDim2.new(0.1, 0, 0.3, 0)
KeyInput.PlaceholderText = "Entrez la clé..."
KeyInput.Text = ""
KeyInput.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
KeyInput.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", KeyInput)

local EyeBtn = Instance.new("TextButton", LoginFrame)
EyeBtn.Size = UDim2.new(0, 30, 0, 30)
EyeBtn.Position = UDim2.new(0.9, -35, 0.3, 5)
EyeBtn.Text = "👁️"
EyeBtn.BackgroundTransparency = 1
EyeBtn.TextColor3 = Color3.new(1, 1, 1)
EyeBtn.TextSize = 20

local ActualKey = ""
local isUpdatingKey = false
local isShowing = false

local function UpdateDisplay()
    isUpdatingKey = true
    if isShowing then
        KeyInput.Text = ActualKey
    else
        KeyInput.Text = string.rep("•", #ActualKey)
    end
    isUpdatingKey = false
end

KeyInput:GetPropertyChangedSignal("Text"):Connect(function()
    if isUpdatingKey then return end
    local currentText = KeyInput.Text
    if isShowing then
        ActualKey = currentText
    else
        if #currentText > #ActualKey then
            ActualKey = ActualKey .. currentText:sub(-1)
        elseif #currentText < #ActualKey then
            ActualKey = ActualKey:sub(1, #currentText)
        end
        UpdateDisplay()
    end
end)

EyeBtn.MouseButton1Click:Connect(function()
    isShowing = not isShowing
    EyeBtn.TextTransparency = isShowing and 0.5 or 0
    UpdateDisplay()
end)

local LoginBtn = Instance.new("TextButton", LoginFrame)
LoginBtn.Size = UDim2.new(0.6, 0, 0, 40)
LoginBtn.Position = UDim2.new(0.2, 0, 0.65, 0)
LoginBtn.Text = "Login"
LoginBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
LoginBtn.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", LoginBtn)
LoginBtn.MouseButton1Click:Connect(function()
    LoginBtn.Text = "Vérification..."
    local success, result = pcall(function()
        return game:HttpGet("https://pastebin.com/raw/CpNGZufH")
    end)
    if success then
        if string.find(result, ActualKey) and ActualKey ~= "" then
            ScreenGui:Destroy()
            -- REMPLACER LE LIEN CI-DESSOUS PAR LE LIEN DE TON SCRIPT MAIN
            loadstring(game:HttpGet("LIEN_VERS_TON_SCRIPT_MAIN.lua"))()
        else
            LoginBtn.Text = "Clé Incorrecte !"
            task.wait(1)
            LoginBtn.Text = "Login"
        end
    else
        LoginBtn.Text = "Erreur Serveur"
        task.wait(1)
        LoginBtn.Text = "Login"
    end
end)
