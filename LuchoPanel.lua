--==================================================
--          LUCHOPANEL V5 - ZEROPANEL STYLE
--          100% GRATIS • MODULES + MARKS + FPS + CMD
--          CREADORES: luchoowlln2 & mateotungtung
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local TeleportService = game:GetService("TeleportService")

local player = Players.LocalPlayer

-- CONFIGURATION (TEMAS Y COLORES DINÁMICOS)
local ACCENT = Color3.fromRGB(155, 65, 255)
local DARK = Color3.fromRGB(14, 16, 22)
local PANEL = Color3.fromRGB(20, 23, 31)
local CARD = Color3.fromRGB(26, 30, 40)
local WHITE = Color3.fromRGB(242, 245, 250)
local MUTED = Color3.fromRGB(145, 152, 168)
local DISCORD_CONTACT = "luchoowlln2"
local currentThemeName = "Purple Skull"
local activeNav = "Home"

local themedInstances = {
    accentFill = {},
    accentText = {},
    accentStroke = {},
    darkFill = {},
    panelFill = {},
    cardFill = {},
    navButtons = {}
}

local function registerTheme(role, obj)
    if themedInstances[role] then
        table.insert(themedInstances[role], obj)
    end
end

-- MARKS CONFIGURATION
local savedPoints = {}
local MAX_POINTS = 10

-- MODULES
local modules = {
    {
        name = "Aimbot Universal",
        description = "FOXRAKA - Aimbot Universal",
        tag = "AIM / COMBAT",
        url = "https://raw.githubusercontent.com/FOXRAKA/AIMBOT-UNIVERSAL-/refs/heads/main/aimbot"
    },
    {
        name = "Hypershot Hub",
        description = "Hitbox / Bring Players / Gun Mods",
        tag = "HUB / MODS",
        url = "https://www.rblxscripts.net/raw/hypershot-tbao-hub-hitbox-expander-bring-players-gun-mods-lo-d674ccc0"
    },
    {
        name = "Natural Disaster",
        description = "Natural Disaster Survival Hub",
        tag = "SURVIVAL",
        url = "https://www.rblxscripts.net/raw/natural-disaster-survival-script-fe-d776d02b"
    },
    {
        name = "Infinity Yield",
        description = "PetewareServices - Developer Toolbox",
        tag = "ADMIN / TOOLS",
        url = "https://raw.githubusercontent.com/PetewareServices/Developer-Toolbox/refs/heads/main/main.lua",
        owner = "PetewareServices"
    }
}

-- MODULE MANAGER - V5
local moduleLogs = {}
local moduleStatus = {}
for _, module in ipairs(modules) do
    moduleStatus[module.name] = "Disponible"
end

local function addModuleLog(message)
    table.insert(moduleLogs, 1, os.date("%H:%M:%S") .. " - " .. message)
    if #moduleLogs > 30 then
        table.remove(moduleLogs)
    end
end

-- CLEAN OLD GUI
if CoreGui:FindFirstChild("LuchoPanel") then
    CoreGui.LuchoPanel:Destroy()
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "LuchoPanel"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

-- HELPERS
local function create(class, props, parent)
    local obj = Instance.new(class)

    for k, v in pairs(props) do
        obj[k] = v
    end

    obj.Parent = parent
    return obj
end

local function round(obj, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, obj)
end

local function outline(obj, color, transparency, themeRole)
    local stroke = create("UIStroke", {
        Color = color,
        Transparency = transparency or 0,
        Thickness = 1
    }, obj)

    if themeRole then
        registerTheme(themeRole, stroke)
    end

    return stroke
end

local function tween(obj, duration, properties)
    local animation = TweenService:Create(
        obj,
        TweenInfo.new(
            duration,
            Enum.EasingStyle.Quad,
            Enum.EasingDirection.Out
        ),
        properties
    )

    animation:Play()
    return animation
end

-- MAIN WINDOW
local main = create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(760, 490),
    Position = UDim2.new(0.5, -380, 0.5, -245),
    BackgroundColor3 = DARK,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, gui)

registerTheme("darkFill", main)
round(main, 12)
outline(main, Color3.fromRGB(45, 50, 64), 0.25)

-- SUBTLE DIAGONAL ACCENT STRIPES
local bgDecor = create("Frame", {
    Name = "BgDecor",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    ZIndex = 1
}, main)

local stripe1 = create("Frame", {
    Size = UDim2.fromOffset(42, 750),
    Position = UDim2.new(0.26, 0, -0.2, 0),
    Rotation = 24,
    BackgroundColor3 = WHITE,
    BackgroundTransparency = 0.975,
    BorderSizePixel = 0,
    ZIndex = 1
}, bgDecor)

local stripe2 = create("Frame", {
    Size = UDim2.fromOffset(18, 750),
    Position = UDim2.new(0.33, 0, -0.2, 0),
    Rotation = 24,
    BackgroundColor3 = ACCENT,
    BackgroundTransparency = 0.94,
    BorderSizePixel = 0,
    ZIndex = 1
}, bgDecor)
registerTheme("accentFill", stripe2)

-- TOP BAR / HEADER
local header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 52),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0,
    ZIndex = 3
}, main)

registerTheme("panelFill", header)
round(header, 12)

local headerBottomLine = create("Frame", {
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BackgroundColor3 = Color3.fromRGB(40, 45, 58),
    BorderSizePixel = 0,
    ZIndex = 4
}, header)

-- LOGO BADGE
local logoBox = create("Frame", {
    Position = UDim2.fromOffset(14, 10),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = CARD,
    BorderSizePixel = 0,
    ZIndex = 4
}, header)

registerTheme("cardFill", logoBox)
round(logoBox, 8)
outline(logoBox, ACCENT, 0.45, "accentStroke")

local skullIcon = create("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "☠",
    TextColor3 = ACCENT,
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    ZIndex = 5
}, logoBox)
registerTheme("accentText", skullIcon)

local title = create("TextLabel", {
    Position = UDim2.fromOffset(54, 11),
    Size = UDim2.fromOffset(165, 30),
    BackgroundTransparency = 1,
    Text = "LuchoPANEL",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4
}, header)

local versionBadge = create("TextLabel", {
    Position = UDim2.fromOffset(182, 17),
    Size = UDim2.fromOffset(75, 20),
    BackgroundTransparency = 1,
    Text = "v5.0 • FREE",
    TextColor3 = MUTED,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4
}, header)

local themeTag = create("TextLabel", {
    Position = UDim2.new(1, -205, 0, 13),
    Size = UDim2.fromOffset(115, 26),
    BackgroundColor3 = CARD,
    Text = "● " .. currentThemeName,
    TextColor3 = ACCENT,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    BorderSizePixel = 0,
    ZIndex = 4
}, header)
registerTheme("cardFill", themeTag)
registerTheme("accentText", themeTag)
round(themeTag, 6)
outline(themeTag, ACCENT, 0.65, "accentStroke")

-- MINIMIZE & CLOSE
local minimize = create("TextButton", {
    Position = UDim2.new(1, -80, 0, 13),
    Size = UDim2.fromOffset(28, 26),
    BackgroundColor3 = CARD,
    Text = "−",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    BorderSizePixel = 0,
    ZIndex = 4
}, header)
registerTheme("cardFill", minimize)
round(minimize, 6)

local close = create("TextButton", {
    Position = UDim2.new(1, -44, 0, 13),
    Size = UDim2.fromOffset(28, 26),
    BackgroundColor3 = CARD,
    Text = "×",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    BorderSizePixel = 0,
    ZIndex = 4
}, header)
registerTheme("cardFill", close)
round(close, 6)

close.MouseEnter:Connect(function()
    tween(close, 0.14, { BackgroundColor3 = Color3.fromRGB(205, 55, 75) })
end)
close.MouseLeave:Connect(function()
    tween(close, 0.14, { BackgroundColor3 = CARD })
end)

-- SIDEBAR
local sidebar = create("Frame", {
    Position = UDim2.fromOffset(0, 52),
    Size = UDim2.new(0, 185, 1, -52),
    BackgroundColor3 = PANEL,
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    ZIndex = 2
}, main)

registerTheme("panelFill", sidebar)

local sidebarRightLine = create("Frame", {
    Position = UDim2.new(1, -1, 0, 0),
    Size = UDim2.new(0, 1, 1, 0),
    BackgroundColor3 = Color3.fromRGB(36, 40, 52),
    BorderSizePixel = 0,
    ZIndex = 3
}, sidebar)

-- CONTENT AREA
local content = create("Frame", {
    Position = UDim2.fromOffset(198, 64),
    Size = UDim2.new(1, -210, 1, -76),
    BackgroundTransparency = 1,
    ZIndex = 2
}, main)

local status = create("TextLabel", {
    Position = UDim2.new(0, 0, 1, -22),
    Size = UDim2.new(1, 0, 0, 20),
    BackgroundTransparency = 1,
    Text = "● LuchoPANEL v5.0 • 100% Gratis • luchoowlln2 & mateotungtung",
    TextColor3 = MUTED,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3
}, content)

local fpsConnection
local descendantConnection
local cmdNoclipConn = nil
local cmdNoclipEnabled = false
local cmdFlyConn = nil
local cmdFlyBodyVel = nil
local cmdFlyBodyGyro = nil
local cmdFlyEnabled = false
local cmdFlySpeed = 50
local cmdInfJumpConn = nil
local cmdBangConn = nil
local cmdBangEnabled = false
local cmdBangTargetName = nil
local cmdJerkConn = nil
local cmdJerkEnabled = false
local cmdJerkAnimTrack = nil
local viewingPlayerName = nil

local function stopJerkLoop()
    cmdJerkEnabled = false
    if cmdJerkConn then
        cmdJerkConn:Disconnect()
        cmdJerkConn = nil
    end
    if cmdJerkAnimTrack then
        pcall(function()
            cmdJerkAnimTrack:Stop()
            cmdJerkAnimTrack:Destroy()
        end)
        cmdJerkAnimTrack = nil
    end
end

local function setCameraView(targetPlayer)
    local cam = Workspace.CurrentCamera
    if not cam then return false end

    if not targetPlayer then
        viewingPlayerName = nil
        local myChar = player.Character
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        if myHum then
            cam.CameraType = Enum.CameraType.Custom
            cam.CameraSubject = myHum
        end
        return true
    end

    local tgtChar = targetPlayer.Character
    local tgtHum = tgtChar and tgtChar:FindFirstChildOfClass("Humanoid")
    if tgtHum then
        viewingPlayerName = targetPlayer.Name
        cam.CameraType = Enum.CameraType.Custom
        cam.CameraSubject = tgtHum
        return true
    end

    return false
end

local function clearContent()
    if fpsConnection then
        fpsConnection:Disconnect()
        fpsConnection = nil
    end

    for _, child in ipairs(content:GetChildren()) do
        if child ~= status then
            child:Destroy()
        end
    end
end

close.MouseButton1Click:Connect(function()
    if fpsConnection then
        fpsConnection:Disconnect()
        fpsConnection = nil
    end
    if descendantConnection then
        descendantConnection:Disconnect()
        descendantConnection = nil
    end
    if cmdNoclipConn then
        cmdNoclipConn:Disconnect()
        cmdNoclipConn = nil
    end
    if cmdFlyConn then
        cmdFlyConn:Disconnect()
        cmdFlyConn = nil
    end
    if cmdFlyBodyVel then
        cmdFlyBodyVel:Destroy()
        cmdFlyBodyVel = nil
    end
    if cmdFlyBodyGyro then
        cmdFlyBodyGyro:Destroy()
        cmdFlyBodyGyro = nil
    end
    if cmdInfJumpConn then
        cmdInfJumpConn:Disconnect()
        cmdInfJumpConn = nil
    end
    if cmdBangConn then
        cmdBangConn:Disconnect()
        cmdBangConn = nil
    end
    stopJerkLoop()
    setCameraView(nil)

    tween(main, 0.18, { Size = UDim2.fromOffset(0, 0) })
    task.wait(0.2)
    gui:Destroy()
end)

-- BUTTON HELPER
local function makeButton(parent, text, position, size, callback)
    local button = create("TextButton", {
        Position = position,
        Size = size,
        BackgroundColor3 = CARD,
        Text = text,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = 4
    }, parent)

    registerTheme("cardFill", button)
    round(button, 7)

    local border = outline(button, ACCENT, 0.65, "accentStroke")

    button.MouseEnter:Connect(function()
        tween(button, 0.14, { BackgroundColor3 = Color3.fromRGB(38, 44, 58) })
        tween(border, 0.14, { Transparency = 0.15, Thickness = 1.3 })
    end)

    button.MouseLeave:Connect(function()
        tween(button, 0.14, { BackgroundColor3 = CARD })
        tween(border, 0.14, { Transparency = 0.65, Thickness = 1 })
    end)

    button.MouseButton1Down:Connect(function()
        tween(button, 0.07, { Size = size - UDim2.fromOffset(3, 2) })
    end)

    button.MouseButton1Up:Connect(function()
        tween(button, 0.09, { Size = size })
    end)

    button.MouseButton1Click:Connect(callback)

    return button
end

-- SIDEBAR NAV BUTTON HELPER
local function makeNavButton(id, iconText, labelText, yPos, callback)
    local navBtn = create("TextButton", {
        Position = UDim2.fromOffset(10, yPos),
        Size = UDim2.new(1, -20, 0, 36),
        BackgroundColor3 = (activeNav == id) and CARD or Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = (activeNav == id) and 0.1 or 1,
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = 3
    }, sidebar)

    round(navBtn, 8)
    local navStroke = outline(navBtn, ACCENT, (activeNav == id) and 0.45 or 1, "accentStroke")

    local iconLbl = create("TextLabel", {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.fromOffset(22, 36),
        BackgroundTransparency = 1,
        Text = iconText,
        TextColor3 = (activeNav == id) and ACCENT or MUTED,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        ZIndex = 4
    }, navBtn)

    local textLbl = create("TextLabel", {
        Position = UDim2.fromOffset(38, 0),
        Size = UDim2.new(1, -44, 1, 0),
        BackgroundTransparency = 1,
        Text = labelText,
        TextColor3 = (activeNav == id) and WHITE or MUTED,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, navBtn)

    table.insert(themedInstances.navButtons, {
        id = id,
        btn = navBtn,
        stroke = navStroke,
        icon = iconLbl,
        label = textLbl
    })

    navBtn.MouseButton1Click:Connect(function()
        activeNav = id
        for _, item in ipairs(themedInstances.navButtons) do
            local isSelected = (item.id == activeNav)
            item.btn.BackgroundColor3 = CARD
            item.btn.BackgroundTransparency = isSelected and 0.1 or 1
            item.stroke.Transparency = isSelected and 0.45 or 1
            item.icon.TextColor3 = isSelected and ACCENT or MUTED
            item.label.TextColor3 = isSelected and WHITE or MUTED
        end
        callback()
    end)

    return navBtn
end

-- FUNCIÓN PARA APLICAR TEMA / COLORES EN VIVO
local function applyTheme(themeName, newAccent, newDark, newPanel, newCard)
    currentThemeName = themeName or currentThemeName
    ACCENT = newAccent or ACCENT
    DARK = newDark or DARK
    PANEL = newPanel or PANEL
    CARD = newCard or CARD

    for i = #themedInstances.darkFill, 1, -1 do
        local obj = themedInstances.darkFill[i]
        if obj and obj.Parent then
            obj.BackgroundColor3 = DARK
        else
            table.remove(themedInstances.darkFill, i)
        end
    end

    for i = #themedInstances.panelFill, 1, -1 do
        local obj = themedInstances.panelFill[i]
        if obj and obj.Parent then
            obj.BackgroundColor3 = PANEL
        else
            table.remove(themedInstances.panelFill, i)
        end
    end

    for i = #themedInstances.cardFill, 1, -1 do
        local obj = themedInstances.cardFill[i]
        if obj and obj.Parent then
            obj.BackgroundColor3 = CARD
        else
            table.remove(themedInstances.cardFill, i)
        end
    end

    for i = #themedInstances.accentFill, 1, -1 do
        local obj = themedInstances.accentFill[i]
        if obj and obj.Parent then
            obj.BackgroundColor3 = ACCENT
        else
            table.remove(themedInstances.accentFill, i)
        end
    end

    for i = #themedInstances.accentText, 1, -1 do
        local obj = themedInstances.accentText[i]
        if obj and obj.Parent then
            obj.TextColor3 = ACCENT
        else
            table.remove(themedInstances.accentText, i)
        end
    end

    for i = #themedInstances.accentStroke, 1, -1 do
        local obj = themedInstances.accentStroke[i]
        if obj and obj.Parent then
            obj.Color = ACCENT
        else
            table.remove(themedInstances.accentStroke, i)
        end
    end

    for _, item in ipairs(themedInstances.navButtons) do
        local isSelected = (item.id == activeNav)
        item.btn.BackgroundColor3 = CARD
        item.icon.TextColor3 = isSelected and ACCENT or MUTED
        item.label.TextColor3 = isSelected and WHITE or MUTED
    end

    themeTag.Text = "● " .. currentThemeName
    status.Text = "● Tema aplicado: " .. currentThemeName
end

-- CHARACTER HELPER
local function getRoot()
    local character = player.Character
    if not character then return nil end
    return character:FindFirstChild("HumanoidRootPart")
end

--==================================================
-- MARKS SYSTEM
--==================================================

local function showMarks()
    clearContent()

    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundTransparency = 1,
        Text = "Marks",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 21,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    create("TextLabel", {
        Position = UDim2.fromOffset(0, 28),
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Text = "Guardá posiciones actuales y teletransportate al instante.",
        TextColor3 = MUTED,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    makeButton(
        content,
        "+  SAVE CURRENT POSITION",
        UDim2.fromOffset(0, 56),
        UDim2.new(1, -6, 0, 34),
        function()
            if #savedPoints >= MAX_POINTS then
                status.Text = "● Límite de 10 puntos alcanzado"
                return
            end

            local root = getRoot()
            if not root then
                status.Text = "● No se encontró tu personaje"
                return
            end

            local pointNumber = #savedPoints + 1
            table.insert(savedPoints, {
                name = "Point " .. pointNumber,
                cframe = root.CFrame,
                position = root.Position
            })

            status.Text = "● Point " .. pointNumber .. " guardado"
            showMarks()
        end
    )

    local list = create("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 98),
        Size = UDim2.new(1, -6, 1, -130),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = ACCENT,
        CanvasSize = UDim2.fromOffset(0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ZIndex = 3
    }, content)

    registerTheme("panelFill", list)
    registerTheme("accentFill", list)
    round(list, 10)
    outline(list, ACCENT, 0.65, "accentStroke")

    create("UIListLayout", {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, list)

    create("UIPadding", {
        PaddingTop = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8)
    }, list)

    if #savedPoints == 0 then
        create("TextLabel", {
            Size = UDim2.new(1, -10, 0, 60),
            BackgroundTransparency = 1,
            Text = "No hay puntos guardados todavía.\nUsá SAVE CURRENT POSITION para marcar tu ubicación.",
            TextColor3 = MUTED,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            ZIndex = 4
        }, list)
    end

    for i, point in ipairs(savedPoints) do
        local index = i
        local card = create("Frame", {
            Size = UDim2.new(1, -6, 0, 56),
            BackgroundColor3 = CARD,
            BorderSizePixel = 0,
            LayoutOrder = index,
            ZIndex = 4
        }, list)

        registerTheme("cardFill", card)
        round(card, 8)
        outline(card, ACCENT, 0.72, "accentStroke")

        create("TextLabel", {
            Position = UDim2.fromOffset(12, 7),
            Size = UDim2.new(1, -150, 0, 18),
            BackgroundTransparency = 1,
            Text = point.name,
            TextColor3 = WHITE,
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5
        }, card)

        local pos = point.position
        create("TextLabel", {
            Position = UDim2.fromOffset(12, 28),
            Size = UDim2.new(1, -150, 0, 16),
            BackgroundTransparency = 1,
            Text = string.format("X: %.1f  Y: %.1f  Z: %.1f", pos.X, pos.Y, pos.Z),
            TextColor3 = MUTED,
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5
        }, card)

        makeButton(card, "TP", UDim2.new(1, -128, 0, 12), UDim2.fromOffset(50, 32), function()
            local root = getRoot()
            if not root then
                status.Text = "● No se encontró tu personaje"
                return
            end
            root.CFrame = point.cframe
            status.Text = "● Teletransportado a " .. point.name
        end)

        makeButton(card, "X", UDim2.new(1, -70, 0, 12), UDim2.fromOffset(50, 32), function()
            table.remove(savedPoints, index)
            for newIndex, savedPoint in ipairs(savedPoints) do
                savedPoint.name = "Point " .. newIndex
            end
            status.Text = "● Punto eliminado"
            showMarks()
        end)
    end

    status.Text = "● " .. #savedPoints .. "/" .. MAX_POINTS .. " puntos guardados"
end

--==================================================
-- MODULE DETAIL PAGE
--==================================================

local function showModule(module)
    clearContent()

    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundTransparency = 1,
        Text = module.name,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 21,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    create("TextLabel", {
        Position = UDim2.fromOffset(0, 28),
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Text = module.description .. "  •  Estado actual: " .. moduleStatus[module.name],
        TextColor3 = MUTED,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    local card = create("Frame", {
        Position = UDim2.fromOffset(0, 62),
        Size = UDim2.new(1, -6, 0, 155),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        ZIndex = 3
    }, content)

    registerTheme("panelFill", card)
    round(card, 10)
    outline(card, ACCENT, 0.55, "accentStroke")

    local ctrlTitle = create("TextLabel", {
        Position = UDim2.fromOffset(16, 14),
        Size = UDim2.new(1, -32, 0, 24),
        BackgroundTransparency = 1,
        Text = "MODULE CONTROL",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, card)
    registerTheme("accentText", ctrlTitle)

    create("TextLabel", {
        Position = UDim2.fromOffset(16, 42),
        Size = UDim2.new(1, -32, 0, 36),
        BackgroundTransparency = 1,
        Text = "Descarga y ejecuta este módulo de forma gratuita. El resultado y cualquier error quedan registrados en Module Logs.",
        TextColor3 = MUTED,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, card)

    makeButton(
        card,
        "▶  EJECUTAR MÓDULO",
        UDim2.fromOffset(16, 98),
        UDim2.new(1, -32, 0, 38),
        function()
            moduleStatus[module.name] = "Ejecutando..."
            status.Text = "● Descargando " .. module.name .. "..."
            addModuleLog("Ejecutando módulo: " .. module.name)

            task.spawn(function()
                local success, result = pcall(function()
                    local source = game:HttpGet(module.url)
                    assert(type(source) == "string" and #source > 0, "Código vacío")
                    local fn, err = loadstring(source)
                    assert(fn, err or "Error de compilación")
                    if module.owner then
                        return fn({ ["Owner"] = module.owner })
                    end
                    return fn()
                end)

                if success then
                    moduleStatus[module.name] = "Ejecutado"
                    status.Text = "● " .. module.name .. " ejecutado"
                    addModuleLog("Módulo ejecutado: " .. module.name)
                else
                    moduleStatus[module.name] = "Error"
                    status.Text = "● Error: " .. tostring(result)
                    addModuleLog("Error en " .. module.name .. ": " .. tostring(result))
                end
            end)
        end
    )
end

--==================================================
-- MODULE MANAGER - V5
--==================================================

local function showModules()
    clearContent()

    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundTransparency = 1,
        Text = "Module Manager",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 21,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    create("TextLabel", {
        Position = UDim2.fromOffset(0, 28),
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Text = "Administración de módulos, estado en tiempo real y registro de actividad.",
        TextColor3 = MUTED,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    local list = create("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 56),
        Size = UDim2.new(1, -6, 0, 232),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = ACCENT,
        CanvasSize = UDim2.fromOffset(0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ZIndex = 3
    }, content)

    registerTheme("panelFill", list)
    registerTheme("accentFill", list)
    round(list, 10)
    outline(list, ACCENT, 0.65, "accentStroke")

    create("UIListLayout", {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, list)

    create("UIPadding", {
        PaddingTop = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 8)
    }, list)

    for i, module in ipairs(modules) do
        local card = create("Frame", {
            Size = UDim2.new(1, -6, 0, 62),
            BackgroundColor3 = CARD,
            BorderSizePixel = 0,
            LayoutOrder = i,
            ZIndex = 4
        }, list)

        registerTheme("cardFill", card)
        round(card, 8)
        outline(card, ACCENT, 0.7, "accentStroke")

        create("TextLabel", {
            Position = UDim2.fromOffset(12, 8),
            Size = UDim2.new(1, -120, 0, 20),
            BackgroundTransparency = 1,
            Text = module.name .. "  [" .. module.tag .. "]",
            TextColor3 = WHITE,
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5
        }, card)

        create("TextLabel", {
            Position = UDim2.fromOffset(12, 31),
            Size = UDim2.new(1, -120, 0, 18),
            BackgroundTransparency = 1,
            Text = "Estado: " .. moduleStatus[module.name] .. " • " .. module.description,
            TextColor3 = MUTED,
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5
        }, card)

        makeButton(card, "DETAILS", UDim2.new(1, -96, 0, 15), UDim2.fromOffset(82, 32), function()
            showModule(module)
        end)
    end

    makeButton(content, "REFRESH MODULE LIST", UDim2.fromOffset(0, 298), UDim2.new(1, -6, 0, 34), function()
        showModules()
        status.Text = "● Lista de módulos actualizada"
        addModuleLog("Lista de módulos actualizada")
    end)

    makeButton(content, "VIEW MODULE LOGS", UDim2.fromOffset(0, 340), UDim2.new(1, -6, 0, 34), function()
        clearContent()

        create("TextLabel", {
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundTransparency = 1,
            Text = "Module Logs",
            TextColor3 = WHITE,
            Font = Enum.Font.GothamBold,
            TextSize = 21,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 3
        }, content)

        local logList = create("ScrollingFrame", {
            Position = UDim2.fromOffset(0, 42),
            Size = UDim2.new(1, -6, 0, 290),
            BackgroundColor3 = PANEL,
            BorderSizePixel = 0,
            ScrollBarThickness = 4,
            ScrollBarImageColor3 = ACCENT,
            CanvasSize = UDim2.fromOffset(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ZIndex = 3
        }, content)

        registerTheme("panelFill", logList)
        round(logList, 10)
        outline(logList, ACCENT, 0.65, "accentStroke")

        create("UIListLayout", {
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder
        }, logList)

        create("UIPadding", {
            PaddingTop = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10),
            PaddingBottom = UDim.new(0, 8)
        }, logList)

        if #moduleLogs == 0 then
            create("TextLabel", {
                Size = UDim2.new(1, -10, 0, 40),
                BackgroundTransparency = 1,
                Text = "Todavía no hay registros de ejecución.",
                TextColor3 = MUTED,
                Font = Enum.Font.Gotham,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 4
            }, logList)
        end

        for i, entry in ipairs(moduleLogs) do
            create("TextLabel", {
                Size = UDim2.new(1, -12, 0, 26),
                BackgroundTransparency = 1,
                Text = entry,
                TextColor3 = WHITE,
                Font = Enum.Font.Gotham,
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Left,
                LayoutOrder = i,
                ZIndex = 4
            }, logList)
        end

        makeButton(content, "BACK TO MODULES", UDim2.fromOffset(0, 340), UDim2.new(1, -6, 0, 34), showModules)
    end)

    status.Text = "● " .. #modules .. " módulos registrados"
end

--==================================================
-- HOME / INICIO CON INTRODUCCIÓN COMPLETA
--==================================================

local function showHome()
    clearContent()

    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundTransparency = 1,
        Text = "Home",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 21,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    local subWelcome = create("TextLabel", {
        Position = UDim2.fromOffset(0, 26),
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Text = "Bienvenido, " .. player.DisplayName .. " (@" .. player.Name .. ") • 100% Gratuito",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)
    registerTheme("accentText", subWelcome)

    local leftColumn = create("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 52),
        Size = UDim2.new(0.63, -6, 1, -82),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = ACCENT,
        CanvasSize = UDim2.fromOffset(0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ZIndex = 3
    }, content)

    create("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, leftColumn)

    local introCard = create("Frame", {
        Size = UDim2.new(1, -4, 0, 126),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        ZIndex = 3
    }, leftColumn)
    registerTheme("panelFill", introCard)
    round(introCard, 10)
    outline(introCard, ACCENT, 0.55, "accentStroke")

    local introTitle = create("TextLabel", {
        Position = UDim2.fromOffset(12, 8),
        Size = UDim2.new(1, -24, 0, 18),
        BackgroundTransparency = 1,
        Text = "INTRODUCCIÓN • PANEL 100% GRATIS",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, introCard)
    registerTheme("accentText", introTitle)

    create("TextLabel", {
        Position = UDim2.fromOffset(12, 27),
        Size = UDim2.new(1, -24, 0, 72),
        BackgroundTransparency = 1,
        Text = "LuchoPANEL v5 es un panel 100% gratuito sin pagos ni sistemas de llaves. Incluye 4 módulos listos para ejecutar, sección Commands con buscador, Players en vivo, Marks para teletransporte, FPS Booster Pro con Modo Potato y personalización de temas.",
        TextColor3 = WHITE,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        ZIndex = 4
    }, introCard)

    create("TextLabel", {
        Position = UDim2.fromOffset(12, 100),
        Size = UDim2.new(1, -24, 0, 18),
        BackgroundTransparency = 1,
        Text = "Creadores oficiales: luchoowlln2 & mateotungtung",
        TextColor3 = Color3.fromRGB(100, 255, 155),
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, introCard)

    local modHeader = create("TextLabel", {
        Size = UDim2.new(1, -4, 0, 18),
        BackgroundTransparency = 1,
        Text = "MÓDULOS INCLUIDOS EN EL PANEL (" .. #modules .. ")",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = 2,
        ZIndex = 3
    }, leftColumn)
    registerTheme("accentText", modHeader)

    for i, mod in ipairs(modules) do
        local modCard = create("Frame", {
            Size = UDim2.new(1, -4, 0, 56),
            BackgroundColor3 = CARD,
            BorderSizePixel = 0,
            LayoutOrder = 2 + i,
            ZIndex = 3
        }, leftColumn)
        registerTheme("cardFill", modCard)
        round(modCard, 8)
        outline(modCard, ACCENT, 0.72, "accentStroke")

        create("TextLabel", {
            Position = UDim2.fromOffset(10, 6),
            Size = UDim2.new(1, -86, 0, 18),
            BackgroundTransparency = 1,
            Text = mod.name .. "  [" .. mod.tag .. "]",
            TextColor3 = WHITE,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 4
        }, modCard)

        create("TextLabel", {
            Position = UDim2.fromOffset(10, 26),
            Size = UDim2.new(1, -86, 0, 22),
            BackgroundTransparency = 1,
            Text = mod.description,
            TextColor3 = MUTED,
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 4
        }, modCard)

        makeButton(modCard, "OPEN", UDim2.new(1, -72, 0, 13), UDim2.fromOffset(60, 30), function()
            showModule(mod)
        end)
    end

    local rightCard = create("Frame", {
        Position = UDim2.new(0.63, 2, 0, 52),
        Size = UDim2.new(0.37, -4, 1, -82),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        ZIndex = 3
    }, content)
    registerTheme("panelFill", rightCard)
    round(rightCard, 10)
    outline(rightCard, ACCENT, 0.55, "accentStroke")

    local guideTitle = create("TextLabel", {
        Position = UDim2.fromOffset(12, 10),
        Size = UDim2.new(1, -24, 0, 20),
        BackgroundTransparency = 1,
        Text = "QUÉ ENCONTRÁS AQUÍ",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, rightCard)
    registerTheme("accentText", guideTitle)

    create("TextLabel", {
        Position = UDim2.fromOffset(12, 34),
        Size = UDim2.new(1, -24, 1, -46),
        BackgroundTransparency = 1,
        Text = "• Marks: guardá hasta 10 posiciones con X/Y/Z y hacé TP al instante.\n\n"
            .. "• Modules: mirá el estado de cada script, abrilos o revisá los Module Logs.\n\n"
            .. "• Commands: buscá comandos y ejecutalos desde tu propia barra.\n\n"
            .. "• Players: lista del servidor con TP, VIEW/UNVIEW y BANG/UNBANG.\n\n"
            .. "• FPS Booster: perfiles rápidos, Modo Potato y toggles para subir FPS.\n\n"
            .. "• Themes: cambiá temas, acentos y fondos sin reiniciar.",
        TextColor3 = WHITE,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        ZIndex = 4
    }, rightCard)

    status.Text = "● Inicio • 100% Gratis • Creadores: luchoowlln2 & mateotungtung"
end

--==================================================
-- COMMANDS (COMANDOS INCLUIDOS + EJECUCIÓN REAL + GUI)
--==================================================

local iyCommandCache = nil

local iyBuiltinCommands = {
    { name = "agecheck", aliases = {} },
    { name = "alogger", aliases = { "audiologger" } },
    { name = "antilag", aliases = { "boostfps" } },
    { name = "audiologger", aliases = { "alogger" } },
    { name = "bang", aliases = {} },
    { name = "btools", aliases = { "f3x" } },
    { name = "chat", aliases = {} },
    { name = "clearerror", aliases = {} },
    { name = "console", aliases = {} },
    { name = "copyjobid", aliases = {} },
    { name = "dncycle", aliases = {} },
    { name = "esp", aliases = {} },
    { name = "explorer", aliases = { "dex" } },
    { name = "fly", aliases = {} },
    { name = "flyspeed", aliases = {} },
    { name = "freefall", aliases = {} },
    { name = "god", aliases = {} },
    { name = "goto", aliases = { "tp" } },
    { name = "headless", aliases = { "nohead" } },
    { name = "highgraphics", aliases = {} },
    { name = "infjump", aliases = {} },
    { name = "invisible", aliases = { "invis" } },
    { name = "jerk", aliases = {} },
    { name = "joinjobid", aliases = {} },
    { name = "jumppower", aliases = { "jp" } },
    { name = "noclip", aliases = {} },
    { name = "nohead", aliases = { "headless" } },
    { name = "re", aliases = { "refresh" } },
    { name = "rehead", aliases = { "unheadless" } },
    { name = "rejoin", aliases = { "rj" } },
    { name = "remotespy", aliases = { "rspy" } },
    { name = "respawn", aliases = {} },
    { name = "sit", aliases = {} },
    { name = "speed", aliases = { "ws", "walkspeed" } },
    { name = "time", aliases = {} },
    { name = "togglefloat", aliases = {} },
    { name = "togglefly", aliases = {} },
    { name = "togglenoclip", aliases = {} },
    { name = "trip", aliases = {} },
    { name = "unantilag", aliases = { "unboostfps" } },
    { name = "unbang", aliases = {} },
    { name = "unesp", aliases = {} },
    { name = "unfly", aliases = {} },
    { name = "unheadless", aliases = { "rehead" } },
    { name = "uninfjump", aliases = {} },
    { name = "unjerk", aliases = {} },
    { name = "unnoclip", aliases = {} },
    { name = "view", aliases = { "spectate" } },
    { name = "viewbackpack", aliases = { "viewbp" } },
    { name = "vsay", aliases = {} }
}

local function parseIYCommands(sourceText)
    local list = {}
    local seen = {}

    if type(sourceText) ~= "string" or #sourceText == 0 then
        return list
    end

    for cmdName, aliasesRaw in sourceText:gmatch("addcmd%s*%(%s*['\"]([^'\"]+)['\"]%s*,%s*%b{}") do
        local cleanName = cmdName:lower()
        if not seen[cleanName] then
            seen[cleanName] = true
            local aliases = {}
            for alias in aliasesRaw:gmatch("['\"]([^'\"]+)['\"]") do
                local lowerAlias = alias:lower()
                if lowerAlias ~= cleanName then
                    table.insert(aliases, lowerAlias)
                end
            end
            table.insert(list, { name = cleanName, aliases = aliases })
        end
    end

    if #list == 0 then
        for cmdName in sourceText:gmatch("addcmd%s*%(%s*['\"]([^'\"]+)['\"]") do
            local cleanName = cmdName:lower()
            if not seen[cleanName] then
                seen[cleanName] = true
                table.insert(list, { name = cleanName, aliases = {} })
            end
        end
    end

    return list
end

local function mergeCommandLists(baseList, extraList)
    local merged = {}
    local indexByName = {}

    for _, item in ipairs(baseList) do
        local copyAliases = {}
        for _, a in ipairs(item.aliases or {}) do
            table.insert(copyAliases, a)
        end
        local entry = { name = item.name, aliases = copyAliases }
        table.insert(merged, entry)
        indexByName[item.name] = entry
    end

    for _, item in ipairs(extraList or {}) do
        local existing = indexByName[item.name]
        if existing then
            for _, a in ipairs(item.aliases or {}) do
                local already = false
                for _, ea in ipairs(existing.aliases) do
                    if ea == a then
                        already = true
                        break
                    end
                end
                if not already then
                    table.insert(existing.aliases, a)
                end
            end
        else
            local entry = { name = item.name, aliases = item.aliases or {} }
            table.insert(merged, entry)
            indexByName[item.name] = entry
        end
    end

    table.sort(merged, function(a, b)
        return a.name < b.name
    end)

    return merged
end

local function fetchIYCommandList(forceRefresh)
    if iyCommandCache and not forceRefresh then
        return iyCommandCache, true
    end

    local combined = mergeCommandLists(iyBuiltinCommands, {})

    local ok, sourceText = pcall(function()
        return game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source")
    end)

    if ok and type(sourceText) == "string" and #sourceText > 0 then
        local parsed = parseIYCommands(sourceText)
        if #parsed > 0 then
            combined = mergeCommandLists(combined, parsed)
        end
    end

    iyCommandCache = combined
    return iyCommandCache, true
end

local function setNoclip(enable)
    cmdNoclipEnabled = enable
    if cmdNoclipConn then
        cmdNoclipConn:Disconnect()
        cmdNoclipConn = nil
    end

    if enable then
        cmdNoclipConn = RunService.Stepped:Connect(function()
            local char = player.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        local char = player.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    part.CanCollide = true
                end
            end
        end
    end
end

local function setFly(enable, speedVal)
    if type(speedVal) == "number" and speedVal > 0 then
        cmdFlySpeed = speedVal
    end

    cmdFlyEnabled = enable

    if cmdFlyConn then
        cmdFlyConn:Disconnect()
        cmdFlyConn = nil
    end
    if cmdFlyBodyVel then
        cmdFlyBodyVel:Destroy()
        cmdFlyBodyVel = nil
    end
    if cmdFlyBodyGyro then
        cmdFlyBodyGyro:Destroy()
        cmdFlyBodyGyro = nil
    end

    local root = getRoot()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if not enable then
        if hum then
            hum.PlatformStand = false
        end
        return
    end

    if not root or not hum then
        cmdFlyEnabled = false
        return
    end

    hum.PlatformStand = true

    cmdFlyBodyVel = Instance.new("BodyVelocity")
    cmdFlyBodyVel.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    cmdFlyBodyVel.Velocity = Vector3.zero
    cmdFlyBodyVel.Parent = root

    cmdFlyBodyGyro = Instance.new("BodyGyro")
    cmdFlyBodyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    cmdFlyBodyGyro.P = 1e4
    cmdFlyBodyGyro.CFrame = root.CFrame
    cmdFlyBodyGyro.Parent = root

    cmdFlyConn = RunService.RenderStepped:Connect(function()
        local currentRoot = getRoot()
        local cam = Workspace.CurrentCamera
        if not cmdFlyEnabled or not currentRoot or not cam then
            return
        end

        local moveDir = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then moveDir += cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then moveDir -= cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then moveDir -= cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then moveDir += cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0, 1, 0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0, 1, 0) end

        if moveDir.Magnitude > 0 then
            moveDir = moveDir.Unit * cmdFlySpeed
        end

        if cmdFlyBodyVel then cmdFlyBodyVel.Velocity = moveDir end
        if cmdFlyBodyGyro then cmdFlyBodyGyro.CFrame = cam.CFrame end
    end)
end

local function findPlayerByPartialName(partial)
    if not partial or partial == "" then return nil end
    local q = partial:lower()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr.Name:lower():sub(1, #q) == q or plr.DisplayName:lower():sub(1, #q) == q then
            return plr
        end
    end
    return nil
end

local function setBang(enable, targetPartial)
    cmdBangEnabled = enable

    if cmdBangConn then
        cmdBangConn:Disconnect()
        cmdBangConn = nil
    end

    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if not enable then
        cmdBangTargetName = nil
        if hum then
            hum.PlatformStand = false
        end
        return false
    end

    local targetPlr = findPlayerByPartialName(targetPartial)
    if not targetPlr then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                targetPlr = plr
                break
            end
        end
    end

    if not targetPlr or not targetPlr.Character or not targetPlr.Character:FindFirstChild("HumanoidRootPart") then
        cmdBangEnabled = false
        return false
    end

    cmdBangTargetName = targetPlr.Name
    local elapsed = 0

    cmdBangConn = RunService.RenderStepped:Connect(function(dt)
        if not cmdBangEnabled then return end
        local myRoot = getRoot()
        local myChar = player.Character
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        local tgtChar = targetPlr and targetPlr.Character
        local tgtRoot = tgtChar and tgtChar:FindFirstChild("HumanoidRootPart")

        if not myRoot or not tgtRoot then
            return
        end

        if myHum then
            myHum.PlatformStand = true
        end

        for _, part in ipairs(myChar:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end

        elapsed += dt
        local offsetZ = 1.15 + (math.sin(elapsed * 14) * 0.55)
        local desiredPos = tgtRoot.Position - (tgtRoot.CFrame.LookVector * offsetZ)
        myRoot.CFrame = CFrame.lookAt(desiredPos, tgtRoot.Position)
    end)

    return true
end

local function setJerk(enable)
    stopJerkLoop()

    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = getRoot()

    if not enable or not char or not hum or not root then
        return false
    end

    cmdJerkEnabled = true
    local baseCFrame = root.CFrame
    local elapsed = 0

    cmdJerkConn = RunService.RenderStepped:Connect(function(dt)
        if not cmdJerkEnabled then return end
        local currentRoot = getRoot()
        if not currentRoot then return end
        elapsed += dt
        local pulse = math.sin(elapsed * 16) * 0.25
        currentRoot.CFrame = baseCFrame * CFrame.new(0, 0, pulse)
    end)

    return true
end

local function executeCustomCommand(rawInput)
    local trimmed = rawInput:gsub("^%s+", ""):gsub("%s+$", "")
    if trimmed == "" then
        status.Text = "● Escribí un comando antes de ejecutar"
        return
    end

    local parts = trimmed:split(" ")
    local cmdName = (parts[1] or ""):lower()
    table.remove(parts, 1)
    local argsText = table.concat(parts, " ")
    local arg1 = parts[1]

    addModuleLog("CMD: " .. cmdName .. (argsText ~= "" and (" [" .. argsText .. "]") or ""))

    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = getRoot()
    local ran = false

    if cmdName == "speed" or cmdName == "ws" or cmdName == "walkspeed" then
        local val = tonumber(arg1) or 28
        if hum then
            hum.WalkSpeed = val
            status.Text = "● WalkSpeed cambiado a " .. val
            ran = true
        end

    elseif cmdName == "jumppower" or cmdName == "jp" then
        local val = tonumber(arg1) or 80
        if hum then
            hum.UseJumpPower = true
            hum.JumpPower = val
            status.Text = "● JumpPower cambiado a " .. val
            ran = true
        end

    elseif cmdName == "noclip" then
        setNoclip(true)
        status.Text = "● Noclip activado"
        ran = true

    elseif cmdName == "unnoclip" then
        setNoclip(false)
        status.Text = "● Noclip desactivado"
        ran = true

    elseif cmdName == "togglenoclip" then
        setNoclip(not cmdNoclipEnabled)
        status.Text = cmdNoclipEnabled and "● Noclip activado" or "● Noclip desactivado"
        ran = true

    elseif cmdName == "fly" then
        setFly(true, tonumber(arg1))
        status.Text = "● Fly activado (WASD + Space/Ctrl)"
        ran = true

    elseif cmdName == "unfly" then
        setFly(false)
        status.Text = "● Fly desactivado"
        ran = true

    elseif cmdName == "togglefly" then
        setFly(not cmdFlyEnabled, tonumber(arg1))
        status.Text = cmdFlyEnabled and "● Fly activado" or "● Fly desactivado"
        ran = true

    elseif cmdName == "flyspeed" then
        local sp = tonumber(arg1) or 50
        cmdFlySpeed = sp
        status.Text = "● FlySpeed ajustado a " .. sp
        ran = true

    elseif cmdName == "infjump" then
        if not cmdInfJumpConn then
            cmdInfJumpConn = UIS.JumpRequest:Connect(function()
                local c = player.Character
                local h = c and c:FindFirstChildOfClass("Humanoid")
                if h then
                    h:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        end
        status.Text = "● InfJump activado"
        ran = true

    elseif cmdName == "uninfjump" then
        if cmdInfJumpConn then
            cmdInfJumpConn:Disconnect()
            cmdInfJumpConn = nil
        end
        status.Text = "● InfJump desactivado"
        ran = true

    elseif cmdName == "sit" then
        if hum then
            hum.Sit = true
            status.Text = "● Personaje sentado"
            ran = true
        end

    elseif cmdName == "respawn" or cmdName == "re" or cmdName == "refresh" then
        if hum then
            hum.Health = 0
            status.Text = "● Respawneando personaje..."
            ran = true
        end

    elseif cmdName == "rejoin" or cmdName == "rj" then
        pcall(function()
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
        end)
        status.Text = "● Reconectando al servidor..."
        ran = true

    elseif cmdName == "time" then
        local t = tonumber(arg1)
        if t then
            Lighting.ClockTime = t
            status.Text = "● Hora del juego cambiada a " .. t
            ran = true
        else
            status.Text = "● Usá: time 14 (número de 0 a 24)"
            ran = true
        end

    elseif cmdName == "goto" or cmdName == "tp" then
        local target = findPlayerByPartialName(arg1)
        local targetRoot = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
        if root and targetRoot then
            root.CFrame = targetRoot.CFrame + Vector3.new(0, 3, 0)
            status.Text = "● Teletransportado a " .. target.Name
            ran = true
        else
            status.Text = "● No se encontró al jugador o no tiene personaje"
            ran = true
        end

    elseif cmdName == "view" or cmdName == "spectate" then
        local target = findPlayerByPartialName(arg1)
        if target then
            local okView = setCameraView(target)
            status.Text = okView and ("● Viendo a " .. target.Name) or ("● " .. target.Name .. " no tiene personaje")
        else
            setCameraView(nil)
            status.Text = "● Cámara devuelta a tu personaje"
        end
        ran = true

    elseif cmdName == "btools" or cmdName == "f3x" then
        pcall(function()
            local backpack = player:FindFirstChildOfClass("Backpack")
            if backpack then
                for _, binType in ipairs({ Enum.BinType.Clone, Enum.BinType.Hammer, Enum.BinType.GameTool }) do
                    local hopper = Instance.new("HopperBin")
                    hopper.BinType = binType
                    hopper.Parent = backpack
                end
            end
        end)
        status.Text = "● BTools agregados a tu mochila"
        ran = true

    elseif cmdName == "bang" then
        local okBang = setBang(true, arg1)
        if okBang then
            status.Text = "● Bang activado en " .. tostring(cmdBangTargetName) .. " (usá unbang para parar)"
        else
            status.Text = "● No se encontró un jugador válido para bang"
        end
        ran = true

    elseif cmdName == "unbang" then
        setBang(false)
        status.Text = "● Bang desactivado"
        ran = true

    elseif cmdName == "jerk" then
        local okJerk = setJerk(true)
        status.Text = okJerk and "● Jerk activado (usá unjerk para parar)" or "● No se encontró tu personaje"
        ran = true

    elseif cmdName == "unjerk" then
        setJerk(false)
        status.Text = "● Jerk desactivado"
        ran = true
    end

    if not ran then
        pcall(function()
            if type(execCmd) == "function" then
                execCmd(trimmed)
                ran = true
            elseif type(_G.execCmd) == "function" then
                _G.execCmd(trimmed)
                ran = true
            end
        end)
    end

    if not ran then
        status.Text = "● Comando '" .. cmdName .. "' no implementado localmente todavía"
    end
end

local function showCommands()
    clearContent()

    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundTransparency = 1,
        Text = "Commands",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 21,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    local subCmd = create("TextLabel", {
        Position = UDim2.fromOffset(0, 26),
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = "Comandos de Infinite Yield listos para buscar, seleccionar y ejecutar.",
        TextColor3 = MUTED,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    local searchBox = create("TextBox", {
        Position = UDim2.fromOffset(0, 50),
        Size = UDim2.new(1, -112, 0, 32),
        BackgroundColor3 = PANEL,
        Text = "",
        PlaceholderText = "Buscar comando o alias (ej: bang, jerk, fly, noclip, speed)...",
        PlaceholderColor3 = MUTED,
        TextColor3 = WHITE,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        ClearTextOnFocus = false,
        BorderSizePixel = 0,
        ZIndex = 3
    }, content)
    registerTheme("panelFill", searchBox)
    round(searchBox, 8)
    outline(searchBox, ACCENT, 0.55, "accentStroke")

    create("UIPadding", {
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10)
    }, searchBox)

    local cmdList = create("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 90),
        Size = UDim2.new(1, -6, 0, 224),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = ACCENT,
        CanvasSize = UDim2.fromOffset(0, 0),
        ZIndex = 3
    }, content)
    registerTheme("panelFill", cmdList)
    registerTheme("accentFill", cmdList)
    round(cmdList, 10)
    outline(cmdList, ACCENT, 0.65, "accentStroke")

    create("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, cmdList)

    create("UIPadding", {
        PaddingTop = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8)
    }, cmdList)

    local commandInput = create("TextBox", {
        Position = UDim2.fromOffset(0, 324),
        Size = UDim2.new(1, -92, 0, 34),
        BackgroundColor3 = CARD,
        Text = "",
        PlaceholderText = "Escribí un comando acá y presioná RUN o Enter...",
        PlaceholderColor3 = MUTED,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        ClearTextOnFocus = false,
        BorderSizePixel = 0,
        ZIndex = 3
    }, content)
    registerTheme("cardFill", commandInput)
    round(commandInput, 8)
    outline(commandInput, ACCENT, 0.55, "accentStroke")

    create("UIPadding", {
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10)
    }, commandInput)

    makeButton(content, "RUN", UDim2.fromOffset(458, 324), UDim2.fromOffset(78, 34), function()
        executeCustomCommand(commandInput.Text)
    end)

    commandInput.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            executeCustomCommand(commandInput.Text)
        end
    end)

    local allCommands, loadedOk = fetchIYCommandList(false)

    local function renderCommands(filterText)
        for _, child in ipairs(cmdList:GetChildren()) do
            if child:IsA("Frame") or child:IsA("TextLabel") then
                child:Destroy()
            end
        end

        local query = (filterText or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
        local shownCount = 0

        for _, cmdData in ipairs(allCommands) do
            local matches = (query == "") or (cmdData.name:find(query, 1, true) ~= nil)
            if not matches then
                for _, al in ipairs(cmdData.aliases) do
                    if al:find(query, 1, true) then
                        matches = true
                        break
                    end
                end
            end

            if matches then
                shownCount += 1
                local itemCard = create("Frame", {
                    Size = UDim2.new(1, -6, 0, 44),
                    BackgroundColor3 = CARD,
                    BorderSizePixel = 0,
                    LayoutOrder = shownCount,
                    ZIndex = 4
                }, cmdList)
                registerTheme("cardFill", itemCard)
                round(itemCard, 8)
                outline(itemCard, ACCENT, 0.72, "accentStroke")

                create("TextLabel", {
                    Position = UDim2.fromOffset(10, 5),
                    Size = UDim2.new(1, -86, 0, 18),
                    BackgroundTransparency = 1,
                    Text = cmdData.name,
                    TextColor3 = WHITE,
                    Font = Enum.Font.GothamBold,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 5
                }, itemCard)

                local aliasStr = (#cmdData.aliases > 0) and ("Aliases: " .. table.concat(cmdData.aliases, ", ")) or "Sin aliases"
                create("TextLabel", {
                    Position = UDim2.fromOffset(10, 23),
                    Size = UDim2.new(1, -86, 0, 16),
                    BackgroundTransparency = 1,
                    Text = aliasStr,
                    TextColor3 = MUTED,
                    Font = Enum.Font.Gotham,
                    TextSize = 10,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 5
                }, itemCard)

                makeButton(itemCard, "USE", UDim2.new(1, -72, 0, 8), UDim2.fromOffset(60, 28), function()
                    commandInput.Text = cmdData.name .. " "
                    commandInput:CaptureFocus()
                    status.Text = "● Comando seleccionado: " .. cmdData.name
                end)
            end
        end

        if shownCount == 0 then
            create("TextLabel", {
                Size = UDim2.new(1, -12, 0, 50),
                BackgroundTransparency = 1,
                Text = "No se encontraron comandos con ese filtro.",
                TextColor3 = MUTED,
                Font = Enum.Font.Gotham,
                TextSize = 11,
                ZIndex = 4
            }, cmdList)
            cmdList.CanvasSize = UDim2.fromOffset(0, 66)
        else
            cmdList.CanvasSize = UDim2.fromOffset(0, (shownCount * 50) + 16)
        end

        cmdList.CanvasPosition = Vector2.zero
        subCmd.Text = "Mostrando " .. shownCount .. " de " .. #allCommands .. " comandos disponibles."
    end

    makeButton(content, "RELOAD", UDim2.fromOffset(438, 50), UDim2.fromOffset(98, 32), function()
        allCommands, loadedOk = fetchIYCommandList(true)
        renderCommands(searchBox.Text)
        status.Text = "● Lista de comandos actualizada"
    end)

    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        renderCommands(searchBox.Text)
    end)

    renderCommands("")
    status.Text = "● " .. #allCommands .. " comandos listos en Commands"
end

--==================================================
-- PLAYERS (LISTA DEL SERVIDOR + TP / VIEW / BANG)
--==================================================

local function showPlayers()
    clearContent()

    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundTransparency = 1,
        Text = "Players",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 21,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    local subPlayers = create("TextLabel", {
        Position = UDim2.fromOffset(0, 26),
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = "Acciones rápidas sobre jugadores conectados en el servidor.",
        TextColor3 = MUTED,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    makeButton(content, "UNVIEW", UDim2.fromOffset(332, 50), UDim2.fromOffset(96, 30), function()
        setCameraView(nil)
        status.Text = "● Cámara devuelta a tu personaje"
        showPlayers()
    end)

    makeButton(content, "REFRESH", UDim2.fromOffset(436, 50), UDim2.fromOffset(100, 30), function()
        showPlayers()
        status.Text = "● Lista de jugadores actualizada"
    end)

    local playersList = create("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 88),
        Size = UDim2.new(1, -6, 0, 266),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = ACCENT,
        CanvasSize = UDim2.fromOffset(0, 0),
        ZIndex = 3
    }, content)
    registerTheme("panelFill", playersList)
    registerTheme("accentFill", playersList)
    round(playersList, 10)
    outline(playersList, ACCENT, 0.65, "accentStroke")

    create("UIListLayout", {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, playersList)

    create("UIPadding", {
        PaddingTop = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8)
    }, playersList)

    local others = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player then
            table.insert(others, plr)
        end
    end

    table.sort(others, function(a, b)
        return a.Name:lower() < b.Name:lower()
    end)

    if #others == 0 then
        create("TextLabel", {
            Size = UDim2.new(1, -12, 0, 56),
            BackgroundTransparency = 1,
            Text = "No hay otros jugadores conectados en este servidor ahora mismo.",
            TextColor3 = MUTED,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            ZIndex = 4
        }, playersList)
        playersList.CanvasSize = UDim2.fromOffset(0, 72)
    else
        for idx, targetPlr in ipairs(others) do
            local rowCard = create("Frame", {
                Size = UDim2.new(1, -6, 0, 54),
                BackgroundColor3 = CARD,
                BorderSizePixel = 0,
                LayoutOrder = idx,
                ZIndex = 4
            }, playersList)
            registerTheme("cardFill", rowCard)
            round(rowCard, 8)
            outline(rowCard, ACCENT, 0.72, "accentStroke")

            create("TextLabel", {
                Position = UDim2.fromOffset(10, 6),
                Size = UDim2.new(1, -245, 0, 18),
                BackgroundTransparency = 1,
                Text = targetPlr.DisplayName,
                TextColor3 = WHITE,
                Font = Enum.Font.GothamBold,
                TextSize = 12,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 5
            }, rowCard)

            local isBangTarget = cmdBangEnabled and (cmdBangTargetName == targetPlr.Name)
            local isViewTarget = (viewingPlayerName == targetPlr.Name)
            local stateInfo = "@" .. targetPlr.Name
            if isViewTarget then stateInfo ..= " • VIENDO" end
            if isBangTarget then stateInfo ..= " • BANG ON" end

            create("TextLabel", {
                Position = UDim2.fromOffset(10, 26),
                Size = UDim2.new(1, -245, 0, 18),
                BackgroundTransparency = 1,
                Text = stateInfo,
                TextColor3 = isBangTarget and Color3.fromRGB(255, 110, 145) or MUTED,
                Font = Enum.Font.Gotham,
                TextSize = 10,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 5
            }, rowCard)

            makeButton(rowCard, "TP", UDim2.new(1, -230, 0, 12), UDim2.fromOffset(48, 30), function()
                local myRoot = getRoot()
                local tgtRoot = targetPlr.Character and targetPlr.Character:FindFirstChild("HumanoidRootPart")
                if myRoot and tgtRoot then
                    myRoot.CFrame = tgtRoot.CFrame + Vector3.new(0, 3, 0)
                    status.Text = "● Teletransportado a " .. targetPlr.Name
                    addModuleLog("Players TP -> " .. targetPlr.Name)
                else
                    status.Text = "● No se pudo teletransportar a " .. targetPlr.Name
                end
            end)

            makeButton(rowCard, isViewTarget and "UNVIEW" or "VIEW", UDim2.new(1, -176, 0, 12), UDim2.fromOffset(74, 30), function()
                if isViewTarget then
                    setCameraView(nil)
                    status.Text = "● Dejaste de ver a " .. targetPlr.Name
                else
                    local okView = setCameraView(targetPlr)
                    status.Text = okView and ("● Viendo a " .. targetPlr.Name) or ("● " .. targetPlr.Name .. " no tiene personaje")
                end
                showPlayers()
            end)

            makeButton(rowCard, isBangTarget and "UNBANG" or "BANG", UDim2.new(1, -96, 0, 12), UDim2.fromOffset(82, 30), function()
                if isBangTarget then
                    setBang(false)
                    status.Text = "● Bang desactivado en " .. targetPlr.Name
                else
                    local okBang = setBang(true, targetPlr.Name)
                    status.Text = okBang and ("● Bang activado en " .. targetPlr.Name) or ("● No se pudo aplicar bang a " .. targetPlr.Name)
                end
                showPlayers()
            end)
        end

        playersList.CanvasSize = UDim2.fromOffset(0, (#others * 61) + 16)
    end

    subPlayers.Text = "Jugadores en el servidor: " .. #others .. " (sin incluirte a vos)."
    status.Text = "● Players cargado • " .. #others .. " jugadores disponibles"
end

--==================================================
-- THEMES & COLORS
--==================================================

local function showThemes()
    clearContent()

    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundTransparency = 1,
        Text = "Themes & Colors",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 21,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    create("TextLabel", {
        Position = UDim2.fromOffset(0, 28),
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Text = "Tema actual: " .. currentThemeName .. " • Personalizá colores en tiempo real.",
        TextColor3 = MUTED,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    local lblPresets = create("TextLabel", {
        Position = UDim2.fromOffset(0, 56),
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = "TEMAS PREDEFINIDOS",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)
    registerTheme("accentText", lblPresets)

    local presets = {
        { name = "Purple Skull", accent = Color3.fromRGB(155, 65, 255), dark = Color3.fromRGB(14, 16, 22), panel = Color3.fromRGB(20, 23, 31), card = Color3.fromRGB(26, 30, 40) },
        { name = "Blood Crimson", accent = Color3.fromRGB(255, 60, 95), dark = Color3.fromRGB(20, 11, 14), panel = Color3.fromRGB(28, 16, 20), card = Color3.fromRGB(36, 21, 26) },
        { name = "Emerald Night", accent = Color3.fromRGB(45, 235, 145), dark = Color3.fromRGB(10, 19, 16), panel = Color3.fromRGB(15, 27, 23), card = Color3.fromRGB(21, 36, 31) },
        { name = "Ocean Neon", accent = Color3.fromRGB(50, 180, 255), dark = Color3.fromRGB(10, 16, 24), panel = Color3.fromRGB(15, 23, 34), card = Color3.fromRGB(21, 31, 45) },
        { name = "Gold Shadow", accent = Color3.fromRGB(255, 190, 50), dark = Color3.fromRGB(18, 16, 11), panel = Color3.fromRGB(26, 23, 16), card = Color3.fromRGB(34, 30, 21) },
        { name = "Hot Magenta", accent = Color3.fromRGB(255, 75, 200), dark = Color3.fromRGB(20, 11, 18), panel = Color3.fromRGB(28, 16, 26), card = Color3.fromRGB(37, 21, 35) }
    }

    for i, preset in ipairs(presets) do
        local col = (i - 1) % 3
        local row = math.floor((i - 1) / 3)
        makeButton(content, preset.name, UDim2.fromOffset(col * 178, 78 + row * 38), UDim2.fromOffset(168, 32), function()
            applyTheme(preset.name, preset.accent, preset.dark, preset.panel, preset.card)
            showThemes()
        end)
    end

    local lblAccent = create("TextLabel", {
        Position = UDim2.fromOffset(0, 164),
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = "COLOR DE ACENTO",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)
    registerTheme("accentText", lblAccent)

    local accents = {
        { "Morado", Color3.fromRGB(155, 65, 255) },
        { "Rojo", Color3.fromRGB(245, 60, 80) },
        { "Verde", Color3.fromRGB(50, 230, 140) },
        { "Celeste", Color3.fromRGB(60, 190, 255) },
        { "Naranja", Color3.fromRGB(255, 130, 45) },
        { "Rosa", Color3.fromRGB(255, 95, 195) }
    }

    for i, acc in ipairs(accents) do
        local col = (i - 1) % 3
        local row = math.floor((i - 1) / 3)
        makeButton(content, acc[1], UDim2.fromOffset(col * 178, 186 + row * 38), UDim2.fromOffset(168, 32), function()
            applyTheme("Custom (" .. acc[1] .. ")", acc[2], DARK, PANEL, CARD)
            showThemes()
        end)
    end

    local lblBg = create("TextLabel", {
        Position = UDim2.fromOffset(0, 272),
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = "FONDO DEL PANEL",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)
    registerTheme("accentText", lblBg)

    local backgrounds = {
        { "Oscuro Slate", Color3.fromRGB(14, 16, 22), Color3.fromRGB(20, 23, 31), Color3.fromRGB(26, 30, 40) },
        { "Negro Puro", Color3.fromRGB(8, 8, 11), Color3.fromRGB(14, 14, 18), Color3.fromRGB(21, 21, 27) },
        { "Gris Carbón", Color3.fromRGB(16, 17, 21), Color3.fromRGB(23, 25, 31), Color3.fromRGB(31, 34, 42) }
    }

    for i, bg in ipairs(backgrounds) do
        makeButton(content, bg[1], UDim2.fromOffset((i - 1) * 178, 294), UDim2.fromOffset(168, 32), function()
            applyTheme("Custom (" .. bg[1] .. ")", ACCENT, bg[2], bg[3], bg[4])
            showThemes()
        end)
    end
end

--==================================================
-- SETTINGS + CONTACTO PARA BUGS
--==================================================

local function showSettings()
    clearContent()

    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundTransparency = 1,
        Text = "Settings",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 21,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    local card = create("Frame", {
        Position = UDim2.fromOffset(0, 48),
        Size = UDim2.new(1, -6, 0, 150),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        ZIndex = 3
    }, content)
    registerTheme("panelFill", card)
    round(card, 10)
    outline(card, ACCENT, 0.55, "accentStroke")

    local panelInfoTitle = create("TextLabel", {
        Position = UDim2.fromOffset(14, 12),
        Size = UDim2.new(1, -28, 0, 22),
        BackgroundTransparency = 1,
        Text = "LuchoPANEL v5.0 • 100% Gratuito",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, card)
    registerTheme("accentText", panelInfoTitle)

    create("TextLabel", {
        Position = UDim2.fromOffset(14, 36),
        Size = UDim2.new(1, -28, 0, 20),
        BackgroundTransparency = 1,
        Text = "Creadores: luchoowlln2 & mateotungtung",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, card)

    create("TextLabel", {
        Position = UDim2.fromOffset(14, 56),
        Size = UDim2.new(1, -28, 0, 20),
        BackgroundTransparency = 1,
        Text = "Tema activo: " .. currentThemeName .. "  •  Marks guardados: " .. #savedPoints .. "/" .. MAX_POINTS,
        TextColor3 = MUTED,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, card)

    makeButton(card, "CLEAR ALL MARKS", UDim2.fromOffset(14, 94), UDim2.new(1, -28, 0, 36), function()
        table.clear(savedPoints)
        status.Text = "● Todos los puntos eliminados"
        showSettings()
    end)

    local bugCard = create("Frame", {
        Position = UDim2.fromOffset(0, 208),
        Size = UDim2.new(1, -6, 0, 134),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        ZIndex = 3
    }, content)
    registerTheme("panelFill", bugCard)
    round(bugCard, 10)
    outline(bugCard, ACCENT, 0.55, "accentStroke")

    local bugTitle = create("TextLabel", {
        Position = UDim2.fromOffset(14, 12),
        Size = UDim2.new(1, -28, 0, 20),
        BackgroundTransparency = 1,
        Text = "CONTACTO PARA REPORTAR BUGS",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, bugCard)
    registerTheme("accentText", bugTitle)

    create("TextLabel", {
        Position = UDim2.fromOffset(14, 34),
        Size = UDim2.new(1, -28, 0, 20),
        BackgroundTransparency = 1,
        Text = "Discord oficial: " .. DISCORD_CONTACT,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, bugCard)

    create("TextLabel", {
        Position = UDim2.fromOffset(14, 54),
        Size = UDim2.new(1, -28, 0, 20),
        BackgroundTransparency = 1,
        Text = "Si encontrás algún bug o fallo en algún comando o módulo, mandame MD por Discord.",
        TextColor3 = MUTED,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, bugCard)

    makeButton(bugCard, "COPY DISCORD (" .. DISCORD_CONTACT .. ")", UDim2.fromOffset(14, 84), UDim2.new(1, -28, 0, 34), function()
        local copied = false
        pcall(function()
            if type(setclipboard) == "function" then
                setclipboard(DISCORD_CONTACT)
                copied = true
            elseif type(toclipboard) == "function" then
                toclipboard(DISCORD_CONTACT)
                copied = true
            end
        end)

        if copied then
            status.Text = "● Discord copiado al portapapeles: " .. DISCORD_CONTACT
        else
            status.Text = "● Contacto para bugs en Discord: " .. DISCORD_CONTACT
        end
    end)
end

--==================================================
-- FPS BOOSTER PRO + MODO POTATO
--==================================================

local originalSettings = {}
local fpsFrames = 0
local fpsElapsed = 0
local currentFPS = 0
local potatoMode = false

local fpsOptions = {
    Shadows = false,
    Particles = false,
    PostEffects = false,
    Lights = false,
    Trails = false,
    TerrainDecoration = false,
    Textures = false,
    PotatoMaterials = false
}

local function saveOriginal(instance, property)
    originalSettings[instance] = originalSettings[instance] or {}
    if originalSettings[instance][property] == nil then
        local success, value = pcall(function() return instance[property] end)
        if success then originalSettings[instance][property] = value end
    end
end

local function restoreInstance(instance)
    local properties = originalSettings[instance]
    if not properties then return end
    if instance and instance.Parent then
        for property, value in pairs(properties) do
            pcall(function() instance[property] = value end)
        end
    end
    originalSettings[instance] = nil
end

local function restoreFPSSettings()
    for instance, properties in pairs(originalSettings) do
        if instance and instance.Parent then
            for property, value in pairs(properties) do
                pcall(function() instance[property] = value end)
            end
        end
    end
    table.clear(originalSettings)
    potatoMode = false
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
    status.Text = "● Configuración gráfica restaurada"
end

local function processInstance(instance)
    if not instance or not instance.Parent then return end

    if instance:IsA("ParticleEmitter") or instance:IsA("Smoke")
    or instance:IsA("Fire") or instance:IsA("Sparkles") then
        if fpsOptions.Particles then
            saveOriginal(instance, "Enabled")
            instance.Enabled = false
        else
            restoreInstance(instance)
        end
    elseif instance:IsA("PointLight") or instance:IsA("SpotLight")
    or instance:IsA("SurfaceLight") then
        if fpsOptions.Lights then
            saveOriginal(instance, "Enabled")
            instance.Enabled = false
        else
            restoreInstance(instance)
        end
    elseif instance:IsA("Trail") or instance:IsA("Beam") then
        if fpsOptions.Trails then
            saveOriginal(instance, "Enabled")
            instance.Enabled = false
        else
            restoreInstance(instance)
        end
    elseif instance:IsA("PostEffect") then
        if fpsOptions.PostEffects then
            saveOriginal(instance, "Enabled")
            instance.Enabled = false
        else
            restoreInstance(instance)
        end
    elseif instance:IsA("Decal") or instance:IsA("Texture") then
        if fpsOptions.Textures then
            saveOriginal(instance, "Transparency")
            instance.Transparency = 1
        else
            restoreInstance(instance)
        end
    elseif instance:IsA("BasePart") then
        if fpsOptions.PotatoMaterials then
            saveOriginal(instance, "Material")
            saveOriginal(instance, "CastShadow")
            saveOriginal(instance, "Reflectance")
            instance.Material = Enum.Material.SmoothPlastic
            instance.CastShadow = false
            instance.Reflectance = 0
        else
            restoreInstance(instance)
        end
    end
end

local function applyFPSSettings()
    pcall(function()
        if fpsOptions.Shadows then
            saveOriginal(Lighting, "GlobalShadows")
            saveOriginal(Lighting, "FogEnd")
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
        else
            restoreInstance(Lighting)
        end

        if potatoMode then
            saveOriginal(Lighting, "EnvironmentDiffuseScale")
            saveOriginal(Lighting, "EnvironmentSpecularScale")
            Lighting.EnvironmentDiffuseScale = 0
            Lighting.EnvironmentSpecularScale = 0
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        else
            settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
        end
    end)

    pcall(function()
        local terrain = Workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            if fpsOptions.TerrainDecoration or potatoMode then
                saveOriginal(terrain, "Decoration")
                saveOriginal(terrain, "WaterWaveSize")
                saveOriginal(terrain, "WaterWaveSpeed")
                saveOriginal(terrain, "WaterReflectance")
                saveOriginal(terrain, "WaterTransparency")
                terrain.Decoration = false
                if potatoMode then
                    terrain.WaterWaveSize = 0
                    terrain.WaterWaveSpeed = 0
                    terrain.WaterReflectance = 0
                    terrain.WaterTransparency = 0
                end
            else
                restoreInstance(terrain)
            end
        end
    end)

    for _, instance in ipairs(Workspace:GetDescendants()) do
        processInstance(instance)
    end
    for _, instance in ipairs(Lighting:GetDescendants()) do
        processInstance(instance)
    end

    status.Text = potatoMode and "● MODO POTATO ACTIVADO (Máximo FPS)" or "● Optimizaciones FPS aplicadas"
end

descendantConnection = Workspace.DescendantAdded:Connect(function(instance)
    if fpsOptions.Particles or fpsOptions.Lights or fpsOptions.Trails
    or fpsOptions.Textures or fpsOptions.PotatoMaterials then
        task.defer(processInstance, instance)
    end
end)

local function setFPSOption(option, enabled)
    fpsOptions[option] = enabled
    if not enabled then potatoMode = false end
    applyFPSSettings()
end

local function enablePotatoMode()
    potatoMode = true
    for option in pairs(fpsOptions) do fpsOptions[option] = true end
    applyFPSSettings()
end

local function setFPSProfile(level)
    potatoMode = false
    for option in pairs(fpsOptions) do fpsOptions[option] = false end

    if level == 15 then
        fpsOptions.Particles = true
    elseif level == 30 then
        fpsOptions.Particles = true
        fpsOptions.Trails = true
        fpsOptions.PostEffects = true
    elseif level == 60 then
        fpsOptions.Particles = true
        fpsOptions.Trails = true
        fpsOptions.PostEffects = true
        fpsOptions.Lights = true
        fpsOptions.Shadows = true
    elseif level == 100 then
        fpsOptions.Particles = true
        fpsOptions.Trails = true
        fpsOptions.PostEffects = true
        fpsOptions.Lights = true
        fpsOptions.Shadows = true
        fpsOptions.TerrainDecoration = true
    end

    applyFPSSettings()
end

local function showFPSBooster()
    clearContent()

    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundTransparency = 1,
        Text = "FPS Booster Pro",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 21,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)

    local fpsLabel = create("TextLabel", {
        Position = UDim2.fromOffset(0, 36),
        Size = UDim2.new(0.48, 0, 0, 30),
        BackgroundColor3 = PANEL,
        Text = "FPS: calculando...",
        TextColor3 = Color3.fromRGB(100, 255, 155),
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        ZIndex = 3
    }, content)
    registerTheme("panelFill", fpsLabel)
    round(fpsLabel, 8)
    outline(fpsLabel, Color3.fromRGB(60, 140, 95), 0.5)

    local potatoBtn = makeButton(
        content,
        potatoMode and "🥔 MODO POTATO: ON" or "🥔 MODO POTATO: OFF",
        UDim2.new(0.50, 0, 0, 36),
        UDim2.new(0.50, -6, 0, 30),
        function()
            if potatoMode then
                restoreFPSSettings()
                for option in pairs(fpsOptions) do fpsOptions[option] = false end
            else
                enablePotatoMode()
            end
            showFPSBooster()
        end
    )
    if potatoMode then
        potatoBtn.BackgroundColor3 = Color3.fromRGB(115, 45, 165)
    end

    fpsFrames = 0
    fpsElapsed = 0

    fpsConnection = RunService.RenderStepped:Connect(function(deltaTime)
        fpsFrames += 1
        fpsElapsed += deltaTime
        if fpsElapsed >= 0.5 then
            currentFPS = math.round(fpsFrames / fpsElapsed)
            fpsLabel.Text = "FPS: " .. currentFPS
            fpsFrames = 0
            fpsElapsed = 0
        end
    end)

    local lblProfiles = create("TextLabel", {
        Position = UDim2.fromOffset(0, 74),
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = "PERFILES RÁPIDOS",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)
    registerTheme("accentText", lblProfiles)

    local profiles = { {15, "Suave"}, {30, "Medio"}, {60, "Alto"}, {100, "Extremo"} }
    for i, prof in ipairs(profiles) do
        makeButton(content, "+" .. prof[1] .. " (" .. prof[2] .. ")", UDim2.fromOffset((i - 1) * 134, 94), UDim2.fromOffset(128, 30), function()
            setFPSProfile(prof[1])
            status.Text = "● Perfil " .. prof[2] .. " (+" .. prof[1] .. ") aplicado"
            showFPSBooster()
        end)
    end

    local lblInd = create("TextLabel", {
        Position = UDim2.fromOffset(0, 132),
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = "AJUSTES INDIVIDUALES (ON = OPTIMIZADO)",
        TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3
    }, content)
    registerTheme("accentText", lblInd)

    local optionList = {
        { "Shadows", "Quitar Sombras" },
        { "Particles", "Quitar Partículas" },
        { "PostEffects", "Quitar PostEffects" },
        { "Lights", "Quitar Luces" },
        { "Trails", "Quitar Trails/Beams" },
        { "TerrainDecoration", "Quitar Pasto/Terreno" },
        { "Textures", "Quitar Texturas" },
        { "PotatoMaterials", "Plástico Liso (Potato)" }
    }

    for i, option in ipairs(optionList) do
        local col = (i - 1) % 2
        local row = math.floor((i - 1) / 2)
        makeButton(
            content,
            (fpsOptions[option[1]] and "[ON] " or "[OFF] ") .. option[2],
            UDim2.fromOffset(col * 272, 152 + row * 36),
            UDim2.fromOffset(264, 30),
            function()
                setFPSOption(option[1], not fpsOptions[option[1]])
                showFPSBooster()
            end
        )
    end

    makeButton(content, "RESTORE ORIGINAL SETTINGS", UDim2.fromOffset(0, 304), UDim2.new(1, -6, 0, 34), function()
        restoreFPSSettings()
        for option in pairs(fpsOptions) do fpsOptions[option] = false end
        showFPSBooster()
    end)
end

--==================================================
-- SIDEBAR NAVIGATION
--==================================================

makeNavButton("Home", "⌂", "Home", 14, showHome)
makeNavButton("Marks", "◆", "Marks", 54, showMarks)
makeNavButton("Modules", "▣", "Modules", 94, showModules)
makeNavButton("Commands", ">_", "Commands", 134, showCommands)
makeNavButton("Players", "👥", "Players", 174, showPlayers)
makeNavButton("FPS", "⚡", "FPS Booster", 214, showFPSBooster)
makeNavButton("Themes", "🎨", "Themes", 254, showThemes)
makeNavButton("Settings", "⚙", "Settings", 294, showSettings)

--==================================================
-- MINIMIZE FUNCTION
--==================================================

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized
    content.Visible = not minimized

    tween(main, 0.18, {
        Size = minimized and UDim2.fromOffset(760, 52) or UDim2.fromOffset(760, 490)
    })
end)

--==================================================
-- DRAG WINDOW
--==================================================

local dragging = false
local dragStart
local startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

--==================================================
-- STARTUP
--==================================================

showHome()

print("LuchoPANEL v5.0 iniciado • 100% Gratis • Creadores: luchoowlln2 & mateotungtung")
