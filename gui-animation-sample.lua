--[[
    CODE SAMPLE: GUI Animation System
    
    Demonstrates:
    - TweenService usage
    - UI/UX design patterns
    - Smooth animations
    - User interaction handling
    
    Full implementation includes:
    • Complete GUI creation system
    • Multiple animation presets
    • Responsive design helpers
    • Notification system
    • Modern UI components
    
    Full source code available to verified clients/employers
]]

local TweenService = game:GetService("TweenService")

local GUIManager = {}

--[[
    Example: Smooth tween animation
    Shows understanding of UX and polish
]]
function GUIManager.Tween(object, properties, duration)
    duration = duration or 0.3
    
    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )
    
    local tween = TweenService:Create(object, tweenInfo, properties)
    tween:Play()
    
    return tween
end

--[[
    Example: Fade in animation
    Demonstrates UI polish and attention to detail
]]
function GUIManager.FadeIn(object, duration)
    object.Visible = true
    object.BackgroundTransparency = 1
    
    -- Animate background
    GUIManager.Tween(object, {
        BackgroundTransparency = 0
    }, duration)
    
    -- Animate text elements
    for _, child in ipairs(object:GetDescendants()) do
        if child:IsA("TextLabel") or child:IsA("TextButton") then
            child.TextTransparency = 1
            GUIManager.Tween(child, {
                TextTransparency = 0
            }, duration)
        end
    end
end

--[[
    Example: Modern button with hover effect
    Shows interactive UI design
]]
function GUIManager.CreateButton(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Text = text
    button.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.Parent = parent
    
    -- Rounded corners
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button
    
    -- Hover effect
    button.MouseEnter:Connect(function()
        GUIManager.Tween(button, {
            BackgroundColor3 = Color3.fromRGB(41, 128, 185)
        }, 0.2)
    end)
    
    button.MouseLeave:Connect(function()
        GUIManager.Tween(button, {
            BackgroundColor3 = Color3.fromRGB(52, 152, 219)
        }, 0.2)
    end)
    
    -- Click handler
    if callback then
        button.MouseButton1Click:Connect(callback)
    end
    
    return button
end

--[[
    Example: Notification with slide animation (simplified)
    Demonstrates UX feedback patterns
]]
function GUIManager.ShowNotification(message, duration)
    local notification = Instance.new("Frame")
    notification.Size = UDim2.new(0, 300, 0, 60)
    notification.Position = UDim2.new(1, 0, 0, 20) -- Start off-screen
    notification.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    -- ... more properties
    
    -- Slide in
    GUIManager.Tween(notification, {
        Position = UDim2.new(1, -320, 0, 20)
    }, 0.3)
    
    -- Auto-dismiss
    task.delay(duration or 3, function()
        -- Slide out
        GUIManager.Tween(notification, {
            Position = UDim2.new(1, 0, 0, 20)
        }, 0.3)
        task.wait(0.3)
        notification:Destroy()
    end)
end

-- Full system: 400+ lines with complete GUI management
-- Includes notification queue, multiple UI components, etc.
-- Request access for full implementation

return GUIManager

