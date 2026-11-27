-- // 128B!t Hub UI
local FONT      = Font.new("rbxassetid://12187360881", Enum.FontWeight.Regular)
local FONT_BOLD = Font.new("rbxassetid://12187360881", Enum.FontWeight.Bold)

local BASE_URL = "https://128bit.online/main/eiei/"
local ICON_URL = "rbxthumb://type=GameIcon&id=%s&w=256&h=256"

local CONFIG = {
	TITLE       = "128B!t OFFICIAL",
	LOGO_ID     = "rbxassetid://97177675697505",
	WINDOW_SIZE = UDim2.new(0, 580, 0, 360),
	WINDOW_POS  = UDim2.new(0.5, -290, 0.5, -180),
	SCRIPTS = {
		{ name = "Murder Mystery 2", id = 66654135, file = "MM2.lua", funcs = {"Silent Aim", "Kill All", "Teleport", "ESP Players", "Auto farm", "And more"} },
		{ name = "RUNAWAY", id = 7585140258, file = "Runaway.lua", funcs = {"Auto Farm", "Auto Loot", "Auto Sell", "Kill Aura", "Esp", "Silent Aim", "And more"} },
		{ name = "Survivor The Killer", id = 1489026993, file = "STK.lua", funcs = {"Auto Kill", "Auto Heal", "Auto Gate", "Auto Farm", "Esp", "Speed hack", "And more"} },
		{ name = "Hunting Together", id = 10769401924, file = "HTGT.lua", funcs = {"Auto Farm", "Auto Skill", "Auto College", "Auto Sell", "And more"} },
		{ name = "[FPS]ONE TAB", id = 9294074907, file = "ONETAB.lua", funcs = {"Aim", "ESP", "Movement"} },
    { name = "Prison Life", id = 155615604, file = "PSL.lua", funcs = {"Silent Aim", "Invisible", "ESP", "andmore"} },
	}
}

local function makeExec(file)
	return function()
		local response = request({ Url = BASE_URL .. file, Method = "GET" })
		assert(response.Success, "HTTP " .. tostring(response.StatusCode))
		assert(loadstring(response.Body))()
	end
end

for _, data in ipairs(CONFIG.SCRIPTS) do
	data.icon = ICON_URL:format(data.id)
	data.exec = makeExec(data.file)
end

-- // SERVICES
local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui          = game:GetService("CoreGui")

-- // CLEANUP
if CoreGui:FindFirstChild("128BitHub") then
    CoreGui["128BitHub"]:Destroy()
end

-- // SCREENGUI
local gui = Instance.new("ScreenGui")
gui.Name            = "128BitHub"
gui.ResetOnSpawn    = false
gui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder    = 999
gui.IgnoreGuiInset  = true
gui.Parent          = CoreGui

-- // HELPERS
local function makeCorner(parent, radius)
    local c = Instance.new("UICorner", parent)
    c.CornerRadius = UDim.new(0, radius or 8)
    return c
end

local function makeStroke(parent, color, thickness)
    for _, v in pairs(parent:GetChildren()) do
        if v:IsA("UIStroke") then v:Destroy() end
    end
    local s = Instance.new("UIStroke", parent)
    s.Color     = color or Color3.fromRGB(60, 60, 60)
    s.Thickness = thickness or 1
    return s
end

local function tween(obj, props, t, style)
    TweenService:Create(obj,
        TweenInfo.new(t or 0.18, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        props
    ):Play()
end

-- // MAIN FRAME
local MainFrame = Instance.new("Frame", gui)
MainFrame.Name             = "MainFrame"
MainFrame.Size             = CONFIG.WINDOW_SIZE
MainFrame.Position         = CONFIG.WINDOW_POS
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
MainFrame.BackgroundTransparency = 0.6
MainFrame.BorderSizePixel  = 0
MainFrame.ClipsDescendants = true
makeCorner(MainFrame, 16)
makeStroke(MainFrame, Color3.fromRGB(55, 55, 55), 1.5)

local BgGrad = Instance.new("UIGradient", MainFrame)
BgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(8,  8,  8)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(22, 22, 22)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(48, 48, 48)),
})
BgGrad.Rotation = 135

-- // LEFT PANEL
local LeftPanel = Instance.new("Frame", MainFrame)
LeftPanel.Name                   = "LeftPanel"
LeftPanel.Size                   = UDim2.new(0, 215, 1, 0)
LeftPanel.Position               = UDim2.new(0, 0, 0, 0)
LeftPanel.BackgroundColor3       = Color3.fromRGB(6, 6, 6)
LeftPanel.BackgroundTransparency = 0.3
LeftPanel.BorderSizePixel        = 0
LeftPanel.ClipsDescendants       = true

local LeftGrad = Instance.new("UIGradient", LeftPanel)
LeftGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(6,  6,  6)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 18, 18)),
})
LeftGrad.Rotation = 90

local Divider = Instance.new("Frame", LeftPanel)
Divider.Size             = UDim2.new(0, 1, 1, 0)
Divider.Position         = UDim2.new(1, -1, 0, 0)
Divider.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
Divider.BorderSizePixel  = 0

-- // HEADER
local Header = Instance.new("Frame", LeftPanel)
Header.Name                   = "Header"
Header.Size                   = UDim2.new(1, 0, 0, 54)
Header.Position               = UDim2.new(0, 0, 0, 0)
Header.BackgroundTransparency = 1
Header.BorderSizePixel        = 0

local LogoImg = Instance.new("ImageLabel", Header)
LogoImg.Size                   = UDim2.new(0, 30, 0, 30)
LogoImg.Position               = UDim2.new(0, 10, 0.5, -15)
LogoImg.BackgroundTransparency = 1
LogoImg.BorderSizePixel        = 0
LogoImg.Image                  = CONFIG.LOGO_ID
LogoImg.ScaleType              = Enum.ScaleType.Fit

local TitleLbl = Instance.new("TextLabel", Header)
TitleLbl.Size                   = UDim2.new(1, -50, 1, 0)
TitleLbl.Position               = UDim2.new(0, 48, 0, 0)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text                   = CONFIG.TITLE
TitleLbl.TextColor3             = Color3.fromRGB(255, 255, 255)
TitleLbl.FontFace               = FONT_BOLD
TitleLbl.TextSize               = 14
TitleLbl.TextXAlignment         = Enum.TextXAlignment.Left
TitleLbl.TextTruncate           = Enum.TextTruncate.AtEnd

local TitleShadow = Instance.new("TextLabel", Header)
TitleShadow.Size                   = UDim2.new(1, -50, 1, 0)
TitleShadow.Position               = UDim2.new(0, 49, 0, 1)
TitleShadow.BackgroundTransparency = 1
TitleShadow.Text                   = CONFIG.TITLE
TitleShadow.TextColor3             = Color3.fromRGB(180, 180, 180)
TitleShadow.TextTransparency       = 0.7
TitleShadow.FontFace               = FONT_BOLD
TitleShadow.TextSize               = 14
TitleShadow.TextXAlignment         = Enum.TextXAlignment.Left
TitleShadow.ZIndex                 = TitleLbl.ZIndex - 1

local HeaderLine = Instance.new("Frame", LeftPanel)
HeaderLine.Size             = UDim2.new(1, -16, 0, 1)
HeaderLine.Position         = UDim2.new(0, 8, 0, 54)
HeaderLine.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
HeaderLine.BorderSizePixel  = 0

local LineGrad = Instance.new("UIGradient", HeaderLine)
LineGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(20,  20,  20)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(100, 100, 100)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(20,  20,  20)),
})

-- // SCRIPT SCROLL
local ScriptScroll = Instance.new("ScrollingFrame", LeftPanel)
ScriptScroll.Name                   = "ScriptScroll"
ScriptScroll.Size                   = UDim2.new(1, 0, 1, -62)
ScriptScroll.Position               = UDim2.new(0, 0, 0, 62)
ScriptScroll.BackgroundTransparency = 1
ScriptScroll.BorderSizePixel        = 0
ScriptScroll.ScrollBarThickness     = 3
ScriptScroll.ScrollBarImageColor3   = Color3.fromRGB(80, 80, 80)
ScriptScroll.CanvasSize             = UDim2.new(0, 0, 0, 0)
ScriptScroll.AutomaticCanvasSize    = Enum.AutomaticSize.Y
ScriptScroll.ClipsDescendants       = true
ScriptScroll.ScrollingDirection     = Enum.ScrollingDirection.Y

local ListLayout = Instance.new("UIListLayout", ScriptScroll)
ListLayout.Padding             = UDim.new(0, 5)
ListLayout.SortOrder           = Enum.SortOrder.LayoutOrder
ListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local ListPad = Instance.new("UIPadding", ScriptScroll)
ListPad.PaddingTop    = UDim.new(0, 5)
ListPad.PaddingBottom = UDim.new(0, 8)
ListPad.PaddingLeft   = UDim.new(0, 8)
ListPad.PaddingRight  = UDim.new(0, 8)

-- // RIGHT FRAME (กรอบครอบ)
local RightFrame = Instance.new("Frame", MainFrame)
RightFrame.Name             = "RightFrame"
RightFrame.Size             = UDim2.new(1, -224, 1, -16)
RightFrame.Position         = UDim2.new(0, 218, 0, 8)
RightFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
RightFrame.BorderSizePixel  = 0
RightFrame.ZIndex           = 1
makeCorner(RightFrame, 12)
makeStroke(RightFrame, Color3.fromRGB(55, 55, 55), 1)

local RightFrameGrad = Instance.new("UIGradient", RightFrame)
RightFrameGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 10, 10)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20)),
})
RightFrameGrad.Rotation = 120

-- // RIGHT PANEL (content)
local RightPanel = Instance.new("Frame", MainFrame)
RightPanel.Name                   = "RightPanel"
RightPanel.Size                   = UDim2.new(1, -224, 1, -16)
RightPanel.Position               = UDim2.new(0, 218, 0, 8)
RightPanel.BackgroundTransparency = 1
RightPanel.BorderSizePixel        = 0
RightPanel.ClipsDescendants       = true
RightPanel.ZIndex                 = 2

local RPad = Instance.new("UIPadding", RightPanel)
RPad.PaddingTop    = UDim.new(0, 16)
RPad.PaddingBottom = UDim.new(0, 14)
RPad.PaddingLeft   = UDim.new(0, 16)
RPad.PaddingRight  = UDim.new(0, 16)

-- // CLOSE BUTTON
local CloseBtn = Instance.new("TextButton", MainFrame)
CloseBtn.Name             = "CloseBtn"
CloseBtn.Size             = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -39, 0, 11)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
CloseBtn.TextColor3       = Color3.fromRGB(200, 200, 200)
CloseBtn.Text             = "X"
CloseBtn.FontFace         = FONT_BOLD
CloseBtn.TextSize         = 13
CloseBtn.BorderSizePixel  = 0
CloseBtn.AutoButtonColor  = false
CloseBtn.ZIndex           = 10
makeCorner(CloseBtn, 8)
makeStroke(CloseBtn, Color3.fromRGB(70, 70, 70), 1)

CloseBtn.MouseEnter:Connect(function()
    tween(CloseBtn, {BackgroundColor3 = Color3.fromRGB(180, 40, 40), TextColor3 = Color3.fromRGB(255, 255, 255)})
end)
CloseBtn.MouseLeave:Connect(function()
    tween(CloseBtn, {BackgroundColor3 = Color3.fromRGB(40, 40, 40), TextColor3 = Color3.fromRGB(200, 200, 200)})
end)
CloseBtn.MouseButton1Click:Connect(function()
    tween(MainFrame, {
        Size     = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(
            CONFIG.WINDOW_POS.X.Scale, CONFIG.WINDOW_POS.X.Offset + 290,
            CONFIG.WINDOW_POS.Y.Scale, CONFIG.WINDOW_POS.Y.Offset + 180
        )
    }, 0.2, Enum.EasingStyle.Back)
    task.wait(0.25)
    gui:Destroy()
end)

-- // DETAIL ICON
local DetailIcon = Instance.new("ImageLabel", RightPanel)
DetailIcon.Name             = "DetailIcon"
DetailIcon.Size             = UDim2.new(0, 54, 0, 54)
DetailIcon.Position         = UDim2.new(0, 0, 0, 0)
DetailIcon.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
DetailIcon.BorderSizePixel  = 0
DetailIcon.Image            = ""
DetailIcon.ScaleType        = Enum.ScaleType.Fit
DetailIcon.ZIndex           = 3
makeCorner(DetailIcon, 12)
makeStroke(DetailIcon, Color3.fromRGB(60, 60, 60), 1)

local DetailName = Instance.new("TextLabel", RightPanel)
DetailName.Name                   = "DetailName"
DetailName.Size                   = UDim2.new(1, -68, 0, 54)
DetailName.Position               = UDim2.new(0, 66, 0, 0)
DetailName.BackgroundTransparency = 1
DetailName.Text                   = "Select a script"
DetailName.TextColor3             = Color3.fromRGB(240, 240, 240)
DetailName.FontFace               = FONT_BOLD
DetailName.TextSize               = 20
DetailName.TextXAlignment         = Enum.TextXAlignment.Left
DetailName.TextYAlignment         = Enum.TextYAlignment.Center
DetailName.TextTruncate           = Enum.TextTruncate.AtEnd
DetailName.ZIndex                 = 3

local RightLine = Instance.new("Frame", RightPanel)
RightLine.Size             = UDim2.new(1, 0, 0, 1)
RightLine.Position         = UDim2.new(0, 0, 0, 64)
RightLine.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
RightLine.BorderSizePixel  = 0
RightLine.ZIndex           = 3

local RLineGrad = Instance.new("UIGradient", RightLine)
RLineGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(20, 20, 20)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(90, 90, 90)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(20, 20, 20)),
})

local FuncLabel = Instance.new("TextLabel", RightPanel)
FuncLabel.Size                   = UDim2.new(1, 0, 0, 18)
FuncLabel.Position               = UDim2.new(0, 0, 0, 74)
FuncLabel.BackgroundTransparency = 1
FuncLabel.Text                   = "Function:"
FuncLabel.TextColor3             = Color3.fromRGB(110, 110, 110)
FuncLabel.FontFace               = FONT
FuncLabel.TextSize               = 12
FuncLabel.TextXAlignment         = Enum.TextXAlignment.Left
FuncLabel.Visible                = false
FuncLabel.ZIndex                 = 3

local FuncScroll = Instance.new("ScrollingFrame", RightPanel)
FuncScroll.Name                   = "FuncScroll"
FuncScroll.Size                   = UDim2.new(1, 0, 1, -156)
FuncScroll.Position               = UDim2.new(0, 0, 0, 96)
FuncScroll.BackgroundTransparency = 1
FuncScroll.BorderSizePixel        = 0
FuncScroll.ScrollBarThickness     = 3
FuncScroll.ScrollBarImageColor3   = Color3.fromRGB(80, 80, 80)
FuncScroll.CanvasSize             = UDim2.new(0, 0, 0, 0)
FuncScroll.AutomaticCanvasSize    = Enum.AutomaticSize.Y
FuncScroll.ClipsDescendants       = true
FuncScroll.ScrollingDirection     = Enum.ScrollingDirection.Y
FuncScroll.ZIndex                 = 3

local FuncListLayout = Instance.new("UIListLayout", FuncScroll)
FuncListLayout.Padding   = UDim.new(0, 3)
FuncListLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- // RUN BUTTON
local RunBtn = Instance.new("TextButton", RightPanel)
RunBtn.Name             = "RunBtn"
RunBtn.Size             = UDim2.new(1, 0, 0, 42)
RunBtn.Position         = UDim2.new(0, 0, 1, -42)
RunBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
RunBtn.TextColor3       = Color3.fromRGB(90, 90, 90)
RunBtn.Text             = "Run"
RunBtn.FontFace         = FONT_BOLD
RunBtn.TextSize         = 15
RunBtn.BorderSizePixel  = 0
RunBtn.AutoButtonColor  = false
RunBtn.ZIndex           = 3
makeCorner(RunBtn, 11)
makeStroke(RunBtn, Color3.fromRGB(55, 55, 55), 1)

local RunGrad = Instance.new("UIGradient", RunBtn)
RunGrad.Color    = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 35, 35)),
})
RunGrad.Rotation = 90

-- // DRAG
local dragging, dragStart, startPos = false, nil, nil
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging  = true
        dragStart = input.Position
        startPos  = MainFrame.Position
    end
end)
MainFrame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement or
        input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

-- // STATE
local selectedIndex = nil
local scriptButtons = {}

-- // SHOW SCRIPT
local function showScript(idx)
    selectedIndex = idx
    local data = CONFIG.SCRIPTS[idx]

    for i, btn in pairs(scriptButtons) do
        if i == idx then
            tween(btn, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)})
            makeStroke(btn, Color3.fromRGB(100, 100, 100), 1.2)
        else
            tween(btn, {BackgroundColor3 = Color3.fromRGB(20, 20, 20)})
            makeStroke(btn, Color3.fromRGB(45, 45, 45), 1)
        end
    end

    DetailIcon.Image  = data.icon
    DetailName.Text   = data.name
    FuncLabel.Visible = true

    for _, c in pairs(FuncScroll:GetChildren()) do
        if c:IsA("TextLabel") then c:Destroy() end
    end

    for i, f in ipairs(data.funcs) do
        local lbl = Instance.new("TextLabel", FuncScroll)
        lbl.Size                   = UDim2.new(1, 0, 0, 20)
        lbl.BackgroundTransparency = 1
        lbl.Text                   = "– " .. f
        lbl.TextColor3             = Color3.fromRGB(175, 175, 175)
        lbl.FontFace               = FONT
        lbl.TextSize               = 13
        lbl.TextXAlignment         = Enum.TextXAlignment.Left
        lbl.TextTruncate           = Enum.TextTruncate.AtEnd
        lbl.LayoutOrder            = i
        lbl.ZIndex                 = 4
    end

    RunGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200)),
    })
    tween(RunBtn, {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        TextColor3       = Color3.fromRGB(15, 15, 15)
    })
    makeStroke(RunBtn, Color3.fromRGB(180, 180, 180), 1)
end

-- // BUILD SCRIPT ITEMS
for i, data in ipairs(CONFIG.SCRIPTS) do
    local Item = Instance.new("TextButton", ScriptScroll)
    Item.Name             = "Script" .. i
    Item.Size             = UDim2.new(1, 0, 0, 54)
    Item.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Item.BorderSizePixel  = 0
    Item.Text             = ""
    Item.AutoButtonColor  = false
    Item.LayoutOrder      = i
    Item.ClipsDescendants = true
    makeCorner(Item, 11)
    makeStroke(Item, Color3.fromRGB(45, 45, 45), 1)

    local ItemGrad = Instance.new("UIGradient", Item)
    ItemGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 28, 28)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 16, 16)),
    })
    ItemGrad.Rotation = 90

    local ItemIcon = Instance.new("ImageLabel", Item)
    ItemIcon.Size             = UDim2.new(0, 36, 0, 36)
    ItemIcon.Position         = UDim2.new(0, 9, 0.5, -18)
    ItemIcon.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    ItemIcon.BorderSizePixel  = 0
    ItemIcon.Image            = data.icon
    ItemIcon.ScaleType        = Enum.ScaleType.Fit
    makeCorner(ItemIcon, 9)
    makeStroke(ItemIcon, Color3.fromRGB(60, 60, 60), 1)

    local ItemName = Instance.new("TextLabel", Item)
    ItemName.Size                   = UDim2.new(1, -56, 1, 0)
    ItemName.Position               = UDim2.new(0, 54, 0, 0)
    ItemName.BackgroundTransparency = 1
    ItemName.Text                   = data.name
    ItemName.TextColor3             = Color3.fromRGB(230, 230, 230)
    ItemName.FontFace               = FONT_BOLD
    ItemName.TextSize               = 13
    ItemName.TextXAlignment         = Enum.TextXAlignment.Left
    ItemName.TextTruncate           = Enum.TextTruncate.AtEnd

    Item.MouseButton1Click:Connect(function()
        showScript(i)
    end)
    Item.MouseEnter:Connect(function()
        if selectedIndex ~= i then
            tween(Item, {BackgroundColor3 = Color3.fromRGB(30, 30, 30)})
        end
    end)
    Item.MouseLeave:Connect(function()
        if selectedIndex ~= i then
            tween(Item, {BackgroundColor3 = Color3.fromRGB(20, 20, 20)})
        end
    end)

    scriptButtons[i] = Item
end

-- // RUN BUTTON LOGIC
local running = false

RunBtn.MouseEnter:Connect(function()
    if selectedIndex and not running then
        tween(RunBtn, {BackgroundColor3 = Color3.fromRGB(220, 220, 220)})
    end
end)
RunBtn.MouseLeave:Connect(function()
    if selectedIndex and not running then
        tween(RunBtn, {BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
    end
end)

RunBtn.MouseButton1Click:Connect(function()
    if not selectedIndex or running then return end
    running = true

    RunBtn.Text = "Loading..."
    RunGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 60, 60)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 40, 40)),
    })
    tween(RunBtn, {
        BackgroundColor3 = Color3.fromRGB(55, 55, 55),
        TextColor3       = Color3.fromRGB(160, 160, 160)
    })

    task.wait(0.8)

    local ok, err = pcall(CONFIG.SCRIPTS[selectedIndex].exec)

    if ok then
        tween(RunBtn, {
            BackgroundColor3 = Color3.fromRGB(34, 197, 94),
            TextColor3       = Color3.fromRGB(255, 255, 255)
        })
        RunBtn.Text = "✓ Loaded"
        task.wait(0.9)
        tween(MainFrame, {
            Size     = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(
                CONFIG.WINDOW_POS.X.Scale, CONFIG.WINDOW_POS.X.Offset + 290,
                CONFIG.WINDOW_POS.Y.Scale, CONFIG.WINDOW_POS.Y.Offset + 180
            )
        }, 0.22, Enum.EasingStyle.Back)
        task.wait(0.28)
        gui:Destroy()
    else
        tween(RunBtn, {
            BackgroundColor3 = Color3.fromRGB(200, 40, 40),
            TextColor3       = Color3.fromRGB(255, 255, 255)
        })
        RunBtn.Text = "Error"
        warn("[128B!t] Error:", err)
        task.wait(1.5)
        RunGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200)),
        })
        tween(RunBtn, {
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            TextColor3       = Color3.fromRGB(15, 15, 15)
        })
        RunBtn.Text = "Run"
        running = false
    end
end)

-- // ENTRY ANIMATION
MainFrame.Size     = UDim2.new(0, 0, 0, 0)
MainFrame.Position = UDim2.new(
    CONFIG.WINDOW_POS.X.Scale, CONFIG.WINDOW_POS.X.Offset + 290,
    CONFIG.WINDOW_POS.Y.Scale, CONFIG.WINDOW_POS.Y.Offset + 180
)
tween(MainFrame, {
    Size     = CONFIG.WINDOW_SIZE,
    Position = CONFIG.WINDOW_POS
}, 0.3, Enum.EasingStyle.Back)
