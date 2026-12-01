# ModernLuaUI v2.0

A complete, self-contained Roblox Luau UI library inspired by **Sirius**, **Past Owl**, and **Evenesce**.

## Files
- `UILibrary.lua` — Complete procedural UI library (no external `rbxassetid` dependencies).
- `example.lua` — Full showcase covering every component, sub-tab, gear popover, modal, and config manager.

## Quick Start
```lua
local ModernUI = require(script.Parent.UILibrary)

local Window = ModernUI.new({
    Title = "Evenesce",
    Subtitle = "Customize your experience",
    SidebarStyle = "Expanded", -- "Expanded" | "Compact"
    Theme = "Evenesce",        -- "Evenesce" | "PastOwl" | "Sirius" | "Emerald" | "Monochrome"
    ToggleKey = Enum.KeyCode.RightShift,
    Blur = false,
})

Window:CreateWatermark({ Text = "Evenesce | v2.0" })
Window:CreateKeybindList("Keybind list")

local Tab = Window:CreateTab("Main", "MN")
local Section = Tab:CreateSection("Controls", "Left", true)

Section:AddToggle({ Name = "Enable", Default = true, Callback = print })
Section:AddSlider({ Name = "FOV", Min = 45, Max = 120, Default = 70, Suffix = "°", Callback = print })
Section:AddRangeSlider({ Name = "Range", Min = 0, Max = 500, Default = { 50, 300 }, Suffix = "m", Callback = print })

Window:BuildSettingsTab("Settings")
```

## Full API Reference
- **Window**:
  - `ModernUI.new(options)`
  - `Window:CreateTab(name, iconText)`
  - `Window:BuildSettingsTab(name)` — Auto-creates Theme, Accent ColorPicker, HUD toggles, Config Save/Load/Delete/Export, and Unload button.
  - `Window:CreateWatermark(options)`
  - `Window:CreateKeybindList(title)`
  - `Window:CreateMobileToggle(text)`
  - `Window:Notify({ Title, Content, Duration, Color, Compact, Icon })`
  - `Window:Prompt({ Title, Content, Buttons })`
  - `Window:SetTheme(nameOrTable)` / `Window:SetAccent(color3)`
  - `Window:SaveConfig(name)` / `LoadConfig(name)` / `DeleteConfig(name)` / `ListConfigs()` / `ExportConfig()` / `ImportConfig(json)`
  - `Window:Toggle(forceBool)` / `Window:Destroy()`
- **Tab & SubTab**:
  - `Tab:CreateSubTab(name)` (optional; adds breadcrumb & header dropdown)
  - `Tab:CreateSection(name, "Left" | "Right", collapsible)`
- **Section Components**:
  - `AddToggle({ Name, Flag, Style = "Switch" | "Checkbox", Default, Callback })` -> supports `:AddGear(fn)` and `:AddKeybind(opts)`
  - `AddSlider({ Name, Flag, Min, Max, Increment, Default, Suffix, Callback })`
  - `AddRangeSlider({ Name, Flag, Min, Max, Increment, Default = {min, max}, Suffix, Callback })`
  - `AddDropdown({ Name, Flag, Options, Multi, Default, Callback })` -> supports `:Refresh(newOptions)`
  - `AddColorPicker({ Name, Flag, Default, Callback })`
  - `AddKeybind({ Name, Flag, Default, Mode = "Toggle" | "Hold" | "Always", Callback })`
  - `AddInput({ Name, Flag, Placeholder, Default, Numeric, ClearOnFocus, Callback })`
  - `AddButton({ Name, Style = "Default" | "Primary" | "Danger", Confirm, Callback })`
  - `AddLabel(text)`, `AddParagraph({ Title, Content })`, `AddDivider()`
