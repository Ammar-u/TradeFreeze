--[[
    FREEZE TRADE BY AMMAR
    Command Edition
    Client-side visual interface
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- CLEANUP
local Old = PlayerGui:FindFirstChild("FreezeTradeByAmmar")
if Old then Old:Destroy() end

-- COLORS
local WHITE = Color3.fromRGB(245, 248, 255)
local DARK = Color3.fromRGB(10, 13, 27)
local PANEL = Color3.fromRGB(20, 25, 45)
local PURPLE = Color3.fromRGB(145, 75, 255)
local CYAN = Color3.fromRGB(0, 210, 255)
local GREEN = Color3.fromRGB(50, 230, 145)

-- TWEEN
local function Tween(obj, properties, time)
    local t = TweenService:Create(
        obj,
        TweenInfo.new(
            time or 0.25,
            Enum.EasingStyle.Quint,
            Enum.EasingDirection.Out
        ),
        properties
    )
    t:Play()
    return t
end

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function Stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Parent = obj
    return s
end

local function Gradient(obj)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CYAN),
        ColorSequenceKeypoint.new(0.5, PURPLE),
        ColorSequenceKeypoint.new(1, BLUE or Color3.fromRGB(35, 100, 255))
    })
    g.Parent = obj
    return g
end

-- GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "FreezeTradeByAmmar"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = PlayerGui

-- MAIN
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(410, 470)
Main.Position = UDim2.new(0.5, -205, 0.5, -235)
Main.BackgroundColor3 = DARK
Main.BorderSizePixel = 0
Main.Parent = GUI

Corner(Main, 17)
Stroke(Main, PURPLE, 1.5)

-- Animated border
local BorderGradient = Gradient(Main)
BorderGradient.Rotation = 0

Tween(
    BorderGradient,
    {Rotation = 360},
    5
)

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 75)
Header.BackgroundColor3 = PANEL
Header.BorderSizePixel = 0
Header.Parent = Main
Corner(Header, 16)

local HeaderGradient = Gradient(Header)

Tween(HeaderGradient, {Rotation = 360}, 7)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -70, 0, 35)
Title.Position = UDim2.fromOffset(17, 8)
Title.BackgroundTransparency = 1
Title.Text = "Freeze Trade By Ammar"
Title.TextColor3 = WHITE
Title.Font = Enum.Font.GothamBold
Title.TextSize = 19
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -30, 0, 20)
Subtitle.Position = UDim2.fromOffset(18, 43)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "COMMAND EDITION • CLIENT-SIDE VISUAL"
Subtitle.TextColor3 = WHITE
Subtitle.Font = Enum.Font.GothamMedium
Subtitle.TextSize = 10
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

-- MINIMIZE BUTTON
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(30, 30)
Minimize.Position = UDim2.new(1, -42, 0, 15)
Minimize.BackgroundColor3 = PURPLE
Minimize.Text = "—"
Minimize.TextColor3 = WHITE
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 18
Minimize.Parent = Header

Corner(Minimize, 20)

-- NOTIFICATION
local Notice = Instance.new("TextLabel")
Notice.Size = UDim2.new(1, -30, 0, 34)
Notice.Position = UDim2.fromOffset(15, 82)
Notice.BackgroundColor3 = PANEL
Notice.TextColor3 = WHITE
Notice.TextSize = 11
Notice.Font = Enum.Font.GothamMedium
Notice.Visible = false
Notice.Parent = Main

Corner(Notice, 8)
Stroke(Notice, PURPLE)

local notificationId = 0

local function Notify(message)
    notificationId += 1
    local id = notificationId

    Notice.Text = message
    Notice.Visible = true
    Notice.BackgroundTransparency = 1
    Notice.TextTransparency = 1

    Tween(Notice, {
        BackgroundTransparency = 0,
        TextTransparency = 0
    }, 0.2)

    task.delay(2.5, function()
        if id == notificationId and Notice.Parent then
            Tween(Notice, {
                BackgroundTransparency = 1,
                TextTransparency = 1
            }, 0.2)

            task.wait(0.25)

            if id == notificationId then
                Notice.Visible = false
            end
        end
    end)
end

-- PLAYER INPUT
local Input = Instance.new("TextBox")
Input.Size = UDim2.new(1, -110, 0, 39)
Input.Position = UDim2.fromOffset(15, 130)
Input.BackgroundColor3 = PANEL
Input.PlaceholderText = "Enter username..."
Input.Text = ""
Input.TextColor3 = WHITE
Input.PlaceholderColor3 = Color3.fromRGB(145, 155, 180)
Input.Font = Enum.Font.Gotham
Input.TextSize = 13
Input.ClearTextOnFocus = false
Input.Parent = Main

Corner(Input, 9)
Stroke(Input, PURPLE)

local Select = Instance.new("TextButton")
Select.Size = UDim2.fromOffset(80, 39)
Select.Position = UDim2.new(1, -95, 0, 130)
Select.BackgroundColor3 = PURPLE
Select.Text = "Select"
Select.TextColor3 = WHITE
Select.Font = Enum.Font.GothamBold
Select.TextSize = 12
Select.Parent = Main

Corner(Select, 9)

-- PROFILE
local Profile = Instance.new("Frame")
Profile.Size = UDim2.new(1, -30, 0, 90)
Profile.Position = UDim2.fromOffset(15, 180)
Profile.BackgroundColor3 = PANEL
Profile.Parent = Main

Corner(Profile, 12)
Stroke(Profile, Color3.fromRGB(90, 75, 160))

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.fromOffset(62, 62)
Avatar.Position = UDim2.fromOffset(13, 14)
Avatar.BackgroundColor3 = DARK
Avatar.Parent = Profile

Corner(Avatar, 50)
Stroke(Avatar, CYAN, 2)

local Username = Instance.new("TextLabel")
Username.Size = UDim2.new(1, -110, 0, 25)
Username.Position = UDim2.fromOffset(88, 16)
Username.BackgroundTransparency = 1
Username.Text = "No Player Selected"
Username.TextColor3 = WHITE
Username.Font = Enum.Font.GothamBold
Username.TextSize = 14
Username.TextXAlignment = Enum.TextXAlignment.Left
Username.Parent = Profile

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -100, 0, 22)
Status.Position = UDim2.fromOffset(88, 43)
Status.BackgroundTransparency = 1
Status.Text = "Waiting for player..."
Status.TextColor3 = Color3.fromRGB(170, 185, 215)
Status.Font = Enum.Font.Gotham
Status.TextSize = 10
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Profile

local Connected = Instance.new("TextLabel")
Connected.Size = UDim2.fromOffset(73, 20)
Connected.Position = UDim2.new(1, -85, 0, 63)
Connected.BackgroundColor3 = Color3.fromRGB(20, 85, 60)
Connected.Text = "Connected"
Connected.TextColor3 = GREEN
Connected.Font = Enum.Font.GothamBold
Connected.TextSize = 9
Connected.Visible = false
Connected.Parent = Profile

Corner(Connected, 15)

-- COMMAND PANEL
local CommandPanel = Instance.new("Frame")
CommandPanel.Size = UDim2.new(1, -30, 0, 115)
CommandPanel.Position = UDim2.fromOffset(15, 285)
CommandPanel.BackgroundColor3 = PANEL
CommandPanel.Parent = Main

Corner(CommandPanel, 12)
Stroke(CommandPanel, PURPLE)

local CommandTitle = Instance.new("TextLabel")
CommandTitle.Size = UDim2.new(1, -20, 0, 28)
CommandTitle.Position = UDim2.fromOffset(12, 5)
CommandTitle.BackgroundTransparency = 1
CommandTitle.Text = "COMMAND SYSTEM"
CommandTitle.TextColor3 = WHITE
CommandTitle.Font = Enum.Font.GothamBold
CommandTitle.TextSize = 12
CommandTitle.TextXAlignment = Enum.TextXAlignment.Left
CommandTitle.Parent = CommandPanel

local CommandList = Instance.new("TextLabel")
CommandList.Size = UDim2.new(1, -24, 0, 70)
CommandList.Position = UDim2.fromOffset(12, 35)
CommandList.BackgroundTransparency = 1
CommandList.Text =
    "!Freeze       - Toggle freeze status\n" ..
    "!Acpt          - Accept simulation\n" ..
    "!AddFruit    - Fruit simulation\n\n" ..
    "Type commands in your chat."
CommandList.TextColor3 = Color3.fromRGB(195, 210, 240)
CommandList.Font = Enum.Font.Code
CommandList.TextSize = 11
CommandList.TextXAlignment = Enum.TextXAlignment.Left
CommandList.TextYAlignment = Enum.TextYAlignment.Top
CommandList.Parent = CommandPanel

-- COMMAND STATUS
local CommandStatus = Instance.new("TextLabel")
CommandStatus.Size = UDim2.new(1, -30, 0, 24)
CommandStatus.Position = UDim2.fromOffset(15, 408)
CommandStatus.BackgroundTransparency = 1
CommandStatus.Text = "COMMAND STATUS: IDLE"
CommandStatus.TextColor3 = CYAN
CommandStatus.Font = Enum.Font.GothamBold
CommandStatus.TextSize = 10
CommandStatus.TextXAlignment = Enum.TextXAlignment.Center
CommandStatus.Parent = Main

-- FOOTER
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, -30, 0, 18)
Footer.Position = UDim2.fromOffset(15, 442)
Footer.BackgroundTransparency = 1
Footer.Text = "AMMAR • COMMAND INTERFACE"
Footer.TextColor3 = Color3.fromRGB(125, 145, 190)
Footer.Font = Enum.Font.GothamMedium
Footer.TextSize = 9
Footer.Parent = Main

-- STATE
local selectedUsername = nil
local frozen = false
local minimized = false

-- SELECT PLAYER
Select.MouseButton1Click:Connect(function()
    local name = Input.Text:match("^%s*(.-)%s*$")

    if name == "" then
        Notify("Enter a username first!")
        return
    end

    Select.Text = "..."

    local target

    for _, p in ipairs(Players:GetPlayers()) do
        if p.Name:lower() == name:lower() then
            target = p
            break
        end
    end

    local userId

    if target then
        userId = target.UserId
    else
        local success, result = pcall(function()
            return Players:GetUserIdFromNameAsync(name)
        end)

        if success then
            userId = result
        end
    end

    if not userId then
        Select.Text = "Select"
        Notify("Player not found!")
        return
    end

    selectedUsername = target and target.Name or name

    local success, image = pcall(function()
        return Players:GetUserThumbnailAsync(
            userId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size150x150
        )
    end)

    if success then
        Avatar.Image = image
    end

    Username.Text = selectedUsername
    Status.Text = "Selected: " .. selectedUsername
    Connected.Visible = true
    Select.Text = "Select"

    Notify("SUCCESS: Selected " .. selectedUsername)
end)

-- COMMAND HANDLER
local function HandleCommand(message)

    local command = message:match("^%s*(%S+)")
    if not command then return end

    command = command:lower()

    if command == "!freeze" then

        if not selectedUsername then
            Notify("Select a player first!")
            return
        end

        frozen = not frozen

        if frozen then
            CommandStatus.Text = "COMMAND STATUS: FROZEN"
            CommandStatus.TextColor3 = PURPLE
            Notify("SUCCESS: Freeze Enabled for " .. selectedUsername)
        else
            CommandStatus.Text = "COMMAND STATUS: ACTIVE"
            CommandStatus.TextColor3 = GREEN
            Notify("SUCCESS: Freeze Disabled for " .. selectedUsername)
        end

    elseif command == "!acpt" then

        if not selectedUsername then
            Notify("Select a player first!")
            return
        end

        CommandStatus.Text = "COMMAND STATUS: PROCESSING"

        task.delay(0.7, function()
            CommandStatus.Text = "COMMAND STATUS: ACCEPT SIMULATED"
            Notify("SUCCESS: Accept simulation completed!")
        end)

    elseif command == "!addfruit" then

        if not selectedUsername then
            Notify("Select a player first!")
            return
        end

        local fruit = message:match("^%s*!%S+%s+(.+)$")

        if not fruit or fruit:gsub("%s+", "") == "" then
            Notify("Usage: !AddFruit Dragon")
            return
        end

        CommandStatus.Text = "COMMAND STATUS: PROCESSING"

        task.delay(0.7, function()
            CommandStatus.Text = "COMMAND STATUS: FRUIT SIMULATED"
            Notify("SUCCESS: " .. fruit .. " action completed!")
        end)

    end
end

-- LISTEN TO LOCAL PLAYER CHAT
Player.Chatted:Connect(function(message)
    HandleCommand(message)
end)

-- MINIMIZE CIRCLE
local Circle = Instance.new("TextButton")
Circle.Size = UDim2.fromOffset(55, 55)
Circle.Position = UDim2.new(1, -85, 0.5, -27)
Circle.BackgroundColor3 = PURPLE
Circle.Text = "FT"
Circle.TextColor3 = WHITE
Circle.Font = Enum.Font.GothamBold
Circle.TextSize = 17
Circle.Visible = false
Circle.Parent = GUI

Corner(Circle, 50)
local CircleStroke = Stroke(Circle, CYAN, 2)

local CircleGradient = Gradient(Circle)
CircleGradient.Rotation = 0

-- MINIMIZE
Minimize.MouseButton1Click:Connect(function()
    if minimized then return end
    minimized = true

    Circle.Position = UDim2.new(
        1, -85, 0.5, -27
    )

    Circle.Size = UDim2.fromOffset(0, 0)
    Circle.Visible = true

    Tween(Main, {
        Size = UDim2.fromOffset(0, 0)
    }, 0.25)

    task.delay(0.27, function()
        Main.Visible = false
        Tween(Circle, {
            Size = UDim2.fromOffset(55, 55)
        }, 0.3)
    end)
end)

-- RESTORE
Circle.MouseButton1Click:Connect(function()
    if not minimized then return end
    minimized = false

    Main.Visible = true
    Main.Size = UDim2.fromOffset(0, 0)

    Tween(Circle, {
        Size = UDim2.fromOffset(0, 0)
    }, 0.2)

    task.delay(0.22, function()
        Circle.Visible = false

        Tween(Main, {
            Size = UDim2.fromOffset(410, 470)
        }, 0.35)
    end)
end)

-- DRAG MAIN WINDOW
local dragging = false
local dragStart
local startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = false
    end
end)

-- DRAG CIRCLE
local circleDragging = false
local circleStart
local circlePosition
local circleMoved = false

Circle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        circleDragging = true
        circleMoved = false
        circleStart = input.Position
        circlePosition = Circle.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if circleDragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - circleStart

        if delta.Magnitude > 5 then
            circleMoved = true
        end

        Circle.Position = UDim2.new(
            circlePosition.X.Scale,
            circlePosition.X.Offset + delta.X,
            circlePosition.Y.Scale,
            circlePosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        circleDragging = false
    end
end)

-- INTRO ANIMATION
Main.Size = UDim2.fromOffset(0, 0)

Tween(Main, {
    Size = UDim2.fromOffset(410, 470)
}, 0.45)

Notify("Freeze Trade By Ammar Loaded!")

print("Freeze Trade By Ammar - Command Edition Loaded")
