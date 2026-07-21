-- إنشاء واجهة بسيطة تناسب شاشة الهاتف
local ScreenGui = Instance.new("ScreenGui")
local ToggleButton = Instance.new("TextButton")
local UICorner = Instance.new("UICorner")

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.Name = "AntiVCDelta"

ToggleButton.Parent = ScreenGui
ToggleButton.Size = UDim2.new(0, 130, 0, 40)
ToggleButton.Position = UDim2.new(0.1, 0, 0.2, 0) -- كيجي ف الجنب باش ما يخسرش ليك اللعب
ToggleButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69) -- أحمر (معطل)
ToggleButton.Text = "Anti-VC: OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 16
ToggleButton.Active = true
ToggleButton.Draggable = true -- تقدر تحرك الزر بصباعك فين ما بغيتي ف الشاشة

local UICorner = Instance.new("UICorner")
UICorner.Radius = UDim.new(0, 8)
UICorner.Parent = ToggleButton

local isProtected = false
local VoiceChatService = game:GetService("VoiceChatService")

-- وظيفة تشغيل وإطفاء الحماية
ToggleButton.MouseButton1Click:Connect(function()
    isProtected = not isProtected
    
    if isProtected then
        ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69) -- أخضر (مفعل)
        ToggleButton.Text = "Anti-VC: ON"
        
        -- كود الحماية: كيبلوكِ إرسال الصوت للسيرفر تماماً
        task.spawn(function()
            while isProtected do
                pcall(function()
                    if VoiceChatService then
                        VoiceChatService.LocalPlayerMicEnabled = false
                    end
                end)
                task.wait(0.5) -- كيعاود يتأكد كل نص ثانية باش المايك ما يتفتحش غفلة
            end
        end)
        
    else
        ToggleButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69) -- أحمر
        ToggleButton.Text = "Anti-VC: OFF"
    end
end)
