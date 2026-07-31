-- ==========================================================
-- 🌸 KYZEN HUB - CLEAN JSON KEY SYSTEM (TEST CHƯA OBF)
-- ==========================================================
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

if CoreGui:FindFirstChild("KyzenKeySystem") then
    CoreGui.KyzenKeySystem:Destroy()
end

local JSON_KEY_URL = "https://raw.githubusercontent.com/kyzen-script/Vip/refs/heads/main/keys.json"

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KyzenKeySystem"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("ImageLabel", ScreenGui)
MainFrame.Size = UDim2.new(0, 350, 0, 200)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BackgroundTransparency = 1 
MainFrame.ClipsDescendants = true 
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Image = "rbxassetid://105468345186897"
MainFrame.ScaleType = Enum.ScaleType.Crop
MainFrame.ImageTransparency = 1 

local Corner = Instance.new("UICorner", MainFrame)
Corner.CornerRadius = UDim.new(0, 10)

local Stroke = Instance.new("UIStroke", MainFrame)
Stroke.Thickness = 2
Stroke.Color = Color3.fromRGB(255, 105, 180)
Stroke.Transparency = 1

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Position = UDim2.new(0, 0, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "KYZEN HUB - JSON KEY"
Title.TextColor3 = Color3.fromRGB(255, 180, 210)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextTransparency = 1
Title.ZIndex = 3

local KeyInput = Instance.new("TextBox", MainFrame)
KeyInput.Size = UDim2.new(0.8, 0, 0, 40)
KeyInput.Position = UDim2.new(0.1, 0, 0.35, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
KeyInput.BackgroundTransparency = 0.4
KeyInput.PlaceholderText = "Nhập Key JSON vào đây..."
KeyInput.Text = ""
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 14
KeyInput.TextTransparency = 1
KeyInput.ZIndex = 3

local InputCorner = Instance.new("UICorner", KeyInput)
InputCorner.CornerRadius = UDim.new(0, 6)
local InputStroke = Instance.new("UIStroke", KeyInput)
InputStroke.Color = Color3.fromRGB(255, 105, 180)
InputStroke.Thickness = 1
InputStroke.Transparency = 1

local StatusLabel = Instance.new("TextLabel", MainFrame)
StatusLabel.Size = UDim2.new(1, 0, 0, 20)
StatusLabel.Position = UDim2.new(0, 0, 0.6, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Lấy Key tại Discord Kyzen"
StatusLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.TextSize = 12
StatusLabel.TextTransparency = 1
StatusLabel.ZIndex = 3

local SubmitBtn = Instance.new("TextButton", MainFrame)
SubmitBtn.Size = UDim2.new(0.5, 0, 0, 35)
SubmitBtn.Position = UDim2.new(0.25, 0, 0.75, 0)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
SubmitBtn.Text = "KIỂM TRA KEY"
SubmitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SubmitBtn.Font = Enum.Font.GothamBold
SubmitBtn.TextSize = 14
SubmitBtn.TextTransparency = 1
SubmitBtn.BackgroundTransparency = 1
SubmitBtn.ZIndex = 3

local BtnCorner = Instance.new("UICorner", SubmitBtn)
BtnCorner.CornerRadius = UDim.new(0, 6)

local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
TweenService:Create(MainFrame, tweenInfo, {ImageTransparency = 0}):Play()
TweenService:Create(Stroke, tweenInfo, {Transparency = 0}):Play()
TweenService:Create(Title, tweenInfo, {TextTransparency = 0}):Play()
TweenService:Create(KeyInput, tweenInfo, {BackgroundTransparency = 0.4, TextTransparency = 0}):Play()
TweenService:Create(InputStroke, tweenInfo, {Transparency = 0}):Play()
TweenService:Create(StatusLabel, tweenInfo, {TextTransparency = 0}):Play()
TweenService:Create(SubmitBtn, tweenInfo, {BackgroundTransparency = 0, TextTransparency = 0}):Play()

local function VerifyKey(inputKey)
    local success, response = pcall(function()
        return game:HttpGet(JSON_KEY_URL)
    end)
    
    if not success then return "error", "Không thể kết nối đến server Key!" end
    
    local decodeSuccess, keyData = pcall(function()
        return HttpService:JSONDecode(response)
    end)
    
    if not decodeSuccess or type(keyData) ~= "table" then 
        return "error", "Lỗi dữ liệu JSON!" 
    end
    
    if keyData[inputKey] then
        local keyInfo = keyData[inputKey]
        local expireTime = keyInfo.expire or 0
        local currentTime = os.time()
        
        if currentTime > expireTime then
            return "expired", "❌ KEY ĐÃ HẾT HẠN!"
        else
            return "valid", "✅ HỢP LỆ (" .. tostring(keyInfo.type or "VIP") .. ")"
        end
    else
        return "invalid", "❌ KEY KHÔNG TỒN TẠI!"
    end
end

SubmitBtn.MouseButton1Click:Connect(function()
    local input = KeyInput.Text
    if input == "" then return end
    
    StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 100)
    StatusLabel.Text = "⏳ ĐANG KIỂM TRA..."
    
    task.spawn(function()
        local status, message = VerifyKey(input)
        
        if status == "valid" then
            StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
            StatusLabel.Text = message
            SubmitBtn.Text = "LOADING..."
            SubmitBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
            
            task.wait(1)
            TweenService:Create(MainFrame, TweenInfo.new(1), {ImageTransparency = 1}):Play()
            TweenService:Create(Stroke, TweenInfo.new(1), {Transparency = 1}):Play()
            TweenService:Create(Title, TweenInfo.new(1), {TextTransparency = 1}):Play()
            TweenService:Create(KeyInput, TweenInfo.new(1), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
            TweenService:Create(InputStroke, TweenInfo.new(1), {Transparency = 1}):Play()
            TweenService:Create(StatusLabel, TweenInfo.new(1), {TextTransparency = 1}):Play()
            TweenService:Create(SubmitBtn, TweenInfo.new(1), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
            
            task.wait(1)
            ScreenGui:Destroy()
            
            loadstring(game:HttpGet("https://raw.githubusercontent.com/kyzen-script/Vip/refs/heads/main/obf_mail.lua"))()
        else
            StatusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
            StatusLabel.Text = message
            KeyInput.Text = ""
            
            Stroke.Color = Color3.fromRGB(255, 50, 50)
            task.wait(0.5)
            Stroke.Color = Color3.fromRGB(255, 105, 180)
        end
    end)
end)

