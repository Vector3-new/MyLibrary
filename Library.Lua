while not game:IsLoaded() do task.wait() end
local Icons = loadstring(game:HttpGet("https://raw.githubusercontent.com/Vector3-new/MyLibrary/refs/heads/main/Icons.Lua"))()
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local P = game:GetService("Players")
local LocalPlayer = P.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local JustALibrary = {
    Tabs = {},
    Elements = {},
    Connections = {},
    IsMobile = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
}
local BlacklistedKeys = {
	"Unknown",
    "W",
    "A",
    "S",
    "D",
    "Up",
    "Left",
    "Down",
    "Right",
    "Slash"
}
local JustALibraryGUI = CoreGui:FindFirstChild("JustALibrary")
if JustALibraryGUI then JustALibraryGUI:Destroy() end
JustALibraryGUI = Instance.new("ScreenGui",CoreGui)
JustALibraryGUI.Name = "JustALibrary"

local LibraryBlur = Lighting:FindFirstChild("LibraryBlur")
if LibraryBlur then LibraryBlur:Destroy() end
LibraryBlur = Instance.new("BlurEffect",Lighting)
LibraryBlur.Name = "LibraryBlur"
LibraryBlur.Size = 0
TweenService:Create(LibraryBlur,TweenInfo.new(0.25,Enum.EasingStyle.Linear),{Size = 12}):Play()

local function New(GivenTable)
    local Object
    if (GivenTable.ClassName or "Frame") == "Frame" and GivenTable.ScrollingConfig then
        Object = Instance.new("ScrollingFrame",GivenTable.Parent)
        Object.ScrollBarThickness = 0
        Object.CanvasSize = UDim2.new(0,0,0,0)
        Object.ScrollingDirection = Enum.ScrollingDirection[GivenTable.ScrollingConfig.ScrollingDirection] or Enum.ScrollingDirection.Y
        Object.AutomaticCanvasSize = Enum.AutomaticSize[GivenTable.ScrollingConfig.ScrollingDirection] or Enum.AutomaticSize.Y
    else
        Object = Instance.new(GivenTable.ClassName or "Frame",GivenTable.Parent)
    end
    Object.Name = GivenTable.Name or Object.ClassName
    Object.Visible = GivenTable.Visible
    Object.BackgroundColor3 = GivenTable.BackgroundColor3 or Color3.fromRGB(0,0,0)
    Object.BackgroundTransparency = GivenTable.BackgroundTransparency or 1
    Object.AnchorPoint = GivenTable.AnchorPoint or Vector2.new(0,0)
    Object.Size = GivenTable.Size or UDim2.new(0,0,0,0)
    Object.AutomaticSize = GivenTable.AutomaticSize or Enum.AutomaticSize.None
    Object.Position = GivenTable.Position or UDim2.new(0,0,0,0)
    Object.LayoutOrder = GivenTable.LayoutOrder or 0
    Object.ZIndex = GivenTable.ZIndex or 0
    Object.BorderSizePixel = 0
    if GivenTable.ClassName == "TextLabel" or GivenTable.ClassName == "TextButton" or GivenTable.ClassName == "TextBox" then
        Object.FontFace = Font.new("rbxassetid://12187371324",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
        Object.Text = GivenTable.Text or (GivenTable.ClassName == "TextLabel" and "Text" or GivenTable.ClassName == "TextBox" and "" or "Button")
        Object.TextColor3 = GivenTable.TextColor3 or Color3.fromRGB(255,255,255)
        Object.TextSize = (GivenTable.TextSize or 8)+4
        Object.TextWrapped = GivenTable.TextWrapped or false
        Object.TextTruncate = GivenTable.TextTruncate or Enum.TextTruncate.AtEnd
        Object.TextScaled = GivenTable.TextScaled or false
        Object.TextTransparency = GivenTable.TextTransparency or 0
        Object.TextXAlignment = GivenTable.TextXAlignment or Enum.TextXAlignment.Center
        Object.TextYAlignment = GivenTable.TextYAlignment or Enum.TextYAlignment.Center
    end
    if GivenTable.ClassName == "TextBox" then
        Object.PlaceholderText = GivenTable.PlaceholderText or ""
        Object.PlaceholderColor3 = GivenTable.PlaceholderColor3 or Color3.fromRGB(178,178,178)
        Object.ClearTextOnFocus = GivenTable.ClearTextOnFocus or false
        Object.MultiLine = GivenTable.MultiLine or false
        Object.TextEditable = GivenTable.TextEditable or true
    end
    if GivenTable.ClassName == "ImageLabel" or GivenTable.ClassName == "ImageButton" then
        Object.Image = GivenTable.Image or ""
        Object.ImageColor3 = GivenTable.ImageColor3 or Color3.fromRGB(255,255,255)
        Object.ImageTransparency = GivenTable.ImageTransparency or 0
    end
    if GivenTable.ClassName == "TextButton" or GivenTable.ClassName == "ImageButton" then Object.AutoButtonColor = false end
    if GivenTable.CornerRadius then
        local UICorner = Instance.new("UICorner",Object)
        UICorner.CornerRadius = UDim.new(0,GivenTable.CornerRadius)
    end
    if GivenTable.Padding then
        local UIPadding = Instance.new("UIPadding",Object)
        UIPadding.PaddingBottom = UDim.new(0,GivenTable.Padding)
    end
    if GivenTable.UIStrokeConfig then
        local UIStroke = Instance.new("UIStroke",Object)
        UIStroke.Color = GivenTable.UIStrokeConfig.Color or Color3.fromRGB(0,0,0)
        UIStroke.Thickness = GivenTable.UIStrokeConfig.Thickness or 3
        UIStroke.Transparency = GivenTable.UIStrokeConfig.Transparency or 0.6
    end
    if GivenTable.ListLayoutConfig then
        local UIListLayout = Instance.new("UIListLayout",Object)
        UIListLayout.Padding = GivenTable.ListLayoutConfig.Padding or UDim.new(0,0)
        UIListLayout.FillDirection = GivenTable.ListLayoutConfig.FillDirection or Enum.FillDirection.Vertical
        UIListLayout.SortOrder = GivenTable.ListLayoutConfig.SortOrder or Enum.SortOrder.LayoutOrder
        UIListLayout.HorizontalAlignment = GivenTable.ListLayoutConfig.HorizontalAlignment or Enum.HorizontalAlignment.Left
        UIListLayout.VerticalAlignment = GivenTable.ListLayoutConfig.VerticalAlignment or Enum.VerticalAlignment.Top
    end
    return Object
end

local function RemoveConnections(Element)
    if not JustALibrary.Connections[Element] then return end
    for _,Connection in JustALibrary.Connections[Element] do Connection:Disconnect() end
    JustALibrary.Connections[Element] = nil
end
local IsElementDragging = false
local function MakeDraggable(GivenFrame)
    RemoveConnections(GivenFrame)
    local ConnectionsTable = {}
    JustALibrary.Connections[GivenFrame] = ConnectionsTable
    local IsDragging,CursorPosition,FramePosition,Offset = false
    table.insert(ConnectionsTable,GivenFrame.InputBegan:Connect(function(Input,GameProcessed)
        if not GameProcessed and GivenFrame.Visible and (Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch) then
            CursorPosition = Input.Position
            FramePosition = GivenFrame.AbsolutePosition
            IsDragging = true
        end
    end))
     table.insert(ConnectionsTable,UserInputService.InputChanged:Connect(function(Input)
        if not IsElementDragging and IsDragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
            Offset = Input.Position-CursorPosition
            TweenService:Create(GivenFrame,TweenInfo.new(0.05),{Position = UDim2.fromOffset(FramePosition.X+Offset.X,FramePosition.Y+Offset.Y)}):Play()
        end
    end))
    table.insert(ConnectionsTable,UserInputService.InputEnded:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then IsDragging = false end
    end))
end

local ModalElement = New({
    ClassName = "TextButton",
    Parent = JustALibraryGUI,
    Name = "ModalElement",
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1,1),
    ZIndex = -999,
    Text = "",
    Visible = true
}) ModalElement.Modal = true

local Cursor = New({
    ClassName = "Frame",
    Parent = JustALibraryGUI,
    Name = "Cursor",
    BackgroundColor3 = Color3.fromRGB(255,255,255),
    BackgroundTransparency = 0,
    Position = UDim2.fromOffset(Mouse.X,Mouse.Y),
    Size = UDim2.fromOffset(5,5),
    ZIndex = 999,
    CornerRadius = 8,
    Visible = true
}) local CursorStroke = Instance.new("UIStroke",Cursor)
CursorStroke.Color = Color3.fromRGB(0,0,0)
CursorStroke.Thickness = 1
Mouse.Move:Connect(function() Cursor.Position = UDim2.fromOffset(Mouse.X,Mouse.Y) end)

local NotificationsHolder = New({
    ClassName = "Frame",
    Parent = JustALibraryGUI,
    Name = "NotificationsHolder",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1,1),
    Position = UDim2.new(1,-10,1,-10),
    Size = UDim2.new(0,300,1,0),
    ListLayoutConfig = {
        Padding = UDim.new(0,5),
        VerticalAlignment = Enum.VerticalAlignment.Bottom
    },
    Visible = true
})

function JustALibrary:Unload()
    for _,Element in JustALibrary.Elements do RemoveConnections(Element) end
    pcall(function() JustALibraryGUI:Destroy() LibraryBlur:Destroy() end)
end

function JustALibrary:Notify(GivenTable)
    local NotificationFakeFrame = New({
        ClassName = "Frame",
        Name = "NotificationFakeFrame",
        BackgroundTransparency = 1,
        Size = UDim2.new(1,0,0,0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ZIndex = 999,
        Visible = true
    })
    local NotificationFrame = New({
        ClassName = "Frame",
        Parent = NotificationFakeFrame,
        Name = "NotificationFrame",
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        BackgroundTransparency = 0.4,
        Position = UDim2.fromScale(1.1,0),
        Size = UDim2.new(1,0,0,0),
        AutomaticSize = Enum.AutomaticSize.Y,
        CornerRadius = 8,
        ListLayoutConfig = {SortOrder = Enum.SortOrder.LayoutOrder,HorizontalAlignment = Enum.HorizontalAlignment.Center},
        Visible = true
    })
    local NotificationPadding = Instance.new("UIPadding",NotificationFrame)
    NotificationPadding.PaddingTop = UDim.new(0,8)
    NotificationPadding.PaddingBottom = UDim.new(0,8)
    NotificationPadding.PaddingLeft = UDim.new(0,10)
    NotificationPadding.PaddingRight = UDim.new(0,10)
    local NotificationTopFrame = New({
        ClassName = "Frame",
        Parent = NotificationFrame,
        Name = "NotificationTopFrame",
        BackgroundTransparency = 1,
        Size = UDim2.new(1,0,0,20),
        LayoutOrder = #(NotificationFrame:GetChildren()),
        ListLayoutConfig = {
            Padding = UDim.new(0,8),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center
        },
        Visible = true
    })
    local NotificationIcon = New({
        ClassName = "ImageLabel",
        Parent = NotificationTopFrame,
        Name = "NotificationIcon",
        BackgroundTransparency = 1,
        Size = UDim2.new(0,20,0,20),
        LayoutOrder = #(NotificationTopFrame:GetChildren()),
        Image = GivenTable.Icon and Icons.assets[GivenTable.Icon] or Icons.assets["lucide-bell-ring"],
        ImageColor3 = Color3.fromRGB(255,255,255),
        Visible = true
    })
    local NotificationTitle = New({
        ClassName = "TextLabel",
        Parent = NotificationTopFrame,
        Name = "NotificationTitle",
        BackgroundTransparency = 1,
        Size = UDim2.new(1,-101,1,0),
        LayoutOrder = #(NotificationTopFrame:GetChildren()),
        TextColor3 = Color3.fromRGB(255,255,255),
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = GivenTable.Title or "Notification",
        Visible = true
    })
    local NotificationTimeLabel = New({
        ClassName = "TextLabel",
        Parent = NotificationTopFrame,
        Name = "NotificationTimeLabel",
        LayoutOrder = #(NotificationTopFrame:GetChildren()),
        BackgroundTransparency = 1,
        Size = UDim2.new(0,75,0,20),
        TextColor3 = Color3.fromRGB(200,200,200),
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = os.date("%H:%M:%S"),
        Visible = true
    })
    local NotificationContent = New({
        ClassName = "TextLabel",
        Parent = NotificationFrame,
        Name = "NotificationContent",
        BackgroundTransparency = 1,
        LayoutOrder = #(NotificationFrame:GetChildren()),
        Size = UDim2.fromScale(1,0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextColor3 = Color3.fromRGB(200,200,200),
        TextSize = 11,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = GivenTable.Content or "Hello World!",
        Padding = 5,
        Visible = true
    })
    local NotificationTimeFrame = New({
        ClassName = "Frame",
        Parent = NotificationFrame,
        Name = "NotificationTime",
        BackgroundColor3 = GivenTable.IconColor3 or Color3.fromRGB(255,255,255),
        BackgroundTransparency = 0,
        LayoutOrder = #(NotificationFrame:GetChildren()),
        Size = UDim2.new(0,0,0,3),
        CornerRadius = 8,
        Visible = true
    })
    if GivenTable.Sound then
        local NotificationSound = Instance.new("Sound",NotificationFrame)
        NotificationSound.SoundId = "rbxassetid://"..GivenTable.Sound
        NotificationSound.Volume = GivenTable.SoundVolume or 1
        NotificationSound:Play()
    end NotificationFakeFrame.Parent = NotificationsHolder
    task.spawn(function()
        TweenService:Create(NotificationFrame,TweenInfo.new(0.75,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position = UDim2.fromScale(0,0)}):Play()
        TweenService:Create(NotificationTimeFrame,TweenInfo.new(GivenTable.Time or 3),{Size = UDim2.new(1,0,0,3)}):Play() task.wait(GivenTable.Time or 3)
        TweenService:Create(NotificationFrame,TweenInfo.new(0.75,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position = UDim2.fromScale(1.1,0)}):Play()
        task.wait(0.75) NotificationFakeFrame:Destroy()
    end)
end

function JustALibrary:CreateDraggableLabel(GivenText,Position)
    local DraggableElementHolder = {Type="DraggableLabel"}
    local DraggableFrame = New({
        ClassName = "Frame",
        Name = "Draggable",
        Parent = JustALibraryGUI,
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        BackgroundTransparency = 0.4,
        Size = UDim2.fromOffset(30,30),
        Position = Position or UDim2.new(0,0,0,0),
        AutomaticSize = Enum.AutomaticSize.X,
        CornerRadius = 8,
        Visible = true
    })
    local DraggableText = New({
        ClassName = "TextLabel",
        Parent = DraggableFrame,
        Name = "DraggableLabelText",
        BackgroundTransparency = 1,
        Size = UDim2.new(1,0,0,30),
        AutomaticSize = Enum.AutomaticSize.X,
        TextColor3 = Color3.fromRGB(255,255,255),
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = GivenText or "",
        Visible = true
    }) local TextPadding = Instance.new("UIPadding",DraggableText)
    TextPadding.PaddingTop = UDim.new(0,5)
    TextPadding.PaddingBottom = UDim.new(0,5)
    TextPadding.PaddingLeft = UDim.new(0,5)
    TextPadding.PaddingRight = UDim.new(0,5)
    MakeDraggable(DraggableFrame)

    function DraggableElementHolder:SetText(Text)
        DraggableText.Text = Text or ""
    end
    function DraggableElementHolder:SetVisible(Boolean)
        DraggableFrame.Visible = Boolean
    end
    function DraggableElementHolder:Destroy()
        DraggableFrame:Destroy()
    end
    return DraggableElementHolder
end

function JustALibrary:CreateDraggableButton(GivenText,GivenFunction,Position)
    local DraggableElementHolder = {Type="DraggableButton"}
    local DraggableButton = New({
        ClassName = "TextButton",
        Name = "DraggableButton",
        Parent = JustALibraryGUI,
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        BackgroundTransparency = 0.4,
        Size = UDim2.fromOffset(30,30),
        Position = Position or UDim2.new(0,0,0,0),
        AutomaticSize = Enum.AutomaticSize.X,
        TextColor3 = Color3.fromRGB(255,255,255),
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        Text = GivenText or "",
        CornerRadius = 8,
        Visible = true
    }) DraggableButton.MouseButton1Click:Connect(GivenFunction or function() end)
    local ButtonPadding = Instance.new("UIPadding",DraggableButton)
    ButtonPadding.PaddingTop = UDim.new(0,5)
    ButtonPadding.PaddingBottom = UDim.new(0,5)
    ButtonPadding.PaddingLeft = UDim.new(0,5)
    ButtonPadding.PaddingRight = UDim.new(0,5)
    MakeDraggable(DraggableButton)

    function DraggableElementHolder:SetText(Text)
        DraggableButton.Text = Text or ""
    end
    function DraggableElementHolder:SetVisible(Boolean)
        DraggableButton.Visible = Boolean
    end
    function DraggableElementHolder:Destroy()
        DraggableButton:Destroy()
    end
    return DraggableElementHolder
end

function JustALibrary:CreateWindow(GivenName)
    local Window = {}
    local WindowFrame = New({
        ClassName = "Frame",
        Parent = JustALibraryGUI,
        Name = "WindowFrame",
        Size = UDim2.fromOffset(550,450),
        Position = UDim2.new(0.5,-550/2,0.5,-450/2),
        BackgroundTransparency = 1,
        Active = true,
        Visible = true
    }) MakeDraggable(WindowFrame)
    local WindowTitle = New({
        ClassName = "Frame",
        Parent = WindowFrame,
        Name = "WindowTitle",
        Size = UDim2.new(0.2,0,0,50),
        Position = UDim2.new(0,0,0,-60),
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        BackgroundTransparency = 0.6,
        CornerRadius = 8,
        Visible = true
    })
    local WindowTitleText = New({
        ClassName = "TextLabel",
        Parent = WindowTitle,
        Name = "WindowTitleText",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8,0.8),
        Position = UDim2.fromScale(0.1,0.1),
        TextScaled = true,
        TextColor3 = Color3.fromRGB(255,255,255),
        Text = GivenName or "Window",
        Visible = true
    })
    local WindowTitleButton = New({
        ClassName = "TextButton",
        Parent = WindowTitle,
        Name = "WindowTitleButton",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1,1),
        Text = "",
        Visible = true
    })
    local TabsDivider = New({
        ClassName = "Frame",
        Parent = WindowFrame,
        Name = "TabsDivider",
        Position = UDim2.new(0.2,8,0,-60),
        Size = UDim2.new(0,5,0,50),
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        BackgroundTransparency = 0.6,
        CornerRadius = 8,
        Visible = true
    })
    local TabsFrame = New({
        ClassName = "Frame",
        Parent = WindowFrame,
        Name = "TabsFrame",
        BackgroundTransparency = 1,
        Position = UDim2.new(0.2,21,0,-60),
        Size = UDim2.new(0,math.max(0,WindowFrame.AbsoluteSize.X*0.8-94),0,50),
        ScrollingConfig = {
            ScrollingDirection = "X"
        },
        ListLayoutConfig = {
            Padding = UDim.new(0,5),
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder
        },
        Visible = true
    })
    local SecondTabsDivider = New({
        ClassName = "Frame",
        Parent = WindowFrame,
        Name = "SecondTabsDivider",
        AnchorPoint = Vector2.new(1,0),
        Position = UDim2.new(1,-60,0,-60),
        Size = UDim2.new(0,5,0,50),
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        BackgroundTransparency = 0.6,
        CornerRadius = 8,
        Visible = true
    })
    local NotificationsFrame = New({
        ClassName = "Frame",
        Parent = WindowFrame,
        Name = "NotificationsFrame",
        AnchorPoint = Vector2.new(1,0),
        Size = UDim2.fromOffset(50,50),
        Position = UDim2.new(1,0,0,-60),
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        BackgroundTransparency = 0.6,
        CornerRadius = 8,
        Visible = true
    })
    local NotificationsIcon = New({
        ClassName = "ImageLabel",
        Parent = NotificationsFrame,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5,0.5),
        Position = UDim2.new(0.5,0,0.5,1),
        Size = UDim2.fromOffset(30,30),
        Image = Icons.assets["lucide-bell-ring"],
        Visible = true
    })
    local NotificationsFrameButton = New({
        ClassName = "TextButton",
        Parent = NotificationsFrame,
        Name = "NotificationsFrameButton",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1,1),
        Text = "",
        Visible = true
    })
    local NotificationsContentFrame = New({
        ClassName = "Frame",
        Parent = WindowFrame,
        Name = "NotificationsContentFrame",
        Size = UDim2.fromScale(1,0.9),
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        BackgroundTransparency = 0.6,
        CornerRadius = 8,
        Visible = false,
        ScrollingConfig = {
            ScrollingDirection = "Y"
        },
        ListLayoutConfig = {
            Padding = UDim.new(0,5),
            SortOrder = Enum.SortOrder.LayoutOrder
        }
    })
    local NotificationsContentPadding = Instance.new("UIPadding",NotificationsContentFrame)
    NotificationsContentPadding.PaddingTop = UDim.new(0,5)
    NotificationsContentPadding.PaddingBottom = UDim.new(0,5)
    NotificationsContentPadding.PaddingLeft = UDim.new(0,5)
    NotificationsContentPadding.PaddingRight = UDim.new(0,5)
    local SearchNotificationsInput = New({
        ClassName = "TextBox",
        Parent = WindowFrame,
        Name = "Input",
        BackgroundTransparency = 0.6,
        Size = UDim2.fromScale(0.74,0.09),
        Position = UDim2.fromScale(0,0.91),
        TextColor3 = Color3.fromRGB(255,255,255),
        TextWrapped = true,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextSize = 12,
        PlaceholderText = "Search...",
        ClearTextOnFocus = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        Text = "",
        CornerRadius = 8,
        Visible = false
    })
    local NotificationsClearAllButton = New({
        ClassName = "TextButton",
        Parent = WindowFrame,
        Name = "NotificationsClearAllButton",
        BackgroundTransparency = 0.6,
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        Size = UDim2.fromScale(0.25,0.09),
        Position = UDim2.fromScale(0.75,0.91),
        TextSize = 14,
        TextColor3 = Color3.fromRGB(255,255,255),
        Text = "Clear All",
        CornerRadius = 8,
        Visible = false
    })
    local WindowResizeFrame = New({
        ClassName = "Frame",
        Parent = WindowFrame,
        Name = "WindowResizeFrame",
        BackgroundTransparency = 0.6,
        AnchorPoint = Vector2.new(1,1),
        BackgroundColor3 = Color3.fromRGB(0,0,0),
        Size = UDim2.fromOffset(15,15),
        Position = UDim2.new(1,15,1,15),
        CornerRadius = 8,
        Visible = true
    }) local IsResizing,ResizeStartCursorPos,WindowSize = false
    WindowResizeFrame.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
            IsResizing = true IsElementDragging = true ResizeStartCursorPos = Input.Position WindowSize = WindowFrame.AbsoluteSize
        end
    end)
    UserInputService.InputChanged:Connect(function(Input)
        if IsResizing and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
            WindowFrame.Size = UDim2.fromOffset(math.clamp(WindowSize.X+Input.Position.X-ResizeStartCursorPos.X,400,1000),math.clamp(WindowSize.Y+Input.Position.Y-ResizeStartCursorPos.Y,300,900))
            TabsFrame.Size = UDim2.new(0,math.max(0,math.clamp(WindowSize.X+Input.Position.X-ResizeStartCursorPos.X,400,1000)*0.8-94),0,50)
        end
    end)
    UserInputService.InputEnded:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
            if IsResizing then IsResizing = false IsElementDragging = false end
        end
    end) local ShowWindowButton 
    function Window:ToggleVisible()
        WindowFrame.Visible = not WindowFrame.Visible
        ModalElement.Visible = WindowFrame.Visible
        Cursor.Visible = WindowFrame.Visible
        if JustALibrary.IsMobile then ShowWindowButton:SetVisible(not WindowFrame.Visible) end
        if WindowFrame.Visible then
            TweenService:Create(LibraryBlur,TweenInfo.new(0.1,Enum.EasingStyle.Linear),{Size = 12}):Play()
        else
            TweenService:Create(LibraryBlur,TweenInfo.new(0.25,Enum.EasingStyle.Linear),{Size = 0}):Play()
        end
    end
    ShowWindowButton = JustALibrary:CreateDraggableButton("Show Window",function() Window:ToggleVisible() end,UDim2.fromOffset(25,25)) ShowWindowButton:SetVisible(false)
    WindowTitleButton.MouseButton1Click:Connect(function() Window:ToggleVisible() end)

    NotificationsFrameButton.MouseButton1Click:Connect(function()
        if not NotificationsContentFrame.Visible then
            for _,TabFrames in TabsFrame:GetChildren() do
                if TabFrames:IsA("Frame") then WindowFrame[TabFrames.Name].Visible = false TweenService:Create(TabFrames,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(0,0,0)}):Play()
                    for _,Frame in WindowFrame[TabFrames.Name]:GetChildren() do if Frame:IsA("ScrollingFrame") then Frame.Position = UDim2.new(Frame.Position.X.Scale,Frame.Position.X.Offset,Frame.Position.Y.Scale,0) end end
                end
            end
            NotificationsContentFrame.Visible = true SearchNotificationsInput.Visible = true NotificationsClearAllButton.Visible = true
            TweenService:Create(NotificationsFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(100,100,100)}):Play()
        end
    end)
    NotificationsFrameButton:GetPropertyChangedSignal("GuiState"):Connect(function()
        if NotificationsFrameButton.GuiState == Enum.GuiState.Hover then TweenService:Create(NotificationsIcon,TweenInfo.new(0.1),{Size = UDim2.fromOffset(35,35)}):Play()
        else TweenService:Create(NotificationsIcon,TweenInfo.new(0.1),{Size = UDim2.fromOffset(30,30)}):Play() end
    end)
    local function NormalizeText(Search)
        return (string.lower(Search):gsub("%s+",""))
    end
    local function Search(GivenText)
        local CleanText = NormalizeText(GivenText)
        if CleanText == "" then
            for _,Notify in NotificationsContentFrame:GetChildren() do
                if Notify:IsA("Frame") then Notify.Visible = true end
            end return
        end
        for _,Notify in NotificationsContentFrame:GetChildren() do
            if Notify:IsA("Frame") then
                local IsMatchFound = false
                for _,TextLabel in Notify.NotificationFrame:GetChildren() do
                    if TextLabel:IsA("TextLabel") then
                        local CleanLabelText = NormalizeText(TextLabel.Text)
                        if string.find(CleanLabelText,CleanText,1,true) then IsMatchFound = true break end
                    end
                end Notify.Visible = IsMatchFound
            end
        end
    end SearchNotificationsInput:GetPropertyChangedSignal("Text"):Connect(function() Search(SearchNotificationsInput.Text) end)

    NotificationsClearAllButton.MouseButton1Click:Connect(function()
        for _,Notifications in NotificationsContentFrame:GetChildren() do
            if Notifications:IsA("Frame") then
                TweenService:Create(Notifications.NotificationFrame,TweenInfo.new(0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position = UDim2.fromScale(1.1,0)}):Play()
                task.spawn(function() task.wait(0.6) Notifications:Destroy() end) task.wait(0.05)
            end
        end
    end)
    NotificationsHolder.ChildAdded:Connect(function(Notification)
        local NewNotification = Notification:Clone()
        if NewNotification.NotificationFrame:FindFirstChild("Sound") then NewNotification.NotificationFrame.Sound:Destroy() end
        if NewNotification.NotificationFrame:FindFirstChild("NotificationTime") then NewNotification.NotificationFrame.NotificationTime:Destroy() end
        if NewNotification.NotificationFrame.NotificationContent:FindFirstChild("UIPadding") then NewNotification.NotificationFrame.NotificationContent.UIPadding:Destroy() end
        NewNotification.LayoutOrder = #(NotificationsContentFrame:GetChildren())
        NewNotification.NotificationFrame.Position = UDim2.fromScale(-1.1,0)
        NewNotification.NotificationFrame.Size = UDim2.fromScale(1,1)
        NewNotification.Parent = NotificationsContentFrame
        TweenService:Create(NewNotification.NotificationFrame,TweenInfo.new(0.75,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position = UDim2.fromScale(0,0)}):Play()
    end)

    function Window:AddTab(TabName,TabIcon)
        local Tab = {}
        local TabFrame = New({
            ClassName = "Frame",
            Parent = TabsFrame,
            Name = TabName or "Tab",
            BackgroundColor3 = #JustALibrary.Tabs==0 and Color3.fromRGB(100,100,100) or Color3.fromRGB(0,0,0),
            BackgroundTransparency = 0.6,
            Size = UDim2.fromOffset(50,50),
            LayoutOrder = #(TabsFrame:GetChildren()),
            CornerRadius = 8,
            Visible = true
        })
        local TabIcon = New({
            ClassName = "ImageLabel",
            Parent = TabFrame,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5,0.5),
            Position = UDim2.fromScale(0.5,0.5),
            Size = UDim2.fromOffset(30,30),
            Image = TabIcon and Icons.assets[TabIcon] or "",
            Visible = true
        })
        local TabContentFrame = New({
            ClassName = "Frame",
            Parent = WindowFrame,
            Name = TabName or "Tab",
            BackgroundTransparency = 0.6,
            BackgroundColor3 = Color3.fromRGB(0,0,0),
            Size = UDim2.fromScale(1,1),
            CornerRadius = 8,
            Visible = #JustALibrary.Tabs==0
        })
        local TabContentScrollingFrame = New({
            ClassName = "Frame",
            Parent = TabContentFrame,
            Name = "TabContentScrollingFrame",
            Size = UDim2.new(0.5,-7,1,-10),
            Position = UDim2.fromOffset(5,0),
            BackgroundTransparency = 1,
            ScrollingConfig = {ScrollingDirection = "Y"},
            ListLayoutConfig = {
                Padding = UDim.new(0,4),
                SortOrder = Enum.SortOrder.LayoutOrder
            },
            Visible = true
        })
        local SecondTabContentScrollingFrame = New({
            ClassName = "Frame",
            Parent = TabContentFrame,
            Name = "SecondTabContentScrollingFrame",
            AnchorPoint = Vector2.new(1,0),
            Size = UDim2.new(0.5,-7,1,-10),
            Position = UDim2.new(1,-5,0,0),
            BackgroundTransparency = 1,
            ScrollingConfig = {ScrollingDirection = "Y"},
            ListLayoutConfig = {
                Padding = UDim.new(0,4),
                SortOrder = Enum.SortOrder.LayoutOrder
            },
            Visible = true
        })
        local TabButton = New({
            ClassName = "TextButton",
            Parent = TabFrame,
            Name = "TabButton",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1,1),
            Text = "",
            Visible = true
        })
        TabButton.MouseButton1Click:Connect(function()
            NotificationsContentFrame.Visible = false SearchNotificationsInput.Visible = false NotificationsClearAllButton.Visible = false
            TweenService:Create(NotificationsFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(0,0,0)}):Play()
            for _,TabFrames in TabsFrame:GetChildren() do
                if TabFrames:IsA("Frame") then
                    if TabFrames == TabFrame then
                        WindowFrame[TabFrames.Name].Visible = true
                        for _,Frame in WindowFrame[TabFrames.Name]:GetChildren() do if Frame:IsA("ScrollingFrame") then
                            TweenService:Create(Frame,TweenInfo.new(0.2),{Position = UDim2.new(Frame.Position.X.Scale,Frame.Position.X.Offset,Frame.Position.Y.Scale,5)}):Play()
                        end end TweenService:Create(TabFrames,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(100,100,100)}):Play()
                    else
                        WindowFrame[TabFrames.Name].Visible = false
                        for _,Frame in WindowFrame[TabFrames.Name]:GetChildren() do if Frame:IsA("ScrollingFrame") then Frame.Position = UDim2.new(Frame.Position.X.Scale,Frame.Position.X.Offset,Frame.Position.Y.Scale,0) end end
                        TweenService:Create(TabFrames,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(0,0,0)}):Play()
                    end
                end
            end
        end)
        TabButton:GetPropertyChangedSignal("GuiState"):Connect(function()
            if TabButton.GuiState == Enum.GuiState.Hover then TweenService:Create(TabIcon,TweenInfo.new(0.1),{Size = UDim2.fromOffset(35,35)}):Play()
            else TweenService:Create(TabIcon,TweenInfo.new(0.1),{Size = UDim2.fromOffset(30,30)}):Play() end
        end)

        function Tab:AddContentBox(GivenName,GivenSide,GivenIcon)
            local ContentBox = {HiddenElements = {}}
            local GivenParent = GivenSide == "Right" and SecondTabContentScrollingFrame or TabContentScrollingFrame
            local ContentBoxFrame = New({
                ClassName = "Frame",
                Parent = GivenParent,
                Name = GivenName,
                Size = UDim2.new(1,0,0,30),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = Color3.fromRGB(0,0,0),
                BackgroundTransparency = 0.6,
                CornerRadius = 8,
                Padding = 8,
                LayoutOrder = #(GivenParent:GetChildren()),
                ListLayoutConfig = {
                    Padding = UDim.new(0,5),
                    SortOrder = Enum.SortOrder.LayoutOrder
                },
                Visible = true
            })
            ContentBoxFrame.UIPadding.PaddingTop = UDim.new(0,5)
            ContentBoxFrame.UIPadding.PaddingLeft = UDim.new(0,5)
            ContentBoxFrame.UIPadding.PaddingRight = UDim.new(0,5)
            ContentBoxFrame.UIPadding.PaddingBottom = UDim.new(0,5)
            local ContentBoxTitleFrame = New({
                ClassName = "Frame",
                Parent = ContentBoxFrame,
                Name = "ContentBoxTitleFrame",
                Size = UDim2.new(1,0,0,30),
                BackgroundColor3 = Color3.fromRGB(0,0,0),
                BackgroundTransparency = 0.6,
                CornerRadius = 8,
                Visible = true
            })
            local ContentBoxTitle = New({
                ClassName = "TextLabel",
                Parent = ContentBoxTitleFrame,
                Name = "ContentBoxTitle",
                BackgroundTransparency = 1,
                Size = UDim2.new(1,0,0,30),
                Position = GivenIcon and UDim2.fromOffset(28,0) or UDim2.fromOffset(3,0),
                TextWrapped = true,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.fromRGB(255,255,255),
                Text = GivenName or "ContentBox",
                Visible = true
            })
            if GivenIcon then
                New({
                    ClassName = "ImageLabel",
                    Parent = ContentBoxTitleFrame,
                    Name = "ContentBoxIcon",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(20,20),
                    Position = UDim2.fromOffset(5,5),
                    Image = Icons.assets[GivenIcon],
                    Visible = true
                })
            end
            local ContentBoxPopOut = New({
                ClassName = "ImageButton",
                Parent = ContentBoxTitleFrame,
                Name = "ContentBoxPopOut",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1,0),
                Size = UDim2.fromOffset(20,20),
                Position = UDim2.new(1,-28,0,5),
                Image = Icons.assets["lucide-external-link"],
                Visible = true
            })
            local ContentBoxMinimize = New({
                ClassName = "ImageButton",
                Parent = ContentBoxTitleFrame,
                Name = "ContentBoxMinimize",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1,0),
                Size = UDim2.fromOffset(20,20),
                Position = UDim2.new(1,-5,0,5),
                Image = Icons.assets["lucide-chevron-down"],
                Visible = true
            }) local IsMinimized = false
            ContentBoxMinimize.MouseButton1Click:Connect(function()
                IsMinimized = not IsMinimized
                for _,Element in ContentBoxFrame:GetChildren() do
                    if (Element:IsA("Frame") or Element:IsA("ImageLabel") or Element:IsA("TextButton") or Element:IsA("TextLabel") ) and Element.Name ~= "ContentBoxTitleFrame" and not ContentBox.HiddenElements[Element] then
                        Element.Visible = not IsMinimized
                        if not IsMinimized then TweenService:Create(ContentBoxMinimize,TweenInfo.new(0.2),{Rotation = 0}):Play()
                        else TweenService:Create(ContentBoxMinimize,TweenInfo.new(0.2),{Rotation = 180}):Play() end
                    end
                end
            end)
            ContentBoxPopOut.MouseButton1Click:Connect(function()
                if ContentBoxFrame.Parent ~= GivenParent then
                    RemoveConnections(ContentBoxFrame)
                    ContentBoxFrame.Parent = GivenParent
                    ContentBoxFrame.Size = UDim2.new(1,0,0,30)
                    ContentBoxPopOut.Rotation = 0
                else
                    MakeDraggable(ContentBoxFrame)
                    ContentBoxFrame.Parent = JustALibraryGUI
                    ContentBoxFrame.Size = UDim2.fromOffset(275,30)
                    ContentBoxPopOut.Rotation = 180
                end
            end)

            function ContentBox:AddLabel(Text)
                local LabelHolder = {Type="Label"}
                local LabelText = New({
                    ClassName = "TextLabel",
                    Parent = ContentBoxFrame,
                    Name = "LabelText",
                    BackgroundTransparency = 0.6,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1,0,0,25),
                    LayoutOrder = #(ContentBoxFrame:GetChildren()),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextWrapped = true,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = Text or "Label",
                    CornerRadius = 8,
                    Padding = 5,
                    Visible = true
                })
                LabelText.UIPadding.PaddingTop = UDim.new(0,5)
                LabelText.UIPadding.PaddingLeft = UDim.new(0,5)
                LabelText.UIPadding.PaddingRight = UDim.new(0,5)
                LabelText.UIPadding.PaddingBottom = UDim.new(0,5)

                function LabelHolder:SetText(Text)
                    LabelText.Text = Text or "Label"
                end
                function LabelHolder:SetVisible(Boolean)
                    if Boolean then ContentBox.HiddenElements[LabelText] = nil else ContentBox.HiddenElements[LabelText] = true end
                    LabelText.Visible = Boolean and not IsMinimized
                end
                function LabelHolder:Destroy()
                    LabelText:Destroy()
                end
                return LabelHolder
            end

            function ContentBox:AddDivider()
                local DividerHolder = {Type="Divider"}
                local Divider = New({
                    ClassName = "Frame",
                    Parent = ContentBoxFrame,
                    Name = "Divider",
                    BackgroundTransparency = 0.6,
                    Size = UDim2.new(1,0,0,5),
                    LayoutOrder = #(ContentBoxFrame:GetChildren()),
                    CornerRadius = 8,
                    Visible = true
                })

                function DividerHolder:SetVisible(Boolean)
                    if Boolean then ContentBox.HiddenElements[Divider] = nil else ContentBox.HiddenElements[Divider] = true end
                    Divider.Visible = Boolean and not IsMinimized
                end
                function DividerHolder:Destroy()
                    Divider:Destroy()
                end
                return DividerHolder
            end

            function ContentBox:AddImage(GivenImage,ImageHeight)
                local ImageHolder = {Type="Image"}
                local ImageLabel = New({
                    ClassName = "ImageLabel",
                    Parent = ContentBoxFrame,
                    Name = "ImageLabel",
                    BackgroundTransparency = 0.6,
                    Size = UDim2.new(1,0,0,ImageHeight or 230),
                    LayoutOrder = #(ContentBoxFrame:GetChildren()),
                    Image = GivenImage,
                    CornerRadius = 8,
                    Visible = true
                })

                function ImageHolder:SetImage(Image)
                    ImageLabel.Image = Image
                end
                function ImageHolder:SetVisible(Boolean)
                    if Boolean then ContentBox.HiddenElements[ImageLabel] = nil else ContentBox.HiddenElements[ImageLabel] = true end
                    ImageLabel.Visible = Boolean and not IsMinimized
                end
                function ImageHolder:Destroy()
                    ImageLabel:Destroy()
                end
                return ImageHolder
            end

            function ContentBox:AddButton(GivenTable)
                local ButtonHolder = {Type="Button"}
                local ButtonFakeFrame = New({
                    ClassName = "Frame",
                    Parent = ContentBoxFrame,
                    Name = "ButtonFrame",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,25),
                    LayoutOrder = #(ContentBoxFrame:GetChildren()),
                    Visible = true
                })
                local Button = New({
                    ClassName = "TextButton",
                    Parent = ButtonFakeFrame,
                    Name = "Button",
                    BackgroundTransparency = 0.6,
                    Size = UDim2.fromScale(1,1),
                    TextSize = 12,
                    TextColor3 = Color3.fromRGB(255,255,255),
                    Text = GivenTable.Text or "Label",
                    CornerRadius = 8,
                    Visible = true
                }) Button.MouseButton1Click:Connect(GivenTable.Callback)

                function ButtonHolder:AddKeyPicker(Index,Default)
                    if JustALibrary.IsMobile then
                        local MobileButtonHolder = {}
                        local MobileButtonToggleFrame = New({
                            ClassName = "Frame",
                            Parent = ButtonFakeFrame,
                            BackgroundTransparency = 0.6,
                            AnchorPoint = Vector2.new(1,0),
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.fromOffset(25,25),
                            Position = UDim2.fromScale(1,0),
                            CornerRadius = 8,
                            Padding = 3,
                            Visible = true
                        })
                        MobileButtonToggleFrame.UIPadding.PaddingTop = UDim.new(0,3)
                        MobileButtonToggleFrame.UIPadding.PaddingLeft = UDim.new(0,3)
                        MobileButtonToggleFrame.UIPadding.PaddingRight = UDim.new(0,3)
                        local MobileButtonToggleButton = New({
                            ClassName = "ImageButton",
                            Parent = MobileButtonToggleFrame,
                            Name = "Toggle",
                            Size = UDim2.fromOffset(20,20),
                            Image = Icons.assets["lucide-external-link"],
                            Visible = true
                        }) local IsVisible = false
                        local MobileButton = JustALibrary:CreateDraggableButton(Button.Text,GivenTable.Callback,UDim2.fromOffset(30,30)) MobileButton:SetVisible(IsVisible)
                        MobileButtonToggleButton.MouseButton1Click:Connect(function()
                            IsVisible = not IsVisible
                            MobileButton:SetVisible(IsVisible)
                        end) Button.Size = UDim2.new(1,-30,1,0)
                        Button:GetPropertyChangedSignal("Text"):Connect(function() MobileButton:SetText(Button.Text) end)
                        Button:GetPropertyChangedSignal("Interactable"):Connect(function() 
                            MobileButtonToggleButton.Interactable = Button.Interactable
                            TweenService:Create(MobileButtonToggleButton,TweenInfo.new(0.25),{ImageColor3 = Button.Interactable and Color3.fromRGB(255,255,255) or Color3.fromRGB(125,125,125)}):Play()
                            MobileButton:SetVisible(Button.Interactable)
                            IsVisible = Button.Interactable
                        end)
                        return MobileButtonHolder
                    end
                    local KeybindHolder = {Value = "None",Type="KeyPicker"}
                    local KeybindFrame = New({
                        ClassName = "Frame",
                        Parent = ButtonFakeFrame,
                        Name = "KeybindFrame",
                        BackgroundTransparency = 0.6,
                        BackgroundColor3 = Color3.fromRGB(0,0,0),
                        AnchorPoint = Vector2.new(1,0),
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.fromOffset(25,25),
                        Position = UDim2.fromScale(1,0),
                        CornerRadius = 8,
                        Visible = true
                    })
                    local KeybindButton = New({
                        ClassName = "TextButton",
                        Parent = KeybindFrame,
                        Name = "KeybindButton",
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.fromScale(1,1),
                        TextColor3 = Color3.fromRGB(255,255,255),
                        TextSize = 12,
                        Text = (not Default or table.find(BlacklistedKeys,Default)) and "None" or Default,
                        Padding = 5,
                        Visible = true
                    })
                    KeybindButton.UIPadding.PaddingLeft = UDim.new(0,5)
                    KeybindButton.UIPadding.PaddingRight = UDim.new(0,5)
                    KeybindButton.UIPadding.PaddingBottom = UDim.new(0,0)

                    local Trigger,WaitForKey = Default or "None"
                    KeybindHolder.Value = Trigger
                    UserInputService.InputBegan:Connect(function(Key,GameProcessed)
                        if not GameProcessed and Button.Interactable and not WaitForKey and Key.KeyCode.Name == Trigger and Trigger ~= "None" then GivenTable.Callback() end
                    end)

                    KeybindButton.MouseButton1Click:Connect(function()
                        KeybindButton.Text = "..." Button.Size = UDim2.new(1,-KeybindFrame.AbsoluteSize.X-5,1,0)
                        WaitForKey = UserInputService.InputBegan:Connect(function(Key,GameProcessed)
                            if not GameProcessed and Key.UserInputType == Enum.UserInputType.Keyboard and not table.find(BlacklistedKeys,Key.KeyCode.Name) then
                                Trigger = Key.KeyCode.Name=="Backspace" and "None" or Key.KeyCode.Name
                                KeybindHolder.Value = Trigger KeybindButton.Text = Trigger Button.Size = UDim2.new(1,-KeybindFrame.AbsoluteSize.X-5,1,0)
                                WaitForKey:Disconnect() task.wait() WaitForKey = nil
                            end
                        end)
                    end) Button.Size = UDim2.new(1,-KeybindFrame.AbsoluteSize.X-5,1,0)

                    Button:GetPropertyChangedSignal("Interactable"):Connect(function()
                        if Button.Interactable then
                            KeybindButton.Interactable = true
                            TweenService:Create(KeybindButton,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                        else
                            KeybindButton.Interactable = false
                            TweenService:Create(KeybindButton,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                        end
                    end)

                    function KeybindHolder:SetValue(Key)
                        if WaitForKey then WaitForKey:Disconnect() end WaitForKey = true
                        if not table.find(BlacklistedKeys,Key) then
                            Trigger = Key=="Backspace" and "None" or Key
                            KeybindHolder.Value = Trigger KeybindButton.Text = Trigger Button.Size = UDim2.new(1,-KeybindFrame.AbsoluteSize.X-5,1,0)
                        end task.wait() WaitForKey = nil
                    end
                    JustALibrary.Elements[Index or "Keybind"] = KeybindHolder
                    return KeybindHolder
                end

                function ButtonHolder:SetText(Text)
                    Button.Text = Text or "Button"
                end
                function ButtonHolder:SetDisabled(Boolean)
                    if Boolean then
                        Button.Interactable = false
                        TweenService:Create(Button,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                    else
                        Button.Interactable = true
                        TweenService:Create(Button,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                    end
                end
                function ButtonHolder:SetVisible(Boolean)
                    if Boolean then ContentBox.HiddenElements[ButtonFakeFrame] = nil else ContentBox.HiddenElements[ButtonFakeFrame] = true end
                    ButtonFakeFrame.Visible = Boolean and not IsMinimized
                end
                function ButtonHolder:Destroy()
                    ButtonFakeFrame:Destroy()
                end
                return ButtonHolder
            end

            function ContentBox:AddToggle(GivenTable)
                local ToggleHolder = {Value = false,Type="Toggle"}
                local ToggleFrame = New({
                    ClassName = "Frame",
                    Parent = ContentBoxFrame,
                    Name = "ToggleFrame",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,25),
                    LayoutOrder = #(ContentBoxFrame:GetChildren()),
                    Visible = true
                })
                local ToggleText = New({
                    ClassName = "TextLabel",
                    Parent = ToggleFrame,
                    Name = "ToggleText",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,22),
                    Position = UDim2.fromOffset(3,0),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextSize = 12,
                    Text = GivenTable.Text or "Toggle",
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Visible = true
                })
                local ToggleButtonFrame = New({
                    ClassName = "Frame",
                    Parent = ToggleFrame,
                    Name = "ToggleButtonFrame",
                    BackgroundTransparency = 0.6,
                    BackgroundColor3 = Color3.fromRGB(0,0,0),
                    AnchorPoint = Vector2.new(1,0),
                    Size = UDim2.fromOffset(50,25),
                    Position = UDim2.new(1,-5,0,0),
                    CornerRadius = 20,
                    Visible = true
                })
                local SecondToggleButtonFrame = New({
                    ClassName = "Frame",
                    Parent = ToggleButtonFrame,
                    Name = "SecondToggleButtonFrame",
                    BackgroundTransparency = 0,
                    BackgroundColor3 = Color3.fromRGB(255,255,255),
                    Size = UDim2.fromScale(0.5,1),
                    Position = UDim2.fromScale(0,0),
                    CornerRadius = 20,
                    Visible = true
                })

                local IsToggled = false
                if GivenTable.Default then
                    IsToggled = true
                    ToggleButtonFrame.BackgroundColor3 = Color3.fromRGB(125,125,125)
                    SecondToggleButtonFrame.Position = UDim2.fromScale(0.5,0)
                end ToggleHolder.Value = IsToggled

                local ToggleButton = New({
                    ClassName = "TextButton",
                    Parent = ToggleButtonFrame,
                    Name = "ToggleButton",
                    BackgroundTransparency = 1,
                    Text = "",
                    Size = UDim2.fromScale(1,1),
                    Visible = true
                })
                ToggleButton.MouseButton1Click:Connect(function()
                    IsToggled = not IsToggled
                    ToggleHolder.Value = IsToggled
                    if IsToggled then
                        TweenService:Create(ToggleButtonFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(125,125,125)}):Play()
                        TweenService:Create(SecondToggleButtonFrame,TweenInfo.new(0.25),{Position = UDim2.fromScale(0.5,0)}):Play()
                    else
                        TweenService:Create(ToggleButtonFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(0,0,0)}):Play()
                        TweenService:Create(SecondToggleButtonFrame,TweenInfo.new(0.25),{Position = UDim2.fromScale(0,0)}):Play()
                    end
                    GivenTable.Callback(IsToggled)
                end)

                function ToggleHolder:AddKeyPicker(Index,Default)
                    if JustALibrary.IsMobile then
                        local MobileButtonHolder = {}
                        local MobileButtonToggleFrame = New({
                            ClassName = "Frame",
                            Parent = ToggleFrame,
                            BackgroundTransparency = 0.6,
                            AnchorPoint = Vector2.new(1,0),
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.fromOffset(25,25),
                            Position = UDim2.new(1,-60,0,0),
                            CornerRadius = 8,
                            Padding = 3,
                            Visible = true
                        })
                        MobileButtonToggleFrame.UIPadding.PaddingTop = UDim.new(0,3)
                        MobileButtonToggleFrame.UIPadding.PaddingLeft = UDim.new(0,3)
                        MobileButtonToggleFrame.UIPadding.PaddingRight = UDim.new(0,3)
                        local MobileButtonToggleButton = New({
                            ClassName = "ImageButton",
                            Parent = MobileButtonToggleFrame,
                            Name = "Toggle",
                            Size = UDim2.fromOffset(20,20),
                            Image = Icons.assets["lucide-external-link"],
                            Visible = true
                        }) local IsVisible = false
                        local MobileButton = JustALibrary:CreateDraggableButton(ToggleText.Text,function() ToggleHolder:SetValue(not IsToggled) end,UDim2.fromOffset(30,30)) MobileButton:SetVisible(IsVisible)
                        MobileButtonToggleButton.MouseButton1Click:Connect(function()
                            IsVisible = not IsVisible
                            MobileButton:SetVisible(IsVisible)
                        end)
                        ToggleText:GetPropertyChangedSignal("Text"):Connect(function() MobileButton:SetText(ToggleText.Text) end)
                        ToggleButton:GetPropertyChangedSignal("Interactable"):Connect(function() 
                            MobileButtonToggleButton.Interactable = ToggleButton.Interactable
                            TweenService:Create(MobileButtonToggleButton,TweenInfo.new(0.25),{ImageColor3 = ToggleButton.Interactable and Color3.fromRGB(255,255,255) or Color3.fromRGB(125,125,125)}):Play()
                            MobileButton:SetVisible(ToggleButton.Interactable)
                            IsVisible = ToggleButton.Interactable
                        end)
                        return MobileButtonHolder
                    end
                    local KeybindHolder = {Value = "None",Type="KeyPicker"}
                    local KeybindFrame = New({
                        ClassName = "Frame",
                        Parent = ToggleFrame,
                        Name = "KeybindFrame",
                        BackgroundTransparency = 0.6,
                        BackgroundColor3 = Color3.fromRGB(0,0,0),
                        AnchorPoint = Vector2.new(1,0),
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.fromOffset(25,25),
                        Position = UDim2.new(1,-60,0,0),
                        CornerRadius = 8,
                        Visible = true
                    })
                    local KeybindButton = New({
                        ClassName = "TextButton",
                        Parent = KeybindFrame,
                        Name = "KeybindButton",
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.fromScale(1,1),
                        TextColor3 = Color3.fromRGB(255,255,255),
                        TextSize = 12,
                        Text = (not Default or table.find(BlacklistedKeys,Default)) and "None" or Default,
                        Padding = 5,
                        Visible = true
                    })
                    KeybindButton.UIPadding.PaddingLeft = UDim.new(0,5)
                    KeybindButton.UIPadding.PaddingRight = UDim.new(0,5)
                    KeybindButton.UIPadding.PaddingBottom = UDim.new(0,0)

                    local Trigger,WaitForKey = Default or "None"
                    KeybindHolder.Value = Trigger
                    UserInputService.InputBegan:Connect(function(Key,GameProcessed)
                        if not GameProcessed and ToggleButton.Interactable and not WaitForKey and Key.KeyCode.Name == Trigger and Trigger ~= "None" then ToggleHolder:SetValue(not IsToggled) end
                    end)

                    KeybindButton.MouseButton1Click:Connect(function()
                        KeybindButton.Text = "..."
                        WaitForKey = UserInputService.InputBegan:Connect(function(Key,GameProcessed)
                            if not GameProcessed and Key.UserInputType == Enum.UserInputType.Keyboard and not table.find(BlacklistedKeys,Key.KeyCode.Name) then
                                Trigger = Key.KeyCode.Name=="Backspace" and "None" or Key.KeyCode.Name
                                KeybindHolder.Value = Trigger KeybindButton.Text = Trigger
                                WaitForKey:Disconnect() task.wait() WaitForKey = nil
                            end
                        end)
                    end)

                    ToggleButton:GetPropertyChangedSignal("Interactable"):Connect(function()
                        if ToggleButton.Interactable then
                            KeybindButton.Interactable = true
                            TweenService:Create(KeybindButton,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                        else
                            KeybindButton.Interactable = false
                            TweenService:Create(KeybindButton,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                        end
                    end)

                    function KeybindHolder:SetValue(Key)
                        if WaitForKey then WaitForKey:Disconnect() end WaitForKey = true
                        if not table.find(BlacklistedKeys,Key) then
                            Trigger = Key=="Backspace" and "None" or Key
                            KeybindHolder.Value = Trigger KeybindButton.Text = Trigger
                        end task.wait() WaitForKey = nil
                    end
                    JustALibrary.Elements[Index or "Keybind"] = KeybindHolder
                    return KeybindHolder
                end

                function ToggleHolder:SetText(Text)
                    ToggleText.Text = Text or "Toggle"
                end
                function ToggleHolder:SetValue(Boolean)
                     if IsToggled == Boolean then return end 
                    IsToggled = Boolean
                    ToggleHolder.Value = IsToggled
                    if IsToggled then
                        TweenService:Create(ToggleButtonFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(125,125,125)}):Play()
                        TweenService:Create(SecondToggleButtonFrame,TweenInfo.new(0.25),{Position = UDim2.fromScale(0.5,0)}):Play()
                    else
                        TweenService:Create(ToggleButtonFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(0,0,0)}):Play()
                        TweenService:Create(SecondToggleButtonFrame,TweenInfo.new(0.25),{Position = UDim2.fromScale(0,0)}):Play()
                    end
                    GivenTable.Callback(IsToggled)
                end
                function ToggleHolder:SetDisabled(Boolean)
                    if Boolean then
                        ToggleButton.Interactable = false
                        TweenService:Create(ToggleText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                        TweenService:Create(SecondToggleButtonFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(125,125,125)}):Play()
                    else
                        ToggleButton.Interactable = true
                        TweenService:Create(ToggleText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                        TweenService:Create(SecondToggleButtonFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(255,255,255)}):Play()
                    end
                end
                function ToggleHolder:SetVisible(Boolean)
                    if Boolean then ContentBox.HiddenElements[ToggleFrame] = nil else ContentBox.HiddenElements[ToggleFrame] = true end
                    ToggleFrame.Visible = Boolean and not IsMinimized
                end
                function ToggleHolder:Destroy()
                    ToggleFrame:Destroy()
                end
                JustALibrary.Elements[GivenTable.Index or "Toggle"] = ToggleHolder
                return ToggleHolder
            end

            function ContentBox:AddDropdown(GivenTable)
                local DropdownHolder = {Type="Dropdown"}
                local DropdownFrame = New({
                    ClassName = "Frame",
                    Parent = ContentBoxFrame,
                    Name = "DropdownFrame",
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1,0,0,50),
                    LayoutOrder = #(ContentBoxFrame:GetChildren()),
                    Visible = true
                })
                local DropdownName = New({
                    ClassName = "TextLabel",
                    Parent = DropdownFrame,
                    Name = "DropdownName",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,25),
                    Position = UDim2.fromOffset(3,0),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextSize = 12,
                    Text = GivenTable.Text or "Dropdown",
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 2,
                    Visible = true
                })
                local DropdownButton = New({
                    ClassName = "TextButton",
                    Parent = DropdownFrame,
                    Name = "DropdownButton",
                    BackgroundTransparency = 0.6,
                    BackgroundColor3 = Color3.fromRGB(0,0,0),
                    Size = UDim2.new(1,0,0,25),
                    Position = UDim2.fromOffset(0,25),
                    Text = "",
                    TextTransparency = 1,
                    CornerRadius = 8,
                    Visible = true
                })
                local DropdownValueText = GivenTable.Default and (typeof(GivenTable.Default) == "table" and GivenTable.MultiSelection and table.concat(GivenTable.Default,", ") or typeof(GivenTable.Default) == "string" and GivenTable.Default) or "---"
                local DropdownValue = New({
                    ClassName = "TextLabel",
                    Parent = DropdownButton,
                    Name = "DropdownValue",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,-33,0,25),
                    Position = UDim2.fromOffset(8,0),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextSize = 10,
                    Text = DropdownValueText,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 2,
                    Visible = true
                })
                local DropdownIcon = New({
                    ClassName = "ImageLabel",
                    Parent = DropdownButton,
                    Name = "DropdownIcon",
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1,0),
                    Size = UDim2.new(0,25,0,25),
                    Position = UDim2.new(1,-3,0,0),
                    Image = Icons.assets["lucide-chevron-down"],
                    Visible = true
                })
                local DropdownValuesFrame = New({
                    ClassName = "Frame",
                    Parent = DropdownFrame,
                    Name = "DropdownValuesFrame",
                    BackgroundTransparency = 0.6,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1,0),
                    Position = UDim2.fromOffset(0,55),
                    CornerRadius = 8,
                    ListLayoutConfig = {
                        Padding = UDim.new(0,5),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center
                    },
                    Visible = false
                })
                local DropdownValuesPadding = Instance.new("UIPadding",DropdownValuesFrame)
                DropdownValuesPadding.PaddingTop = UDim.new(0,5)
                DropdownValuesPadding.PaddingBottom = UDim.new(0,5)
                DropdownValuesPadding.PaddingLeft = UDim.new(0,6)
                DropdownValuesPadding.PaddingRight = UDim.new(0,5)

                local SelectedValue = "" if GivenTable.MultiSelection then SelectedValue = {} end
                DropdownHolder.Value = SelectedValue
                local function CreateValue(GivenName,Selected)
                    local ValueFrame = New({
                        ClassName = "Frame",
                        Parent = DropdownValuesFrame,
                        Name = GivenName,
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        Size = UDim2.new(1,0,0,25),
                        LayoutOrder = #(DropdownValuesFrame:GetChildren()),
                        Visible = true
                    })
                    local ValueText = New({
                        ClassName = "TextLabel",
                        Parent = ValueFrame,
                        Name = "ValueText",
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        Size = UDim2.new(0.85,0,0,25),
                        TextColor3 = Selected and Color3.fromRGB(255,255,255) or Color3.fromRGB(75,75,75),
                        TextSize = 12,
                        Text = GivenName,
                        TextTruncate = Enum.TextTruncate.SplitWord,
                        TextWrapped = true,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Visible = true
                    })
                    local ValueButton = New({
                        ClassName = "TextButton",
                        Parent = ValueFrame,
                        Name = "ValueButton",
                        BackgroundTransparency = 0.6,
                        BackgroundColor3 = Color3.fromRGB(75,75,75),
                        AnchorPoint = Vector2.new(1,0.5),
                        Size = UDim2.fromOffset(25,25),
                        Position = UDim2.fromScale(0.99,0.5),
                        Text = "",
                        CornerRadius = 8,
                        Visible = true
                    })
                    local ValueIcon = New({
                        ClassName = "ImageLabel",
                        Parent = ValueButton,
                        Name = "ValueIcon",
                        BackgroundTransparency = 1,
                        ImageTransparency = Selected and 0 or 1,
                        AnchorPoint = Vector2.new(0.5,0.5),
                        Size = UDim2.new(0,20,0,20),
                        Position = UDim2.fromScale(0.5,0.5),
                        Image = Icons.assets["lucide-check"],
                        Visible = true
                    })
                    if Selected then if GivenTable.MultiSelection then table.insert(SelectedValue,GivenName) else SelectedValue = GivenName end DropdownHolder.Value = SelectedValue end 
                    return ValueFrame
                end
                for _,Value in GivenTable.Values or {} do
                    local ValueName = (typeof(Value) == "string" and Value) or (typeof(Value) == "Instance" and Value.Name) or "Value"
                    local ValueFrame = CreateValue(ValueName,GivenTable.Default == Value or typeof(GivenTable.Default) == "table" and GivenTable.MultiSelection and table.find(GivenTable.Default,Value))
                    ValueFrame.ValueButton.MouseButton1Click:Connect(function()
                        for _,Button in DropdownValuesFrame:GetChildren() do
                            if Button:IsA("Frame") then 
                                if not GivenTable.MultiSelection then
                                    if Button.Name == ValueFrame.Name then
                                        if SelectedValue ~= Button.Name then
                                            SelectedValue = Button.Name
                                            DropdownValue.Text = Button.Name
                                            DropdownHolder.Value = SelectedValue
                                            TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                                            TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 0}):Play()
                                            GivenTable.Callback(SelectedValue)
                                        elseif SelectedValue == Button.Name and GivenTable.CanDeselect then
                                            SelectedValue = nil
                                            DropdownValue.Text = "---"
                                            DropdownHolder.Value = SelectedValue
                                            TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(75,75,75)}):Play()
                                            TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 1}):Play()
                                            GivenTable.Callback(SelectedValue)
                                        end
                                    else
                                        TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(75,75,75)}):Play()
                                        TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 1}):Play()
                                    end
                                elseif GivenTable.MultiSelection then
                                    if Button.Name == ValueFrame.Name then
                                        if not table.find(SelectedValue,Button.Name) then
                                            table.insert(SelectedValue,Button.Name)
                                            DropdownValue.Text = table.concat(SelectedValue,", ")
                                            TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                                            TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 0}):Play()
                                            GivenTable.Callback(SelectedValue)
                                        elseif (table.find(SelectedValue,Button.Name) and #SelectedValue>1) or (table.find(SelectedValue,Button.Name) and GivenTable.CanDeselect) then
                                            table.remove(SelectedValue,table.find(SelectedValue,Button.Name))
                                            DropdownValue.Text = #SelectedValue>0 and table.concat(SelectedValue,", ") or "---"
                                            TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(75,75,75)}):Play()
                                            TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 1}):Play()
                                            GivenTable.Callback(SelectedValue)
                                        end
                                    elseif not table.find(SelectedValue,Button.Name) then
                                        TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(75,75,75)}):Play()
                                        TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 1}):Play()
                                    end
                                end
                            end
                        end
                    end)
                end

                DropdownButton.MouseButton1Click:Connect(function()
                    if DropdownValuesFrame.Visible then
                        DropdownValuesFrame.Visible = false
                        TweenService:Create(DropdownIcon,TweenInfo.new(0.25),{Rotation = 0}):Play()
                    else
                        DropdownValuesFrame.Visible = true
                        TweenService:Create(DropdownIcon,TweenInfo.new(0.25),{Rotation = 180}):Play()
                    end
                end)

                function DropdownHolder:SetText(Text)
                    DropdownName.Text = Text or "Dropdown"
                end
                function DropdownHolder:SetValue(Value)
                    if GivenTable.MultiSelection then if typeof(Value) ~= "table" then return end
                        Value = table.clone(Value)
                        table.clear(SelectedValue)
                        for _,Values in Value do
                            local ValueName = (typeof(Values) == "string" and Values) or (typeof(Values) == "Instance" and Values.Name) or nil
                            local IsAllowed = ValueName and not table.find(SelectedValue,ValueName) and DropdownValuesFrame:FindFirstChild(ValueName)
                            if IsAllowed and IsAllowed:IsA("Frame") then table.insert(SelectedValue,ValueName) end
                        end
                        for _, Button in DropdownValuesFrame:GetChildren() do
                            if Button:IsA("Frame") then local IsSelected = table.find(SelectedValue,Button.Name)
                                TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = IsSelected and Color3.fromRGB(255,255,255) or Color3.fromRGB(75,75,75)}):Play()
                                TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = IsSelected and 0 or 1}):Play()
                            end
                        end
                        DropdownValue.Text = #SelectedValue>0 and table.concat(SelectedValue, ", ") or "---"
                        DropdownHolder.Value = SelectedValue
                        GivenTable.Callback(SelectedValue)
                    else
                        local ValueName = (typeof(Value) == "string" and Value) or (typeof(Value) == "Instance" and Value.Name) or nil
                        SelectedValue = nil
                        DropdownValue.Text = "---"
                        for _, Button in DropdownValuesFrame:GetChildren() do
                            if Button:IsA("Frame") then
                                if ValueName and Button.Name == ValueName then
                                    SelectedValue = Button.Name
                                    DropdownValue.Text = Button.Name
                                    TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                                    TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 0}):Play()
                                else
                                    TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(75,75,75)}):Play()
                                    TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 1}):Play()
                                end
                            end
                        end
                        DropdownHolder.Value = SelectedValue
                        GivenTable.Callback(SelectedValue)
                    end
                end
                function DropdownHolder:ReplaceValues(NewValues)
                    if GivenTable.MultiSelection then
                        table.clear(SelectedValue)
                        GivenTable.Callback(SelectedValue)
                    else
                        SelectedValue = nil
                        DropdownHolder.Value = SelectedValue
                        GivenTable.Callback(SelectedValue)
                    end
                    DropdownValue.Text = "---"
                    for _,Button in DropdownValuesFrame:GetChildren() do
                        if Button:IsA("Frame") then Button:Destroy() end
                    end
                    for _,Value in NewValues or {} do
                        local ValueName = (typeof(Value) == "string" and Value) or (typeof(Value) == "Instance" and Value.Name) or "Value"
                        local ValueFrame = CreateValue(ValueName)
                        ValueFrame.ValueButton.MouseButton1Click:Connect(function()
                            for _,Button in DropdownValuesFrame:GetChildren() do
                                if Button:IsA("Frame") then 
                                    if not GivenTable.MultiSelection then
                                        if Button.Name == ValueFrame.Name then
                                            if SelectedValue ~= Button.Name then
                                                SelectedValue = Button.Name
                                                DropdownValue.Text = Button.Name
                                                DropdownHolder.Value = SelectedValue
                                                TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                                                TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 0}):Play()
                                                GivenTable.Callback(SelectedValue)
                                            elseif SelectedValue == Button.Name and GivenTable.CanDeselect then
                                                SelectedValue = nil
                                                DropdownValue.Text = "---"
                                                DropdownHolder.Value = SelectedValue
                                                TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(75,75,75)}):Play()
                                                TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 1}):Play()
                                                GivenTable.Callback(SelectedValue)
                                            end
                                        else
                                            TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(75,75,75)}):Play()
                                            TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 1}):Play()
                                        end
                                    elseif GivenTable.MultiSelection then
                                        if Button.Name == ValueFrame.Name then
                                            if not table.find(SelectedValue,Button.Name) then
                                                table.insert(SelectedValue,Button.Name)
                                                DropdownValue.Text = table.concat(SelectedValue,", ")
                                                TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                                                TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 0}):Play()
                                                GivenTable.Callback(SelectedValue)
                                            elseif (table.find(SelectedValue,Button.Name) and #SelectedValue>1) or (table.find(SelectedValue,Button.Name) and GivenTable.CanDeselect) then
                                                table.remove(SelectedValue,table.find(SelectedValue,Button.Name))
                                                DropdownValue.Text = #SelectedValue>0 and table.concat(SelectedValue,", ") or "---"
                                                TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(75,75,75)}):Play()
                                                TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 1}):Play()
                                                GivenTable.Callback(SelectedValue)
                                            end
                                        elseif not table.find(SelectedValue,Button.Name) then
                                            TweenService:Create(Button.ValueText,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(75,75,75)}):Play()
                                            TweenService:Create(Button.ValueButton.ValueIcon,TweenInfo.new(0.25),{ImageTransparency = 1}):Play()
                                        end
                                    end
                                end
                            end
                        end)
                    end
                end
                function DropdownHolder:GetActiveValues()
                    if  GivenTable.MultiSelection and typeof(SelectedValue) == "table" then
                        return table.clone(SelectedValue)
                    end return SelectedValue
                end
                function DropdownHolder:SetDisabled(Boolean)
                    DropdownValuesFrame.Visible = false
                    if Boolean then
                        DropdownButton.Interactable = false
                        TweenService:Create(DropdownIcon,TweenInfo.new(0.25),{Rotation = 0}):Play()
                        TweenService:Create(DropdownIcon,TweenInfo.new(0.25),{ImageColor3 = Color3.fromRGB(125,125,125)}):Play()
                        TweenService:Create(DropdownName,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                        TweenService:Create(DropdownValue,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                    else
                        DropdownButton.Interactable = true
                        TweenService:Create(DropdownIcon,TweenInfo.new(0.25),{ImageColor3 = Color3.fromRGB(255,255,255)}):Play()
                        TweenService:Create(DropdownName,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(225,225,225)}):Play()
                        TweenService:Create(DropdownValue,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                    end
                    
                end
                function DropdownHolder:SetVisible(Boolean)
                    TweenService:Create(DropdownIcon,TweenInfo.new(0.25),{Rotation = 0}):Play()
                    if Boolean then ContentBox.HiddenElements[DropdownFrame] = nil else ContentBox.HiddenElements[DropdownFrame] = true end
                    DropdownFrame.Visible = Boolean and not IsMinimized
                end
                function DropdownHolder:Destroy()
                    DropdownFrame:Destroy()
                end
                JustALibrary.Elements[GivenTable.Index or "Dropdown"] = DropdownHolder
                return DropdownHolder
            end

            function ContentBox:AddInput(GivenTable)
                local InputHolder = {Value = GivenTable.Default or "",Type="Input"}
                local InputFakeFrame = New({
                    ClassName = "Frame",
                    Parent = ContentBoxFrame,
                    Name = "InputFakeFrame",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,50),
                    LayoutOrder = #(ContentBoxFrame:GetChildren()),
                    Visible = true
                })
                local InputName = New({
                    ClassName = "TextLabel",
                    Parent = InputFakeFrame,
                    Name = "InputName",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,25),
                    Position = UDim2.fromOffset(3,0),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = GivenTable.Text,
                    Visible = true
                })
                local InputFrame = New({
                    ClassName = "Frame",
                    Parent = InputFakeFrame,
                    Name = "InputFrame",
                    BackgroundTransparency = 0.6,
                    BackgroundColor3 = Color3.fromRGB(0,0,0),
                    Size = UDim2.new(1,0,0,25),
                    Position = UDim2.fromOffset(0,25),
                    CornerRadius = 8,
                    Visible = true
                })
                local Input = New({
                    ClassName = "TextBox",
                    Parent = InputFrame,
                    Name = "Input",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,25),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextWrapped = true,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    PlaceholderText = GivenTable.Placeholder or "",
                    ClearTextOnFocus = GivenTable.ClearTextOnFocus or false,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = GivenTable.Default or "",
                    Padding = 5,
                    Visible = true
                })
                Input.UIPadding.PaddingTop = UDim.new(0,5)
                Input.UIPadding.PaddingLeft = UDim.new(0,5)
                Input.UIPadding.PaddingRight = UDim.new(0,5)

                local WaitingForFinish = false
                Input:GetPropertyChangedSignal("Text"):Connect(function()
                    if not GivenTable.Finished then
                        InputHolder.Value = Input.Text
                        GivenTable.Callback(Input.Text)
                    elseif GivenTable.Finished and not WaitingForFinish then
                        WaitingForFinish = true
                        while Input.CursorPosition ~= -1 do task.wait() end
                        InputHolder.Value = Input.Text
                        GivenTable.Callback(Input.Text)
                        WaitingForFinish = false
                    end
                end)

				function InputHolder:SetText(Text)
                    InputName.Text = Text or "Input"
                end
                function InputHolder:SetValue(NewValue)
                    Input.Text = NewValue
                    GivenTable.Callback(Input.Text)
                end
                function InputHolder:SetDisabled(Boolean)
                    if Boolean then
                        Input.Interactable = false
                        TweenService:Create(InputName,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                        TweenService:Create(Input,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                    else
                        Input.Interactable = true
                        TweenService:Create(InputName,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                        TweenService:Create(Input,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                    end
                end
                function InputHolder:SetVisible(Boolean)
                    if Boolean then ContentBox.HiddenElements[InputFakeFrame] = nil else ContentBox.HiddenElements[InputFakeFrame] = true end
                    InputFakeFrame.Visible = Boolean and not IsMinimized
                end
                function InputHolder:Destroy()
                    InputFakeFrame:Destroy()
                end
                JustALibrary.Elements[GivenTable.Index or "Input"] = InputHolder
                return InputHolder
            end

            function ContentBox:AddKeyPicker(GivenTable)
                local KeybindHolder = {Value = "None",Type="KeyPicker"}
                local KeybindFakeFrame = New({
                    ClassName = "Frame",
                    Parent = ContentBoxFrame,
                    Name = "KeybindFakeFrame",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,25),
                    LayoutOrder = #(ContentBoxFrame:GetChildren()),
                    Visible = true
                })
                local KeybindName = New({
                    ClassName = "TextLabel",
                    Parent = KeybindFakeFrame,
                    Name = "KeybindName",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1,1),
                    Position = UDim2.fromOffset(3,0),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = GivenTable.Text or "Keybind",
                    Visible = true
                })
                local KeybindFrame = New({
                    ClassName = "Frame",
                    Parent = KeybindFakeFrame,
                    Name = "KeybindFrame",
                    BackgroundTransparency = 0.6,
                    BackgroundColor3 = Color3.fromRGB(0,0,0),
                    AnchorPoint = Vector2.new(1,0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2.fromOffset(25,25),
                    Position = UDim2.fromScale(1,0),
                    CornerRadius = 8,
                    Visible = true
                })
                local KeybindButton = New({
                    ClassName = "TextButton",
                    Parent = KeybindFrame,
                    Name = "KeybindButton",
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2.fromScale(1,1),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextSize = 12,
                    Text = (not GivenTable.Default or table.find(BlacklistedKeys,GivenTable.Default)) and "None" or GivenTable.Default,
                    Padding = 5,
                    Visible = true
                })
                KeybindButton.UIPadding.PaddingLeft = UDim.new(0,5)
                KeybindButton.UIPadding.PaddingRight = UDim.new(0,5)
                KeybindButton.UIPadding.PaddingBottom = UDim.new(0,0)

                local Trigger,IsDisabled,WaitForKey = GivenTable.Default or "None",false
                KeybindHolder.Value = Trigger
                UserInputService.InputBegan:Connect(function(Key,GameProcessed)
                    if not GameProcessed and not IsDisabled and not WaitForKey and Key.KeyCode.Name == Trigger and Trigger ~= "None" then GivenTable.Callback() end
                end)

                KeybindButton.MouseButton1Click:Connect(function()
                    KeybindButton.Text = "..."
                    WaitForKey = UserInputService.InputBegan:Connect(function(Key,GameProcessed)
                        if not GameProcessed and Key.UserInputType == Enum.UserInputType.Keyboard and not table.find(BlacklistedKeys,Key.KeyCode.Name) then
                            Trigger = Key.KeyCode.Name
                            if Trigger == "Backspace" then Trigger = "None" end
                            KeybindHolder.Value = Trigger KeybindButton.Text = Trigger
                            task.wait() WaitForKey:Disconnect() WaitForKey = nil
                        end
                    end)
                end)

				function KeybindHolder:SetText(Text)
                    KeybindName.Text = Text or "Keybind"
                end
                function KeybindHolder:SetValue(Key)
                    if WaitForKey then WaitForKey:Disconnect() end WaitForKey = true
                    if not table.find(BlacklistedKeys,Key) then
                        Trigger = Key
                        if Trigger == "Backspace" then Trigger = "None" end
                        KeybindHolder.Value = Trigger KeybindButton.Text = Trigger
                    end task.wait() WaitForKey = nil
                end
                function KeybindHolder:SetDisabled(Boolean)
                    if Boolean then
                        KeybindButton.Interactable = false
                        IsDisabled = true
                        TweenService:Create(KeybindName,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                    else
                        KeybindButton.Interactable = true
                        IsDisabled = false
                        TweenService:Create(KeybindName,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(255,255,255)}):Play()
                    end
                end
                function KeybindHolder:SetVisible(Boolean)
                    if Boolean then ContentBox.HiddenElements[KeybindFakeFrame] = nil else ContentBox.HiddenElements[KeybindFakeFrame] = true end
                    KeybindFakeFrame.Visible = Boolean and not IsMinimized
                end
                function KeybindHolder:Destroy()
                    KeybindFakeFrame:Destroy()
                end
                JustALibrary.Elements[GivenTable.Index or "Keybind"] = KeybindHolder
                return KeybindHolder
            end

           function ContentBox:AddSlider(GivenTable)
                local SliderHolder = {Value = GivenTable.Default or GivenTable.Min,Type="Slider"}
                local SliderFakeFrame = New({
                    ClassName = "Frame",
                    Parent = ContentBoxFrame,
                    Name = "SliderFakeFrame",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,35),
                    LayoutOrder = #(ContentBoxFrame:GetChildren()),
                    Visible = true
                })
                local SliderName = New({
                    ClassName = "TextLabel",
                    Parent = SliderFakeFrame,
                    Name = "SliderName",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1,0,0,25),
                    Position = UDim2.fromOffset(3,0),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextSize = 12,
                    TextTruncate = Enum.TextTruncate.None,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = GivenTable.Text,
                    Visible = true
                })
                local SliderValue = New({
                    ClassName = "TextLabel",
                    Parent = SliderFakeFrame,
                    Name = "SliderValue",
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1,0),
                    Size = UDim2.new(1,0,0,25),
                    Position = UDim2.new(1,-3,0,0),
                    TextColor3 = Color3.fromRGB(255,255,255),
                    TextSize = 12,
                    TextTruncate = Enum.TextTruncate.None,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Text = (GivenTable.Default or GivenTable.Min)..(GivenTable.Suffix and " "..GivenTable.Suffix or ""),
                    Visible = true
                })
                local SliderFrame = New({
                    ClassName = "Frame",
                    Parent = SliderFakeFrame,
                    Name = "SliderFrame",
                    BackgroundTransparency = 0.6,
                    BackgroundColor3 = Color3.fromRGB(0,0,0),
                    Size = UDim2.new(1,0,0,10),
                    Position = UDim2.fromOffset(0,25),
                    CornerRadius = 4,
                    Visible = true
                })
                local SecondSliderFrame = New({
                    ClassName = "Frame",
                    Parent = SliderFrame,
                    Name = "SecondSliderFrame",
                    BackgroundTransparency = 0,
                    BackgroundColor3 = Color3.fromRGB(255,255,255),
                    Size = UDim2.fromScale(math.clamp(((GivenTable.Default or GivenTable.Min)-GivenTable.Min)/(GivenTable.Max-GivenTable.Min),0,1) or 0,1),
                    CornerRadius = 4,
                    Visible = true
                })

                local function Round(GivenValue,RoundTo)
                    if not RoundTo or RoundTo<=0 then return math.floor(GivenValue+0.5) end
                    return math.floor(GivenValue*10^RoundTo+0.5)/10^RoundTo
                end
                local function Calculate(GivenValue)
                    local NewValue = Round(math.clamp(GivenValue,GivenTable.Min,GivenTable.Max),GivenTable.RoundTo)
                    SliderHolder.Value = NewValue
                    SliderValue.Text = tostring(NewValue)..(GivenTable.Suffix and " "..GivenTable.Suffix or "")
                    TweenService:Create(SecondSliderFrame,TweenInfo.new(0.1),{Size = UDim2.fromScale((GivenTable.Max>GivenTable.Min) and math.clamp((NewValue-GivenTable.Min)/(GivenTable.Max-GivenTable.Min),0,1) or 0,1)}):Play()
                    GivenTable.Callback(NewValue)
                end
                local function TrackMove(CursorX)
                    local FrameSize,FramePosition = SliderFrame.AbsoluteSize.X,SliderFrame.AbsolutePosition.X if FrameSize<=0 then return end
                    Calculate(GivenTable.Min+math.clamp((CursorX-FramePosition)/FrameSize,0,1)*(GivenTable.Max-GivenTable.Min))
                end

                local IsSliderDragging = false
                SliderFakeFrame.InputBegan:Connect(function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        IsSliderDragging = true IsElementDragging = true TrackMove(Input.Position.X)
                    end
                end)
                UserInputService.InputChanged:Connect(function(Input)
                    if IsSliderDragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
                        TrackMove(Input.Position.X)
                    end
                end)
                UserInputService.InputEnded:Connect(function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then IsSliderDragging = false IsElementDragging = false end
                end)

                function SliderHolder:SetText(Text)
                    SliderName.Text = Text or "Slider"
                end
                function SliderHolder:SetValue(Num)
                    if not Num or typeof(Num) ~= "number" then return end Calculate(Num)
                end
                function SliderHolder:SetDisabled(Boolean)
                    SliderFakeFrame.Interactable = not Boolean
                    if SliderFakeFrame.Interactable then
                        TweenService:Create(SliderName,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(225,225,225)}):Play()
                        TweenService:Create(SliderValue,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(225,225,225)}):Play()
                        TweenService:Create(SliderFakeFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(225,225,225)}):Play()
                    else
                        TweenService:Create(SliderName,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                        TweenService:Create(SliderValue,TweenInfo.new(0.25),{TextColor3 = Color3.fromRGB(125,125,125)}):Play()
                        TweenService:Create(SliderFakeFrame,TweenInfo.new(0.25),{BackgroundColor3 = Color3.fromRGB(125,125,125)}):Play()
                    end
                end
                function SliderHolder:SetVisible(Boolean)
                    if Boolean then ContentBox.HiddenElements[SliderFakeFrame] = nil else ContentBox.HiddenElements[SliderFakeFrame] = true end
                    SliderFakeFrame.Visible = Boolean and not IsMinimized
                end
                function SliderHolder:Destroy()
                    SliderFakeFrame:Destroy()
                end
                JustALibrary.Elements[GivenTable.Index or "Slider"] = SliderHolder
                return SliderHolder
            end
            return ContentBox
        end
        table.insert(JustALibrary.Tabs,Tab)
        return Tab
    end
    return Window
end

function SetupSaveManager(GivenTable)
    if not isfolder or not makefolder or not isfile or not listfiles or not readfile or not writefile or not delfile then return end
    local SaveManager,ConfigName,ImportMode,ImportJSONCode,SelectedConfig,ConfigsDropdown,CurrentAutoload = {},"Config",false
    if not GivenTable.Tab or not table.find(JustALibrary.Tabs,GivenTable.Tab) or not GivenTable.MainFolderName then return end
    local MainFolder = isfolder(GivenTable.MainFolderName)
    if not MainFolder then makefolder(GivenTable.MainFolderName) end
    local function RefreshList()
        local FilesPath,FilesList = listfiles(GivenTable.MainFolderName),{}
        for _,Path in FilesPath do
            if string.match(Path,"([^/\\]+)$") ~= "Autoload.lib" then table.insert(FilesList,string.match(Path,"([^/\\]+)$")) end
        end ConfigsDropdown:ReplaceValues(FilesList)
    end
    local SaveManagerContentBox = GivenTable.Tab:AddContentBox(GivenTable.Name or "Save manager","Right","lucide-folder-open")
    SaveManagerContentBox:AddInput({
        Text = "Config name",
        Index = GivenTable.MainFolderName.."SaveManagerConfigName",
        Placeholder = "Config name here...",
        Callback = function(Value) ConfigName = Value end
    })
    SaveManagerContentBox:AddButton({
        Text = "Create config",
        Callback = function() if ConfigName == "" then return end
            if ImportMode and ImportJSONCode then
                local Success = pcall(function() HttpService:JSONDecode(ImportJSONCode) end)
                if not Success then JustALibrary:Notify({Title="Save manager",Content="Invalid JSON"}) return end
                writefile(GivenTable.MainFolderName.."/"..ConfigName..".lib",ImportJSONCode)
            else
                local Config = {}
                for Index,Elements in JustALibrary.Elements do
                    if not string.find(Index,"SaveManager") then
                        if GivenTable.FilterIndexMode and GivenTable.FilterIndex then
                            if GivenTable.FilterIndexMode == "Exclude" and not table.find(GivenTable.FilterIndex,Index) then
                                Config[Index] = {Name = Index,Value = Elements.Value}
                            elseif GivenTable.FilterIndexMode == "Selected" and table.find(GivenTable.FilterIndex,Index) then
                                Config[Index] = {Name = Index,Value = Elements.Value}
                            end
                        else
                            Config[Index] = {Name = Index,Value = Elements.Value}
                        end
                    end
                end writefile(GivenTable.MainFolderName.."/"..ConfigName..".lib",HttpService:JSONEncode(Config))
            end RefreshList() JustALibrary.Elements[GivenTable.MainFolderName.."SaveManagerConfigName"]:SetValue("")
        end
    })
    SaveManagerContentBox:AddToggle({
        Text = "Import",
        Index = GivenTable.MainFolderName.."SaveManagerImportMode",
        Callback = function(Value)
            ImportMode = Value
            JustALibrary.Elements[GivenTable.MainFolderName.."SaveManagerJSONCode"]:SetVisible(ImportMode)
        end
    })
    SaveManagerContentBox:AddInput({
        Text = "JSON Code",
        Index = GivenTable.MainFolderName.."SaveManagerJSONCode",
        Placeholder = "JSON here...",
        Finished = true,
        Callback = function(Value) ImportJSONCode = Value end
    })
    JustALibrary.Elements[GivenTable.MainFolderName.."SaveManagerJSONCode"]:SetVisible(false)
    SaveManagerContentBox:AddDivider()
    ConfigsDropdown = SaveManagerContentBox:AddDropdown({
        Text = "Configs list",
        Index = GivenTable.MainFolderName.."SaveManagerConfigsList",
        MaxVisibleValues = "Auto",
        Callback = function(Value) SelectedConfig = tostring(Value) end
    })
    SaveManagerContentBox:AddButton({
        Text = "Force refresh list",
        Callback = RefreshList
    })
    SaveManagerContentBox:AddDivider()
    SaveManagerContentBox:AddButton({
        Text = "Load config",
        Callback = function()
            if not isfile(GivenTable.MainFolderName.."/"..SelectedConfig) then return end
            local ConfigData = HttpService:JSONDecode(readfile(GivenTable.MainFolderName.."/"..SelectedConfig))
            for Index,Elements in JustALibrary.Elements do
                if ConfigData[Index] and ConfigData[Index].Name == Index then task.spawn(function() Elements:SetValue(ConfigData[Index].Value) end) end
            end
            JustALibrary:Notify({
                Title = "Save manager",
                Content = "Loaded config: "..SelectedConfig,
                Icon = "lucide-file-check"
            }) JustALibrary.Elements[GivenTable.MainFolderName.."SaveManagerConfigName"]:SetValue("")
        end
    }) if GivenTable.Autoload then
    SaveManagerContentBox:AddButton({
        Text = "Set as autoload",
        Callback = function()
            if not SelectedConfig then return end writefile(GivenTable.MainFolderName.."/Autoload.lib","return '"..SelectedConfig.."'") CurrentAutoload:SetText("Current Autoload: "..SelectedConfig)
        end
    }) end
    SaveManagerContentBox:AddButton({
        Text = "Export (Copy JSON)",
        Callback = function()
            if not SelectedConfig or not setclipboard then return end setclipboard(readfile(GivenTable.MainFolderName.."/"..SelectedConfig))
        end
    })
    SaveManagerContentBox:AddButton({
        Text = "Delete config",
        Callback = function()
            if not SelectedConfig then return end delfile(GivenTable.MainFolderName.."/"..SelectedConfig) RefreshList()
        end
    }) if GivenTable.Autoload then
    SaveManagerContentBox:AddDivider()
    CurrentAutoload = SaveManagerContentBox:AddLabel("Current Autoload: None")
    SaveManagerContentBox:AddButton({
        Text = "Reset autoload",
        Callback = function() if isfile(GivenTable.MainFolderName.."/Autoload.lib") then delfile(GivenTable.MainFolderName.."/Autoload.lib") CurrentAutoload:SetText("Current Autoload: None") end end
    }) end RefreshList()
    if GivenTable.Autoload and isfile(GivenTable.MainFolderName.."/Autoload.lib") then
        local AutoloadConfigName = loadfile(GivenTable.MainFolderName.."/Autoload.lib")()
        if AutoloadConfigName then
            CurrentAutoload:SetText("Current Autoload: "..AutoloadConfigName)
            local FilesPath = listfiles(GivenTable.MainFolderName)
            for _,Path in FilesPath do
                if string.match(Path,"([^/\\]+)$") == AutoloadConfigName then
                    local ConfigData = HttpService:JSONDecode(readfile(GivenTable.MainFolderName.."/"..AutoloadConfigName))
                    for Index,Elements in JustALibrary.Elements do
                        if ConfigData[Index] and ConfigData[Index].Name == Index then task.spawn(function() Elements:SetValue(ConfigData[Index].Value) end) end
                    end
                    JustALibrary:Notify({
                        Title = "Save manager",
                        Content = "Loaded config: "..AutoloadConfigName,
                        Icon = "lucide-file-check"
                    }) break
                end
            end
        end
    end
end return JustALibrary
