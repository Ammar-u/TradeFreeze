--// FREEZE TRADE BY AMMAR
--// Local GUI + visual command simulations only.
--// Does NOT freeze players, accept real trades, or grant inventory items.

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
GUI.Parent = PlayerGui

local function tween(object, properties, duration, style)
    local t = TweenService:Create(
        object,
        TweenInfo.new(duration or 0.3, style or Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        properties
    )
    t:Play()
    return t
end

local function corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 12)
    c.Parent = object
    return c
end

local function gradient(object)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 220, 255)),
        ColorSequenceKeypoint.new(0.35, Color3.fromRGB(125, 70, 255)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(255, 65, 190)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 220, 255))
    })
    g.Parent = object

    task.spawn(function()
        while object.Parent do
            tween(g, {Rotation = g.Rotation + 360}, 7, Enum.EasingStyle.Linear)
            task.wait(7)
        end
    end)

    return g
end

local function stroke(object, thickness)
    local s = Instance.new("UIStroke")
    s.Thickness = thickness or 1.5
    s.Transparency = 0.1
    s.Parent = object
    gradient(s)
    return s
end

-- Main window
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

local Scale = Instance.new("UIScale")
Scale.Scale = 0.85
Scale.Parent = Main
tween(Scale, {Scale = 1}, 0.45)

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 65)
Header.BackgroundColor3 = Color3.fromRGB(19, 22, 42)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderGradient = Instance.new("UIGradient")
HeaderGradient.Color = ColorSequence.new({
    Color3.fromRGB(16, 75, 105),
    Color3.fromRGB(55, 32, 100),
    Color3.fromRGB(100, 30, 85)
})
HeaderGradient.Parent = Header
task.spawn(function()
    while Header.Parent do
        tween(HeaderGradient, {Rotation = HeaderGradient.Rotation + 360}, 10, Enum.EasingStyle.Linear)
        task.wait(10)
    end
end)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.fromOffset(18, 0)
Title.BackgroundTransparency = 1
Title.Text = "FREEZE TRADE"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 22
Title.Font = Enum.Font.GothamBlack
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local By = Instance.new("TextLabel")
By.Size = UDim2.new(1, -100, 0, 18)
By.Position = UDim2.fromOffset(19, 39)
By.BackgroundTransparency = 1
By.Text = "BY AMMAR"
By.TextColor3 = Color3.fromRGB(180, 185, 220)
By.TextSize = 10
By.Font = Enum.Font.GothamBold
By.TextXAlignment = Enum.TextXAlignment.Left
By.Parent = Header

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(34, 34)
Minimize.Position = UDim2.new(1, -80, 0, 15)
Minimize.BackgroundColor3 = Color3.fromRGB(35, 39, 65)
Minimize.Text = "—"
Minimize.TextColor3 = Color3.new(1, 1, 1)
Minimize.TextSize = 20
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = Header
corner(Minimize, 10)

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(34, 34)
Close.Position = UDim2.new(1, -40, 0, 15)
Close.BackgroundColor3 = Color3.fromRGB(120, 38, 65)
Close.Text = "×"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.TextSize = 22
Close.Font = Enum.Font.GothamBold
Close.Parent = Header
corner(Close, 10)

-- Background particles
for i = 1, 16 do
    local particle = Instance.new("Frame")
    local size = math.random(3, 6)
    particle.Size = UDim2.fromOffset(size, size)
    particle.Position = UDim2.new(math.random(), 0, math.random(), 0)
    particle.BackgroundColor3 = ({
        Color3.fromRGB(0, 220, 255),
        Color3.fromRGB(175, 80, 255),
        Color3.fromRGB(255, 80, 190)
    })[math.random(1, 3)]
    particle.BackgroundTransparency = 0.45
    particle.BorderSizePixel = 0
    particle.ZIndex = 0
    particle.Parent = Main
    corner(particle, 10)

    task.spawn(function()
        while particle.Parent do
            local x = math.random(5, 95) / 100
            local y = math.random(10, 90) / 100
            tween(particle, {
                Position = UDim2.new(x, 0, y, 0),
                BackgroundTransparency = 0.8
            }, math.random(3, 6), Enum.EasingStyle.Sine)
            task.wait(math.random(3, 6))
            if particle.Parent then
                tween(particle, {BackgroundTransparency = 0.35}, 1)
            end
        end
    end)
end

-- Content
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -28, 1, -82)
Content.Position = UDim2.fromOffset(14, 72)
Content.BackgroundTransparency = 1
Content.Parent = Main

local function label(text, y, height, color, size)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, height)
    l.Position = UDim2.fromOffset(0, y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or Color3.fromRGB(230, 232, 255)
    l.TextSize = size or 13
    l.Font = Enum.Font.GothamBold
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = Content
    return l
end

label("PLAYER USERNAME", 5, 20)

local Username = Instance.new("TextBox")
Username.Size = UDim2.new(1, 0, 0, 40)
Username.Position = UDim2.fromOffset(0, 28)
Username.BackgroundColor3 = Color3.fromRGB(24, 28, 49)
Username.PlaceholderText = "Enter player username..."
Username.Text = ""
Username.TextColor3 = Color3.new(1, 1, 1)
Username.PlaceholderColor3 = Color3.fromRGB(130, 140, 170)
Username.TextSize = 13
Username.Font = Enum.Font.Gotham
Username.ClearTextOnFocus = false
Username.Parent = Content
corner(Username, 10)
stroke(Username, 1)

local Profile = Instance.new("Frame")
Profile.Size = UDim2.new(1, 0, 0, 85)
Profile.Position = UDim2.fromOffset(0, 80)
Profile.BackgroundColor3 = Color3.fromRGB(22, 26, 45)
Profile.Parent = Content
corner(Profile, 12)

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.fromOffset(62, 62)
Avatar.Position = UDim2.fromOffset(12, 11)
Avatar.BackgroundColor3 = Color3.fromRGB(35, 40, 65)
Avatar.Image = ""
Avatar.Parent = Profile
corner(Avatar, 12)

local PlayerName = Instance.new("TextLabel")
PlayerName.Size = UDim2.new(1, -90, 0, 25)
PlayerName.Position = UDim2.fromOffset(85, 16)
PlayerName.BackgroundTransparency = 1
PlayerName.Text = "No player selected"
PlayerName.TextColor3 = Color3.new(1, 1, 1)
PlayerName.TextSize = 14
PlayerName.Font = Enum.Font.GothamBold
PlayerName.TextXAlignment = Enum.TextXAlignment.Left
PlayerName.Parent = Profile

local Connection = Instance.new("TextLabel")
Connection.Size = UDim2.new(1, -90, 0, 20)
Connection.Position = UDim2.fromOffset(85, 43)
Connection.BackgroundTransparency = 1
Connection.Text = "● Not selected"
Connection.TextColor3 = Color3.fromRGB(160, 160, 180)
Connection.TextSize = 11
Connection.Font = Enum.Font.Gotham
Connection.TextXAlignment = Enum.TextXAlignment.Left
Connection.Parent = Profile

local function findPlayer(name)
    name = string.lower(name)
    for _, p in ipairs(Players:GetPlayers()) do
        if string.lower(p.Name) == name or string.lower(p.DisplayName) == name then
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

    PlayerName.Text = target.DisplayName .. "  (@" .. target.Name .. ")"
    Connection.Text = "● Connected to this server"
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

-- Status
local Status = label("READY • Waiting for command", 180, 30, Color3.fromRGB(100, 220, 255), 12)

local function notify(message, color)
    Status.Text = message
    Status.TextColor3 = color or Color3.fromRGB(100, 240, 190)
    Status.TextTransparency = 1
    tween(Status, {TextTransparency = 0}, 0.25)
end

-- Command guide
label("CHAT COMMANDS", 220, 22, Color3.fromRGB(180, 160, 255), 12)

local function commandCard(command, description, y)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 38)
    card.Position = UDim2.fromOffset(0, y)
    card.BackgroundColor3 = Color3.fromRGB(23, 27, 47)
    card.Parent = Content
    corner(card, 9)

    local c = Instance.new("TextLabel")
    c.Size = UDim2.new(0.38, 0, 1, 0)
    c.Position = UDim2.fromOffset(10, 0)
    c.BackgroundTransparency = 1
    c.Text = command
    c.TextColor3 = Color3.fromRGB(100, 220, 255)
    c.TextSize = 12
    c.Font = Enum.Font.GothamBold
    c.TextXAlignment = Enum.TextXAlignment.Left
    c.Parent = card

    local d = Instance.new("TextLabel")
    d.Size = UDim2.new(0.62, -10, 1, 0)
    d.Position = UDim2.new(0.38, 0, 0, 0)
    d.BackgroundTransparency = 1
    d.Text = description
    d.TextColor3 = Color3.fromRGB(195, 200, 220)
    d.TextSize = 10
    d.Font = Enum.Font.Gotham
    d.TextXAlignment = Enum.TextXAlignment.Right
    d.Parent = card
end

commandCard("!Freeze", "Toggle visual status", 247)
commandCard("!Acpt", "Accept animation demo", 291)
commandCard("!AddFruit name", "Fruit display demo", 335)

local Footer = label("Commands are local visual simulations.", 389, 20,
    Color3.fromRGB(135, 140, 165), 10)

-- Command processing
local frozen = false
local lastCommandAt = 0

local function processCommand(message)
    if type(message) ~= "string" then return end
    if os.clock() - lastCommandAt < 0.15 then return end

    local text = message:match("^%s*(.-)%s*$")
    local lower = string.lower(text)

    if lower == "!freeze" then
        frozen = not frozen
        if frozen then
            notify("SUCCESS • Freeze visual enabled", Color3.fromRGB(100, 220, 255))
        else
            notify("SUCCESS • Freeze visual disabled", Color3.fromRGB(180, 160, 255))
        end
        lastCommandAt = os.clock()

    elseif lower == "!acpt" then
        notify("SUCCESS • Accept animation displayed", Color3.fromRGB(100, 240, 170))
        lastCommandAt = os.clock()

    elseif lower:sub(1, 10) == "!addfruit " then
        local fruitName = text:sub(11):match("^%s*(.-)%s*$")
        if fruitName == "" then
            notify("Type a fruit name after !AddFruit", Color3.fromRGB(255, 190, 100))
        else
            notify("SUCCESS • Fruit preview: " .. fruitName, Color3.fromRGB(255, 130, 210))
        end
        lastCommandAt = os.clock()
    end
end

-- Use one chat event depending on the active chat system.
if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
    TextChatService.MessageReceived:Connect(function(message)
        if message.TextSource and message.TextSource.UserId == Player.UserId then
            processCommand(message.Text)
        end
    end)
else
    Player.Chatted:Connect(processCommand)
end

-- Minimize circle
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
    tween(Scale, {Scale = 0.75}, 0.18)
    task.wait(0.18)
    Main.Visible = false
    Circle.Visible = true
    CircleScale.Scale = 0.5
    tween(CircleScale, {Scale = 1}, 0.3)
end

local function restore()
    Circle.Visible = false
    Main.Visible = true
    Scale.Scale = 0.75
    tween(Scale, {Scale = 1}, 0.3)
end

Minimize.MouseButton1Click:Connect(minimize)
Circle.MouseButton1Click:Connect(restore)

Close.MouseButton1Click:Connect(function()
    tween(Scale, {Scale = 0.7}, 0.2)
    task.wait(0.2)
    GUI:Destroy()
end)

-- Drag main window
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
