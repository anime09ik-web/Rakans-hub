-- Rakan Hub — Standalone Mobile UI
-- Install as a LocalScript in StarterPlayer > StarterPlayerScripts.
-- This is a legitimate Roblox Studio utility UI; it does not execute exploit code.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local GUI_NAME = "RakansHubStandalone"
local existing = playerGui:FindFirstChild(GUI_NAME)
if existing then existing:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = GUI_NAME
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local scale = Instance.new("UIScale")
scale.Scale = UserInputService.TouchEnabled and 0.92 or 1
scale.Parent = screenGui

local function make(className, props, parent)
    local obj = Instance.new(className)
    for key, value in pairs(props) do obj[key] = value end
    obj.Parent = parent
    return obj
end

local panel = make("Frame", {
    Name = "Panel",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(340, 390),
    BackgroundColor3 = Color3.fromRGB(20, 19, 29),
    BorderSizePixel = 0,
}, screenGui)
make("UICorner", {CornerRadius = UDim.new(0, 16)}, panel)
make("UIStroke", {Color = Color3.fromRGB(120, 91, 190), Thickness = 1.4, Transparency = 0.2}, panel)

local header = make("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = Color3.fromRGB(35, 29, 49),
    BorderSizePixel = 0,
}, panel)
make("UICorner", {CornerRadius = UDim.new(0, 16)}, header)

make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(16, 0),
    Size = UDim2.new(1, -110, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "RAKAN HUB",
    TextColor3 = Color3.fromRGB(244, 239, 255),
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local closeButton = make("TextButton", {
    Name = "Close",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -12, 0.5, 0),
    Size = UDim2.fromOffset(34, 34),
    BackgroundColor3 = Color3.fromRGB(75, 52, 91),
    Text = "×",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 24,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = true,
}, header)
make("UICorner", {CornerRadius = UDim.new(0, 10)}, closeButton)

local minimizeButton = make("TextButton", {
    Name = "Minimize",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -54, 0.5, 0),
    Size = UDim2.fromOffset(34, 34),
    BackgroundColor3 = Color3.fromRGB(75, 52, 91),
    Text = "—",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 20,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = true,
}, header)
make("UICorner", {CornerRadius = UDim.new(0, 10)}, minimizeButton)

local content = make("Frame", {
    Name = "Content",
    Position = UDim2.fromOffset(14, 72),
    Size = UDim2.new(1, -28, 1, -86),
    BackgroundTransparency = 1,
}, panel)

local tabs = make("Frame", {
    Size = UDim2.new(1, 0, 0, 38),
    BackgroundTransparency = 1,
}, content)
local tabLayout = make("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, tabs)

local pages = make("Frame", {
    Position = UDim2.fromOffset(0, 48),
    Size = UDim2.new(1, 0, 1, -48),
    BackgroundTransparency = 1,
}, content)

local function newPage(name)
    return make("Frame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false,
    }, pages)
end

local homePage = newPage("Home")
local performancePage = newPage("Performance")
local aboutPage = newPage("About")

local function addLabel(parent, text, y, height)
    return make("TextLabel", {
        Position = UDim2.fromOffset(2, y),
        Size = UDim2.new(1, -4, 0, height or 44),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        Text = text,
        TextColor3 = Color3.fromRGB(222, 215, 235),
        TextSize = 14,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }, parent)
end

addLabel(homePage, "Welcome. Choose a section above to manage the hub.", 8, 58)
addLabel(homePage, "Mobile controls are supported. Drag the header to move the window.", 72, 58)

local status = addLabel(performancePage, "Visual settings are currently unchanged.", 8, 48)
local originalLighting = {
    GlobalShadows = Lighting.GlobalShadows,
    EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
    EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
}
local reduced = false

local function addActionButton(parent, text, y, callback)
    local button = make("TextButton", {
        Position = UDim2.fromOffset(2, y),
        Size = UDim2.new(1, -4, 0, 42),
        BackgroundColor3 = Color3.fromRGB(75, 54, 105),
        Text = text,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 14,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = true,
    }, parent)
    make("UICorner", {CornerRadius = UDim.new(0, 10)}, button)
    button.Activated:Connect(callback)
    return button
end

addActionButton(performancePage, "Toggle Local Visual Reduction", 66, function()
    reduced = not reduced
    if reduced then
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        status.Text = "Local visual reduction is ON."
    else
        for property, value in pairs(originalLighting) do
            Lighting[property] = value
        end
        status.Text = "Original visual settings restored."
    end
end)

addActionButton(performancePage, "Restore Original Visual Settings", 116, function()
    reduced = false
    for property, value in pairs(originalLighting) do
        Lighting[property] = value
    end
    status.Text = "Original visual settings restored."
end)

addLabel(aboutPage, "Rakan Hub — standalone mobile-friendly interface.", 8, 44)
addLabel(aboutPage, "Built for Roblox Studio LocalScript use. No executor or remote code loader is included.", 58, 74)

local tabButtons = {}
local function showPage(pageName)
    for name, page in pairs({Home = homePage, Performance = performancePage, About = aboutPage}) do
        page.Visible = (name == pageName)
    end
    for name, button in pairs(tabButtons) do
        button.BackgroundColor3 = name == pageName
            and Color3.fromRGB(111, 79, 151)
            or Color3.fromRGB(48, 40, 62)
    end
end

for index, name in ipairs({"Home", "Performance", "About"}) do
    local button = make("TextButton", {
        Name = name .. "Tab",
        Size = UDim2.new(1/3, -5, 1, 0),
        BackgroundColor3 = Color3.fromRGB(48, 40, 62),
        Text = name,
        TextColor3 = Color3.fromRGB(245, 240, 255),
        TextSize = 13,
        Font = Enum.Font.GothamSemibold,
        LayoutOrder = index,
        AutoButtonColor = true,
    }, tabs)
    make("UICorner", {CornerRadius = UDim.new(0, 9)}, button)
    tabButtons[name] = button
    button.Activated:Connect(function() showPage(name) end)
end
showPage("Home")

local minimized = false
minimizeButton.Activated:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    panel.Size = minimized and UDim2.fromOffset(340, 58) or UDim2.fromOffset(340, 390)
    minimizeButton.Text = minimized and "+" or "—"
end)

closeButton.Activated:Connect(function()
    for property, value in pairs(originalLighting) do
        Lighting[property] = value
    end
    screenGui:Destroy()
end)

-- Header dragging supports both touch and mouse.
local dragging = false
local dragInput, dragStart, startPosition
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = panel.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)