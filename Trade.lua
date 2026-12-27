--// FREEZE TRADE BY AMMAR
--// Local visual GUI only. No real trade or inventory actions.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("FreezeTradeGUI")
if old then old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "FreezeTradeGUI"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.DisplayOrder = 100
GUI.Parent = PlayerGui

local function tween(obj, props, duration, style)
    local t = TweenService:Create(
        obj,
        TweenInfo.new(
            duration or 0.3,
            style or Enum.EasingStyle.Quint,
            Enum.EasingDirection.Out
        ),
        props
    )
    t:Play()
    return t
end

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 12)
    c.Parent = obj
end

-- FIXED RGB STROKE: no UIGradient inside UIStroke
local function stroke(obj, thickness)
    local s = Instance.new("UIStroke")
    s.Thickness = thickness or 1.5
    s.Transparency = 0.1
    s.Color = Color3.fromRGB(0, 220, 255)
    s.Parent = obj

    task.spawn(function()
        local colors = {
            Color3.fromRGB(0, 220, 255),
            Color3.fromRGB(145, 65, 255),
            Color3.fromRGB(255, 65, 190),
            Color3.fromRGB(0, 220, 255)
        }

        local i = 1
        while s.Parent do
            i = i % #colors + 1
            tween(s, {Color = colors[i]}, 1.5, Enum.EasingStyle.Sine)
            task.wait(1.5)
        end
    end)

    return s
end

local function makeLabel(parent, text, position, size, textSize, color)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Position = position
    l.Size = size
    l.Text = text
    l.TextColor3 = color or Color3.new(1, 1, 1)
    l.TextSize = textSize or 13
    l.Font = Enum.Font.GothamBold
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

-- MAIN WINDOW
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(390, 450)
Main.Position = UDim2.new(0.5, -195, 0.5, -225)
Main.BackgroundColor3 = Color3.fromRGB(12, 14, 27)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = GUI
corner(Main, 18)
stroke(Main, 2)

local MainScale = Instance.new("UIScale")
MainScale.Scale = 0.8
MainScale.Parent = Main
tween(MainScale, {Scale = 1}, 0.45)

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 65)
Header.BackgroundColor3 = Color3.fromRGB(20, 23, 43)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderGradient = Instance.new("UIGradient")
HeaderGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 115, 155)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(85, 40, 150)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 40, 115))
})
HeaderGradient.Parent = Header

task.spawn(function()
    while Header.Parent do
        tween(HeaderGradient, {
            Rotation = HeaderGradient.Rotation + 180
        }, 5, Enum.EasingStyle.Linear)
        task.wait(5)
    end
end)

makeLabel(
    Header,
    "FREEZE TRADE",
    UDim2.fromOffset(18, 8),
    UDim2.new(1, -110, 0, 30),
    22
)

makeLabel(
    Header,
    "BY AMMAR",
    UDim2.fromOffset(19, 38),
    UDim2.new(1, -110, 0, 18),
    10,
    Color3.fromRGB(190, 195, 225)
)

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(32, 32)
Minimize.Position = UDim2.new(1, -76, 0, 16)
Minimize.BackgroundColor3 = Color3.fromRGB(40, 45, 70)
Minimize.Text = "—"
Minimize.TextColor3 = Color3.new(1, 1, 1)
Minimize.TextSize = 20
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = Header
corner(Minimize, 9)

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(32, 32)
Close.Position = UDim2.new(1, -38, 0, 16)
Close.BackgroundColor3 = Color3.fromRGB(125, 40, 65)
Close.Text = "×"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.TextSize = 22
Close.Font = Enum.Font.GothamBold
Close.Parent = Header
corner(Close, 9)

-- CONTENT
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -28, 1, -78)
Content.Position = UDim2.fromOffset(14, 72)
Content.BackgroundTransparency = 1
Content.Parent = Main

makeLabel(
    Content,
    "PLAYER USERNAME",
    UDim2.fromOffset(0, 0),
    UDim2.new(1, 0, 0, 22),
    12
)

local Username = Instance.new("TextBox")
Username.Size = UDim2.new(1, 0, 0, 40)
Username.Position = UDim2.fromOffset(0, 25)
Username.BackgroundColor3 = Color3.fromRGB(24, 28, 49)
Username.PlaceholderText = "Enter player username..."
Username.PlaceholderColor3 = Color3.fromRGB(130, 140, 170)
Username.Text = ""
Username.TextColor3 = Color3.new(1, 1, 1)
Username.TextSize = 13
Username.Font = Enum.Font.Gotham
Username.ClearTextOnFocus = false
Username.Parent = Content
corner(Username, 10)
stroke(Username, 1)

-- PLAYER PROFILE
local Profile = Instance.new("Frame")
Profile.Size = UDim2.new(1, 0, 0, 85)
Profile.Position = UDim2.fromOffset(0, 76)
Profile.BackgroundColor3 = Color3.fromRGB(22, 26, 45)
Profile.Parent = Content
corner(Profile, 12)

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.fromOffset(62, 62)
Avatar.Position = UDim2.fromOffset(12, 11)
Avatar.BackgroundColor3 = Color3.fromRGB(35, 40, 65)
Avatar.Parent = Profile
corner(Avatar, 12)

local PlayerName = makeLabel(
    Profile,
    "No player selected",
    UDim2.fromOffset(85, 15),
    UDim2.new(1, -95, 0, 25),
    13
)

local Connection = makeLabel(
    Profile,
    "● Not selected",
    UDim2.fromOffset(85, 43),
    UDim2.new(1, -95, 0, 20),
    11,
    Color3.fromRGB(160, 160, 180)
)

local function findPlayer(name)
    name = string.lower(name)

    for _, p in ipairs(Players:GetPlayers()) do
        if string.lower(p.Name) == name
        or string.lower(p.DisplayName) == name then
            return p
        end
    end
end

local function updateProfile()
    local target = findPlayer(Username.Text)

    if not target then
        PlayerName.Text = "Player not found"
        Connection.Text = "● Not connected"
        Connection.TextColor3 = Color3.fromRGB(255, 100, 120)
        Avatar.Image = ""
        return
    end

    PlayerName.Text = target.DisplayName .. " (@" .. target.Name .. ")"
    Connection.Text = "● In this server"
    Connection.TextColor3 = Color3.fromRGB(80, 240, 170)

    local success, image = pcall(function()
        return Players:GetUserThumbnailAsync(
            target.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size150x150
        )
    end)

    if success then
        Avatar.Image = image
    end
end

Username.FocusLost:Connect(updateProfile)

-- STATUS
local Status = makeLabel(
    Content,
    "READY • Waiting for command",
    UDim2.fromOffset(0, 169),
    UDim2.new(1, 0, 0, 30),
    12,
    Color3.fromRGB(100, 220, 255)
)

local function notify(message, color)
    Status.Text = message
    Status.TextColor3 = color or Color3.fromRGB(100, 240, 190)
    Status.TextTransparency = 1
    tween(Status, {TextTransparency = 0}, 0.25)
end

-- COMMAND GUIDE
makeLabel(
    Content,
    "CHAT COMMANDS",
    UDim2.fromOffset(0, 208),
    UDim2.new(1, 0, 0, 22),
    12,
    Color3.fromRGB(190, 160, 255)
)

local function commandCard(command, description, y)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 38)
    card.Position = UDim2.fromOffset(0, y)
    card.BackgroundColor3 = Color3.fromRGB(23, 27, 47)
    card.Parent = Content
    corner(card, 9)

    makeLabel(
        card,
        command,
        UDim2.fromOffset(10, 0),
        UDim2.new(0.42, 0, 1, 0),
        12,
        Color3.fromRGB(100, 220, 255)
    )

    local desc = makeLabel(
        card,
        description,
        UDim2.new(0.42, 0, 0, 0),
        UDim2.new(0.56, -8, 1, 0),
        10,
        Color3.fromRGB(195, 200, 220)
    )
    desc.TextXAlignment = Enum.TextXAlignment.Right
end

commandCard("!Freeze", "Toggle visual status", 235)
commandCard("!Acpt", "Accept animation demo", 278)
commandCard("!AddFruit name", "Fruit display demo", 321)

makeLabel(
    Content,
    "Local visual simulations only.",
    UDim2.fromOffset(0, 366),
    UDim2.new(1, 0, 0, 18),
    10,
    Color3.fromRGB(135, 140, 165)
)

-- CHAT COMMANDS
local frozen = false
local lastCommandAt = 0

local function processCommand(message)
    if type(message) ~= "string" then return end
    if os.clock() - lastCommandAt < 0.2 then return end

    local command = message:match("^%s*(.-)%s*$")
    local lower = string.lower(command)

    if lower == "!freeze" then
        frozen = not frozen

        if frozen then
            notify("SUCCESS • Freeze visual ON", Color3.fromRGB(100, 220, 255))
        else
            notify("SUCCESS • Freeze visual OFF", Color3.fromRGB(180, 160, 255))
        end

    elseif lower == "!acpt" then
        notify("SUCCESS • Accept animation shown", Color3.fromRGB(100, 240, 170))

    elseif lower:sub(1, 10) == "!addfruit " then
        local fruitName = command:sub(11):match("^%s*(.-)%s*$")

        if fruitName == "" then
            notify("Enter a fruit name!", Color3.fromRGB(255, 190, 100))
        else
            notify("SUCCESS • Fruit preview: " .. fruitName, Color3.fromRGB(255, 130, 210))
        end
    else
        return
    end

    lastCommandAt = os.clock()
end

if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
    TextChatService.MessageReceived:Connect(function(message)
        if message.TextSource
        and message.TextSource.UserId == Player.UserId then
            processCommand(message.Text)
        end
    end)
else
    Player.Chatted:Connect(processCommand)
end

-- MINIMIZE CIRCLE
local Circle = Instance.new("TextButton")
Circle.Size = UDim2.fromOffset(58, 58)
Circle.Position = UDim2.new(0.85, 0, 0.75, 0)
Circle.BackgroundColor3 = Color3.fromRGB(15, 18, 35)
Circle.Text = "FT"
Circle.TextColor3 = Color3.new(1, 1, 1)
Circle.TextSize = 17
Circle.Font = Enum.Font.GothamBlack
Circle.Visible = false
Circle.Parent = GUI
corner(Circle, 50)
stroke(Circle, 2)

local CircleScale = Instance.new("UIScale")
CircleScale.Parent = Circle

local function minimize()
    tween(MainScale, {Scale = 0.75}, 0.2)
    task.wait(0.2)
    Main.Visible = false
    Circle.Visible = true
    CircleScale.Scale = 0.5
    tween(CircleScale, {Scale = 1}, 0.3)
end

local function restore()
    Circle.Visible = false
    Main.Visible = true
    MainScale.Scale = 0.75
    tween(MainScale, {Scale = 1}, 0.3)
end

Minimize.MouseButton1Click:Connect(minimize)
Circle.MouseButton1Click:Connect(restore)

Close.MouseButton1Click:Connect(function()
    tween(MainScale, {Scale = 0.7}, 0.2)
    task.wait(0.2)
    GUI:Destroy()
end)

-- DRAGGING
local function makeDraggable(object, handle)
    local dragging = false
    local dragStart
    local startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            dragStart = input.Position
            startPosition = object.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

makeDraggable(Main, Header)
makeDraggable(Circle, Circle)

notify("READY • Enter a command in chat", Color3.fromRGB(100, 220, 255))
