local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Vector3-new/MyLibrary/refs/heads/main/Library.Lua"))()

-- 1. Create Main Window
local MainWindow = Library:CreateWindow("Example")
-- MainWindow:ToggleVisible() -- Toggle window visibility

-- 2. Notifications
Library:Notify({
    Title = "Welcome",
    Content = "Library has been successfully loaded!",
    Icon = "lucide-bell-ring", -- Uses Lucide icons from your Icons.Lua
    IconColor3 = Color3.fromRGB(100, 200, 255), -- Color of the timer progress bar
    Time = 5,
    -- Sound = "1234567890", -- Optional Roblox Sound ID
    -- SoundVolume = 1
})

-- 3. Standalone Draggable Elements (HUD)
local DraggableLabel = Library:CreateDraggableLabel("Status: Active", UDim2.fromOffset(20, 100))
-- DraggableLabel:SetText("Status: Idle")
-- DraggableLabel:SetVisible(true)
-- DraggableLabel:Destroy()

local DraggableButton = Library:CreateDraggableButton("Toggle UI", function()
    MainWindow:ToggleVisible()
end, UDim2.fromOffset(20, 140))
-- DraggableButton:SetText("Hide UI")
-- DraggableButton:SetVisible(true)
-- DraggableButton:Destroy()

-- 4. Tabs (1st argument is ignored, 2nd argument is the icon name)
local MainTab = MainWindow:AddTab("Main", "lucide-home")
local VisualsTab = MainWindow:AddTab("Visuals", "lucide-eye")
local SettingsTab = MainWindow:AddTab("Settings", "lucide-settings")

-- 5. Content Boxes (Sides: "Left" or "Right")
local LeftBox = MainTab:AddContentBox("General Controls", "Left", "lucide-sliders")
local RightBox = MainTab:AddContentBox("Interactive Elements", "Right", "lucide-box")

-- 6. Elements inside Left ContentBox

-- Label
local MyLabel = LeftBox:AddLabel("This is a standard text label. It wraps automatically.")
-- MyLabel:SetText("Updated label text!")
-- MyLabel:SetVisible(true)
-- MyLabel:Destroy()

-- Divider
local MyDivider = LeftBox:AddDivider()
-- MyDivider:SetVisible(true)
-- MyDivider:Destroy()

-- Image (1st argument: Image ID, 2nd argument: Height)
local MyImage = LeftBox:AddImage("rbxassetid://10822217003", 120)
-- MyImage:SetImage("rbxassetid://1234567890")
-- MyImage:SetVisible(true)
-- MyImage:Destroy()

-- Button + KeyPicker (creates a draggable button on mobile)
local MyButton = LeftBox:AddButton({
    Text = "Trigger Notification",
    Callback = function()
        Library:Notify({
            Title = "Button Clicked",
            Content = "You pressed the example button!",
            Icon = "lucide-check",
            IconColor3 = Color3.fromRGB(0, 255, 128),
            Time = 3
        })
    end
})
-- Store KeyPicker in a separate variable to avoid overwriting MyButton
local MyButtonBind = MyButton:AddKeyPicker("ButtonKeybind", "F")
-- MyButton:SetText("New Button Text")
-- MyButton:SetDisabled(false)
-- MyButton:SetVisible(true)
-- MyButton:Destroy()
-- MyButtonBind:SetValue("G") -- PC only

-- Toggle + KeyPicker
local MyToggle = LeftBox:AddToggle({
    Text = "Enable Feature",
    Index = "ExampleToggle", -- Required for SaveManager to save this element
    Default = false,
    Callback = function(Value)
        print("Toggle state changed to:", Value)
    end
})
local MyToggleBind = MyToggle:AddKeyPicker("ToggleKeybind", "T")
-- MyToggle:SetText("Updated Toggle")
-- MyToggle:SetValue(true)
-- MyToggle:SetDisabled(false)
-- MyToggle:SetVisible(true)
-- MyToggle:Destroy()
-- MyToggleBind:SetValue("Y") -- PC only

-- 7. Elements inside Right ContentBox

-- Slider
local MySlider = RightBox:AddSlider({
    Text = "WalkSpeed",
    Index = "WalkSpeedSlider",
    Min = 16,
    Max = 250,
    Default = 16,
    RoundTo = 0, -- Number of decimal places (0 for integers, 1 for 0.1, etc.)
    Suffix = "studs/s",
    Callback = function(Value)
        local Character = game:GetService("Players").LocalPlayer.Character
        if Character and Character:FindFirstChild("Humanoid") then
            Character.Humanoid.WalkSpeed = Value
        end
    end
})
-- MySlider:SetText("Speed")
-- MySlider:SetValue(50)
-- MySlider:SetDisabled(false)
-- MySlider:SetVisible(true)
-- MySlider:Destroy()

-- Text Input
local MyInput = RightBox:AddInput({
    Text = "Custom Message",
    Index = "CustomMessageInput",
    Default = "",
    Placeholder = "Type something here...",
    ClearTextOnFocus = false,
    Finished = true, -- true = triggers only on Enter/focus lost; false = triggers on every keystroke
    Callback = function(Value)
        print("Input text:", Value)
    end
})
-- MyInput:SetText("New Input Title")
-- MyInput:SetValue("Hello!")
-- MyInput:SetDisabled(false)
-- MyInput:SetVisible(true)
-- MyInput:Destroy()

-- Standalone KeyPicker (Keybind)
local MyKeybind = RightBox:AddKeyPicker({
    Text = "Toggle UI Keybind",
    Index = "ToggleUIKeybind",
    Default = "RightShift", -- Backspace clears the bind to "None"
    Callback = function()
        MainWindow:ToggleVisible()
    end
})
-- MyKeybind:SetText("Menu Key")
-- MyKeybind:SetValue("Insert")
-- MyKeybind:SetDisabled(false)
-- MyKeybind:SetVisible(true)
-- MyKeybind:Destroy()

-- Single-Selection Dropdown
local SingleDropdown = RightBox:AddDropdown({
    Text = "Select Mode",
    Index = "ModeDropdown",
    Values = {"Legit", "Rage", "Semi-Rage", "Visuals Only"}, -- Supports strings and Instances (uses .Name)
    Default = "Legit",
    MultiSelection = false,
    CanDeselect = true,
    Callback = function(Value)
        print("Selected mode:", Value)
    end
})
-- SingleDropdown:SetText("New Dropdown Title")
-- SingleDropdown:SetValue("Rage")
-- SingleDropdown:ReplaceValues({"Option 1", "Option 2"})
-- print(SingleDropdown:GetActiveValues())
-- SingleDropdown:SetDisabled(false)
-- SingleDropdown:SetVisible(true)
-- SingleDropdown:Destroy()

-- Multi-Selection Dropdown
local MultiDropdown = RightBox:AddDropdown({
    Text = "Target Parts",
    Index = "TargetPartsDropdown",
    Values = {"Head", "Torso", "Left Arm", "Right Arm", "Legs"},
    Default = {"Head", "Torso"},
    MultiSelection = true,
    CanDeselect = false, -- Prevents deselecting the last remaining item
    Callback = function(SelectedTable)
        print("Active targets:", table.concat(SelectedTable, ", "))
    end
})
-- MultiDropdown:SetValue({"Head", "Legs"})

-- 8. Visibility Control & Unload Example (Visuals Tab)
local ControlBox = VisualsTab:AddContentBox("Dynamic Controls", "Left", "lucide-wrench")
local SecretLabel = ControlBox:AddLabel("Secret Feature Unlocked!")
SecretLabel:SetVisible(false)

ControlBox:AddToggle({
    Text = "Show Secret Label",
    Default = false,
    Callback = function(State)
        SecretLabel:SetVisible(State)
    end
})

ControlBox:AddButton({
    Text = "Unload Library",
    Callback = function()
        Library:Unload() -- Destroys GUI, blur effect, and disconnects all events
    end
})

-- 9. Save Manager Setup (Settings Tab)
SetupSaveManager({
    Tab = SettingsTab,
    Name = "Config Manager",
    MainFolderName = "MyScriptConfigs",
    Autoload = true,
    -- Optional filtering:
    -- FilterIndexMode = "Exclude", -- "Exclude" or "Selected"
    -- FilterIndex = {"ToggleUIKeybind"}
})
