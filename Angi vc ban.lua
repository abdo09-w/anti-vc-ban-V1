-- حذف السكربت القديم يلا كان باقي معلق
if game:GetService("CoreGui"):FindFirstChild("AntiVCDelta") then
    game:GetService("CoreGui").AntiVCDelta:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
local ToggleButton = Instance.new("TextButton")
local UICorner = Instance.new("UICorner")

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.Name = "AntiVCDelta"

ToggleButton.Parent = ScreenGui
ToggleButton.Size = UDim2.new(0, 140, 0, 45)
ToggleButton.Position = UDim2.new(0.1, 0, 0.3, 0)
ToggleButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69) -- أحمر فالبداية
ToggleButton.Text = "Anti-VC: OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 16
ToggleButton.Active = true
ToggleButton.Draggable = true 

UICorner.Radius = UDim.new(0, 8)
UICorner.Parent = ToggleButton

local isProtected = false
local VoiceChatService = game:GetService("VoiceChatService")

-- كليك يشتغل 100%
ToggleButton.Activated:Connect(function()
    isProtected = not isProtected
    
    if isProtected then
        -- تغيير الشكل فوراً بدون انتظار الكود
        ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69) -- كيرجع أخضر
        ToggleButton.Text = "Anti-VC: ON"
        
        -- تشغيل الحماية ف الخلفية
        task.spawn(function()
            while isProtected do
                pcall(function()
                    -- الطريقة 1: تبليك المايك
                    if VoiceChatService then
                        VoiceChatService.LocalPlayerMicEnabled = false
                    end
                end)
                task.wait(0.5)
            end
        end)
    else
        -- إطفاء الحماية
        ToggleButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69) -- كيرجع أحمر
        ToggleButton.Text = "Anti-VC: OFF"
    end
end)

