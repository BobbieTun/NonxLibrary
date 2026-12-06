<div align="center">

# NonxLibrary — Roblox Luau UI Suite

**Two complete, 100% procedural, zero-dependency Roblox Luau UI libraries**  
Built for smooth animations, live theme customization, and effortless setup.

![Language](https://img.shields.io/badge/Language-Luau-blue?style=for-the-badge)
![Dependencies](https://img.shields.io/badge/External%20Assets-Zero-success?style=for-the-badge)
![Libraries](https://img.shields.io/badge/Libraries-NonxUI%20%7C%20ModernLuaUI-7c6cf5?style=for-the-badge)

[Quick Comparison](#-library-comparison) • [Part 1: NonxUI](#-part-1--nonxui-neo-bento--aurora-glass) • [Part 2: ModernLuaUI](#-part-2--modernluaui-fluent--acrylic-sidebar) • [Components API](#-part-3--shared-component-api) • [Overlays & Configs](#-part-4--overlays-dialogs--config-manager)

</div>

---

## 📊 Library Comparison

Choose the layout that best fits your script. Both libraries share the same component API, built-in **Settings & Custom Theme Studio**, **Players Inspector**, and **JSON Config Manager**.

| Feature | **NonxUI** (`NonxUI.lua`) | **ModernLuaUI** (`UILibrary.lua`) |
| :--- | :--- | :--- |
| **Visual Identity** | Neo-Bento & Aurora Glass | Fluent & Acrylic Glassmorphism |
| **Navigation** | Top Floating Command Bar + Horizontal Pill Tabs | Left Sidebar (`Expanded` or `Compact` icon-only) |
| **Sub-Tabs** | Horizontal Pill Rail below Header | Breadcrumb + Top-Right Dropdown (`Camera v`) |
| **Search** | **Spotlight Command Palette** (`Ctrl + K` / Search button) | Real-time Sidebar Search Bar (`Expanded` mode) |
| **Footer / Status** | Integrated Bottom Status Dock (Avatar, FPS, Ping, Theme) | Sidebar Profile Card (Avatar, DisplayName, `@Username`) |
| **Screen Scaling** | **Auto-Scale to Viewport** + Manual `UI Scale` slider | Manual `UI Scale` slider |
| **Built-in Themes** | `ObsidianAurora`, `CyberMint`, `RoseQuartz`, `MidnightGold`, `ArcticGlass`, `Monochrome` | `FluentDark`, `Evenesce`, `PastOwl`, `Sirius`, `Emerald`, `Monochrome` |
| **Built-in Tabs** | `Players` + `Settings` (auto-pinned to end) | `Players` + `Settings` (auto-pinned to bottom) |

---

## 🧭 Architecture Overview

```mermaid
flowchart LR
    A["loadstring / require"] --> B["Window.new(options)"]
    B --> C["User Tabs (CreateTab)"]
    B --> D["Built-in Players Tab"]
    B --> E["Built-in Settings Tab"]
    C --> F["SubTabs (Optional)"]
    F --> G["Dual-Column Bento Sections"]
    C --> G
    E --> H["Custom Theme Studio + Transparency"]
    E --> I["JSON Config Manager + AutoLoad"]
```

---

## 🌌 Part 1 — NonxUI (Neo-Bento & Aurora Glass)

> [!TIP]
> **Best for:** Modern, distinct scripts that want a top-bar navigation, `Ctrl+K` Spotlight Command Palette, bottom status dock, and automatic screen scaling.

### 1.1 Installation & Quick Start

<details open>
<summary><strong>Load from GitHub (Client Executor)</strong></summary>

```lua
local LibraryURL = "https://raw.githubusercontent.com/BobbieTun/NonxLibrary/refs/heads/main/NonxUI"

local ok, NonxUI = pcall(function()
	return loadstring(game:HttpGet(LibraryURL))()
end)

if not ok or type(NonxUI) ~= "table" then
	warn("NonxUI | Failed to load:", NonxUI)
	return
end

local Window = NonxUI.new({
	Title = "NonxUI",
	Subtitle = "Aurora Glass",
	Folder = "NonxUI_Configs",
	Theme = "ObsidianAurora",
	Acrylic = true,
	AutoScale = true,
	ToggleKey = Enum.KeyCode.RightShift,
	CommandKey = Enum.KeyCode.K,
})

local MainTab = Window:CreateTab("General")
local Left = MainTab:CreateSection("Controls", "Left", true)
local Right = MainTab:CreateSection("Tuning", "Right", true)

Left:AddToggle({ Name = "Enable Feature", Default = true, Callback = print })
Right:AddSlider({ Name = "Field of View", Min = 45, Max = 120, Default = 70, Suffix = "°" })
```

</details>

<details>
<summary><strong>Load in Roblox Studio (ModuleScript)</strong></summary>

```lua
-- Place NonxUI.lua inside a ModuleScript named "NonxUI"
local NonxUI = require(script.Parent.NonxUI)

local Window = NonxUI.new({
	Title = "MyGame",
	Subtitle = "Studio Build",
	Theme = "ArcticGlass",
})
```

</details>

### 1.2 `NonxUI.new(options)` Reference

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `Title` | `string` | `"NonxUI"` | Brand title shown in header & notifications |
| `Subtitle` | `string` | `"Aurora Glass"` | Subtitle under the brand title |
| `Folder` | `string` | `"NonxUI"` | Folder name used to save JSON configs |
| `Theme` | `string \| table` | `"ObsidianAurora"` | Preset name or custom color table |
| `Acrylic` | `boolean` | `true` | Enables translucent glass surfaces |
| `Blur` | `boolean` | `false` | Blurs the 3D world while menu is open |
| `AutoScale` | `boolean` | `true` | Automatically scales UI to fit smaller screens |
| `Scale` | `number` | `1` | Base UI scale multiplier (`0.65` – `1.4`) |
| `ToggleKey` | `Enum.KeyCode` | `RightShift` | Key to show/hide the window |
| `CommandKey` | `Enum.KeyCode` | `K` | `Ctrl + Key` shortcut for Command Palette |
| `Watermark` | `boolean` | `true` | Show floating FPS/Ping/Time pill |
| `KeybindList` | `boolean` | `true` | Show floating active keybinds panel |
| `BuiltInPlayers` | `boolean` | `true` | Include built-in `Players` tab |
| `BuiltInSettings` | `boolean` | `true` | Include built-in `Settings` tab |

---

## 🪟 Part 2 — ModernLuaUI (Fluent & Acrylic Sidebar)

> [!TIP]
> **Best for:** Classic left-sidebar layouts with `Expanded` (real-time sidebar search) or `Compact` (icon-only) modes.

### 2.1 Installation & Quick Start

<details open>
<summary><strong>Load from GitHub (Client Executor)</strong></summary>

```lua
local LibraryURL = "https://raw.githubusercontent.com/BobbieTun/NonxLibrary/refs/heads/main/UILibrary_v0_1.lua"

local ok, ModernUI = pcall(function()
	return loadstring(game:HttpGet(LibraryURL))()
end)

if not ok or type(ModernUI) ~= "table" then
	warn("ModernLuaUI | Failed to load:", ModernUI)
	return
end

local Window = ModernUI.new({
	Title = "NonxLibrary",
	Subtitle = "Fluent & Acrylic Edition",
	Folder = "NonxLibrary",
	SidebarStyle = "Expanded", -- "Expanded" | "Compact"
	Theme = "FluentDark",
	Acrylic = true,
	ToggleKey = Enum.KeyCode.RightShift,
})

local MainTab = Window:CreateTab("General", "GN")
local Sec = MainTab:CreateSection("Controls", "Left", true)
Sec:AddToggle({ Name = "Enable Feature", Default = true, Callback = print })
```

</details>

<details>
<summary><strong>Load in Roblox Studio (ModuleScript)</strong></summary>

```lua
local ModernUI = require(script.Parent.UILibrary)

local Window = ModernUI.new({
	Title = "Evenesce",
	SidebarStyle = "Expanded",
	Theme = "Evenesce",
})
```

</details>

### 2.2 Extra `ModernLuaUI.new(options)` Options

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `SidebarStyle` | `string` | `"Expanded"` | `"Expanded"` (search + labels) or `"Compact"` (icon-only) |
| `Theme` | `string \| table` | `"FluentDark"` | `FluentDark`, `Evenesce`, `PastOwl`, `Sirius`, `Emerald`, `Monochrome` |

---

## 🧩 Part 3 — Shared Component API

Both **NonxUI** and **ModernLuaUI** share the exact same component methods.

### 3.1 Tabs, Sub-Tabs & Sections

```lua
-- Direct Tab -> Sections
local Tab = Window:CreateTab("Visuals", "VS")
local Left = Tab:CreateSection("World", "Left", true)   -- collapsible = true
local Right = Tab:CreateSection("Camera", "Right", true)

-- Tab -> Sub-Tabs -> Sections
local General = Window:CreateTab("General", "GN")
local CamSub = General:CreateSubTab("Camera")
local CamMain = CamSub:CreateSection("Main", "Left", true)
```

---

### 3.2 Interactive Controls

<details open>
<summary><strong>Toggle (Switch / Checkbox + Gear Popover + Inline Keybind)</strong></summary>

```lua
local myToggle = Left:AddToggle({
	Name = "Custom FOV",
	Description = "Override default camera field of view",
	Tooltip = "Click to toggle",
	Flag = "CustomFOV",
	Style = "Switch", -- "Switch" | "Checkbox"
	Default = true,
	Callback = function(state)
		print("Toggle:", state)
	end,
})

-- Optional Gear Settings Popover (*)
myToggle:AddGear(function(gear)
	gear:AddToggle({ Name = "Smooth Transition", Flag = "SmoothFOV", Default = true })
	gear:AddSlider({ Name = "Speed", Flag = "FOVSpeed", Min = 0.1, Max = 2, Increment = 0.1, Default = 0.5, Suffix = "s" })
end)

-- Optional Inline Keybind (syncs with Keybind List)
myToggle:AddKeybind({
	Default = Enum.KeyCode.Q,
	Mode = "Toggle", -- "Toggle" | "Hold"
})
```

</details>

<details>
<summary><strong>Slider & RangeSlider (Single & Dual-Handle)</strong></summary>

```lua
Left:AddSlider({
	Name = "Sensitivity",
	Flag = "Sensitivity",
	Min = 0.1,
	Max = 5.0,
	Increment = 0.05,
	Default = 1.0,
	Suffix = "x",
	Tooltip = "Click the number on the right to type an exact value",
	Callback = function(val) end,
})

Right:AddRangeSlider({
	Name = "Distance Range",
	Flag = "DistRange",
	Min = 50,
	Max = 1000,
	Increment = 10,
	Default = { 100, 500 },
	Suffix = "m",
	Callback = function(low, high) end,
})
```

</details>

<details>
<summary><strong>Dropdown (Single, Multi-Select & Searchable) & Segmented</strong></summary>

```lua
local drop = Left:AddDropdown({
	Name = "Camera Mode",
	Flag = "CameraMode",
	Searchable = true,
	Multi = false,
	Options = { "Classic", "Orbital", "Follow", "Fixed" },
	Default = "Classic",
	Callback = function(selected) end,
})
-- drop:Refresh({ "NewOption1", "NewOption2" })

Left:AddSegmented({
	Name = "Quality Profile",
	Flag = "QualityProfile",
	Options = { "Low", "Medium", "High" },
	Default = "High",
	Callback = function(selected) end,
})
```

</details>

<details>
<summary><strong>ColorPicker, Keybind, Input & Button</strong></summary>

```lua
Left:AddColorPicker({
	Name = "Highlight Color",
	Flag = "HighlightColor",
	Default = Color3.fromRGB(99, 102, 241),
	Alpha = 1,
	Callback = function(color, alpha) end,
})

Right:AddKeybind({
	Name = "Quick Action",
	Flag = "QuickKey",
	Default = Enum.KeyCode.E,
	Mode = "Toggle", -- Right-click bind button to cycle Toggle / Hold / Always
	Callback = function(active) end,
})

Right:AddInput({
	Name = "Player Filter",
	Flag = "PlayerFilter",
	Placeholder = "username",
	Numeric = false,
	Callback = function(text, enterPressed) end,
})

Right:AddButton({
	Name = "Reset Settings",
	Style = "Danger", -- "Default" | "Primary" | "Danger"
	Confirm = true,   -- Requires 2 clicks to confirm
	Tooltip = "Double click to confirm",
	Callback = function() end,
})
```

</details>

<details>
<summary><strong>Display Elements (ProgressBar, Banner, Paragraph, Label, Divider) & Control States</strong></summary>

```lua
local prog = Right:AddProgressBar({ Name = "Sync Progress", Default = 65 })
prog:Set(100, "100% Done")

Right:AddBanner({
	Title = game.Players.LocalPlayer.DisplayName,
	Subtitle = "Active Session",
})

Right:AddParagraph({ Title = "Notice", Content = "Supports automatic text wrapping." })
local lbl = Right:AddLabel("Status: Idle")
lbl:Set("Status: Ready")
Right:AddDivider()

-- Available on all interactive controls:
-- control:Set(value)
-- control:Get()
-- control:SetVisible(false)
-- control:SetDisabled(true) -- Displays LOCKED overlay
```

</details>

---

## ✨ Part 4 — Overlays, Dialogs & Config Manager

### 4.1 Notifications & Dialogs

```lua
-- Toast Notification (Full or Compact)
Window:Notify({
	Title = "Saved",
	Content = "Configuration saved successfully!",
	Duration = 3.5,
	Compact = false, -- true for slim single-line toast
})

-- In-Window Glass Dialog
Window:Dialog({
	Title = "Confirm Action",
	Content = "Are you sure you want to proceed?",
	Buttons = {
		{ Text = "Cancel", Style = "Default" },
		{ Text = "Confirm", Style = "Primary", Callback = function() print("Confirmed") end },
	},
})
```

### 4.2 Programmatic Theme, Transparency & Config API

```lua
-- Live Theme & Transparency Control
Window:SetTheme("CyberMint")
Window:SetThemeColor("Accent", Color3.fromRGB(0, 200, 255))
Window:SetTransparency("Window", 0.15)
Window:SetAcrylic(true)
Window:SetBlur(false)
Window:SetScale(1.0)

-- Config Management (saves all Flags + Custom Theme Colors + Transparencies)
Window:SaveConfig("legit")
Window:LoadConfig("legit")
Window:SetAutoLoadConfig("legit")
Window:LoadAutoLoadConfig()
local json = Window:ExportConfig()
Window:ImportConfig(json)
```

---

## 🛠️ Part 5 — Troubleshooting

> [!IMPORTANT]
> **Running in Roblox Studio?**  
> Roblox Studio blocks `loadstring` and `game:HttpGet` on client `LocalScript`s (which causes `attempt to call a nil value`). Put `NonxUI.lua` or `UILibrary.lua` into a `ModuleScript` and load it with `require(...)`.

> [!NOTE]
> **GitHub Raw Cache Delay**  
> After pushing an update to GitHub, `raw.githubusercontent.com` may cache the old file for ~1–3 minutes. Wait briefly or append `?t=` + `os.time()` during testing.
