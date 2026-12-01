--[[
	============================================================================
	ModernLuaUI v3.0 (Fluent & Acrylic Edition)
	============================================================================
	A complete, self-contained, Fluent-inspired Roblox Luau UI Library.
	Combines Fluent's glassmorphism & tactile micro-animations with Sirius's
	safety architecture and Evenesce / Past Owl's clean dark layout.

	Visuals & Animations:
	- Multi-layer procedural soft Drop Shadows (zero broken asset dependencies)
	- Beveled 45° Gradient UIStrokes & Acrylic surface gradients
	- Smooth UIScale + fade Window open/close animations & Optional Blur
	- Window Chrome buttons (Minimize, Close/Hide)
	- Animated sliding Tab Pill indicator + smooth page slide transitions
	- Material/Fluent Click Ripple & button press bounce
	- Toggle Knob stretch animation + Description sub-labels + Hover Tooltips
	- Smooth animated Dropdown height & rotating chevron

	Features & Components:
	- 6 Built-in Themes (Evenesce, FluentDark, PastOwl, Sirius, Emerald, Monochrome)
	- Live Theme & Accent switching + Acrylic Transparency toggle
	- Sidebar Modes ("Expanded" w/ Live Search, "Compact" icon-only)
	- Tabs & Sub-Tabs (Breadcrumb + Header Dropdown + Sliding Indicator)
	- Dual-Column & Collapsible Sections + Disabled/Lock state on any control
	- Components:
	    * Toggle (Switch / Checkbox) + Description + Gear Popover + Inline Keybind
	    * Slider (Circular glowing knob, float Increment, direct click-to-edit)
	    * RangeSlider (Dual circular handles for Min - Max)
	    * Dropdown (Single & Multi-Select, Searchable list, Refresh)
	    * Segmented Control (Horizontal pill tabs inside sections)
	    * ColorPicker (HSV SV-Square, Hue Bar, Alpha/Transparency Bar, Presets, Hex)
	    * Keybind (Keyboard & Mouse, Toggle / Hold / Always modes)
	    * Input / TextBox (Numeric mode, Placeholder, Description)
	    * Button (Default / Primary / Danger, Ripple, Double-click Confirm)
	    * ProgressBar (Animated fill + percentage/status text)
	    * Banner / Image Card, Label, Paragraph, Divider
	- Built-in Helpers & Overlays:
	    * Watermark HUD (FPS, Ping, Players, Time, Accent glow bar, Draggable)
	    * Keybind List (Pin toggle, Active highlight, Mode badge, Draggable)
	    * Toast Notifications (Slide-in, Progress bar, Close button, Sound, Compact)
	    * In-Window Dimmed Dialog (`Window:Dialog`) & Floating Modal (`Window:Prompt`)
	    * Live Playerlist Inspector Tab (`Window:BuildPlayerListTab`)
	    * Complete Settings & Config Manager (`Window:BuildSettingsTab` + AutoLoad)
	============================================================================
]]

local ModernUI = {}
ModernUI.__index = ModernUI

-- Services
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer

-- Built-in Theme Presets
ModernUI.Themes = {
	FluentDark = {
		Background = Color3.fromRGB(20, 21, 27),
		Sidebar = Color3.fromRGB(16, 17, 22),
		Header = Color3.fromRGB(20, 21, 27),
		Section = Color3.fromRGB(27, 29, 37),
		Element = Color3.fromRGB(36, 38, 49),
		ElementHover = Color3.fromRGB(46, 49, 63),
		Stroke = Color3.fromRGB(58, 62, 78),
		StrokeHighlight = Color3.fromRGB(105, 112, 140),
		Text = Color3.fromRGB(244, 245, 250),
		SubText = Color3.fromRGB(154, 158, 178),
		Accent = Color3.fromRGB(96, 165, 250),
		Success = Color3.fromRGB(52, 211, 153),
		Warning = Color3.fromRGB(251, 191, 36),
		Danger = Color3.fromRGB(248, 113, 113),
	},
	Evenesce = {
		Background = Color3.fromRGB(16, 17, 23),
		Sidebar = Color3.fromRGB(12, 13, 18),
		Header = Color3.fromRGB(16, 17, 23),
		Section = Color3.fromRGB(23, 24, 33),
		Element = Color3.fromRGB(32, 34, 46),
		ElementHover = Color3.fromRGB(42, 44, 60),
		Stroke = Color3.fromRGB(50, 53, 70),
		StrokeHighlight = Color3.fromRGB(95, 90, 155),
		Text = Color3.fromRGB(242, 243, 248),
		SubText = Color3.fromRGB(145, 148, 170),
		Accent = Color3.fromRGB(124, 108, 245),
		Success = Color3.fromRGB(61, 189, 108),
		Warning = Color3.fromRGB(240, 175, 55),
		Danger = Color3.fromRGB(228, 72, 84),
	},
	PastOwl = {
		Background = Color3.fromRGB(15, 15, 19),
		Sidebar = Color3.fromRGB(11, 11, 15),
		Header = Color3.fromRGB(15, 15, 19),
		Section = Color3.fromRGB(22, 22, 28),
		Element = Color3.fromRGB(32, 32, 40),
		ElementHover = Color3.fromRGB(43, 43, 54),
		Stroke = Color3.fromRGB(48, 48, 58),
		StrokeHighlight = Color3.fromRGB(120, 60, 68),
		Text = Color3.fromRGB(244, 244, 247),
		SubText = Color3.fromRGB(148, 148, 160),
		Accent = Color3.fromRGB(232, 74, 88),
		Success = Color3.fromRGB(61, 189, 108),
		Warning = Color3.fromRGB(240, 175, 55),
		Danger = Color3.fromRGB(232, 74, 88),
	},
	Sirius = {
		Background = Color3.fromRGB(14, 17, 22),
		Sidebar = Color3.fromRGB(10, 12, 17),
		Header = Color3.fromRGB(14, 17, 22),
		Section = Color3.fromRGB(21, 25, 33),
		Element = Color3.fromRGB(30, 35, 46),
		ElementHover = Color3.fromRGB(39, 46, 60),
		Stroke = Color3.fromRGB(46, 54, 70),
		StrokeHighlight = Color3.fromRGB(70, 125, 190),
		Text = Color3.fromRGB(240, 246, 252),
		SubText = Color3.fromRGB(142, 156, 176),
		Accent = Color3.fromRGB(45, 155, 255),
		Success = Color3.fromRGB(61, 189, 108),
		Warning = Color3.fromRGB(240, 175, 55),
		Danger = Color3.fromRGB(228, 72, 84),
	},
	Emerald = {
		Background = Color3.fromRGB(14, 19, 17),
		Sidebar = Color3.fromRGB(10, 14, 13),
		Header = Color3.fromRGB(14, 19, 17),
		Section = Color3.fromRGB(20, 28, 25),
		Element = Color3.fromRGB(28, 38, 34),
		ElementHover = Color3.fromRGB(37, 50, 45),
		Stroke = Color3.fromRGB(45, 62, 55),
		StrokeHighlight = Color3.fromRGB(70, 145, 110),
		Text = Color3.fromRGB(238, 248, 244),
		SubText = Color3.fromRGB(142, 166, 156),
		Accent = Color3.fromRGB(48, 198, 128),
		Success = Color3.fromRGB(48, 198, 128),
		Warning = Color3.fromRGB(240, 175, 55),
		Danger = Color3.fromRGB(228, 72, 84),
	},
	Monochrome = {
		Background = Color3.fromRGB(16, 16, 16),
		Sidebar = Color3.fromRGB(11, 11, 11),
		Header = Color3.fromRGB(16, 16, 16),
		Section = Color3.fromRGB(24, 24, 24),
		Element = Color3.fromRGB(34, 34, 34),
		ElementHover = Color3.fromRGB(46, 46, 46),
		Stroke = Color3.fromRGB(54, 54, 54),
		StrokeHighlight = Color3.fromRGB(120, 120, 120),
		Text = Color3.fromRGB(245, 245, 245),
		SubText = Color3.fromRGB(152, 152, 152),
		Accent = Color3.fromRGB(235, 235, 235),
		Success = Color3.fromRGB(95, 200, 125),
		Warning = Color3.fromRGB(240, 175, 55),
		Danger = Color3.fromRGB(225, 80, 80),
	},
}

-- Safe Optional Globals
local function optionalFn(val)
	return typeof(val) == "function" and val or nil
end

local fs = {
	isfolder = optionalFn(isfolder),
	makefolder = optionalFn(makefolder),
	isfile = optionalFn(isfile),
	readfile = optionalFn(readfile),
	writefile = optionalFn(writefile),
	delfile = optionalFn(delfile),
	listfiles = optionalFn(listfiles),
	gethui = optionalFn(gethui),
	setclipboard = optionalFn(setclipboard),
}

local function getGuiParent()
	if fs.gethui then
		local ok, hui = pcall(fs.gethui)
		if ok and hui then
			return hui
		end
	end
	if RunService:IsStudio() then
		return LocalPlayer:WaitForChild("PlayerGui")
	end
	local ok, core = pcall(function()
		return CoreGui:FindFirstChild("RobloxGui") and CoreGui or nil
	end)
	return (ok and core) or LocalPlayer:WaitForChild("PlayerGui")
end

-- Instance Helpers
local function create(className, props, children)
	local inst = Instance.new(className)
	for k, v in pairs(props or {}) do
		if k ~= "Parent" then
			inst[k] = v
		end
	end
	for _, child in ipairs(children or {}) do
		child.Parent = inst
	end
	if props and props.Parent then
		inst.Parent = props.Parent
	end
	return inst
end

local function tween(obj, duration, props, style, direction)
	local info = TweenInfo.new(
		duration or 0.22,
		style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out
	)
	local t = TweenService:Create(obj, info, props)
	t:Play()
	return t
end

local function addCorner(parent, radius)
	return create("UICorner", {
		CornerRadius = UDim.new(0, radius or 8),
		Parent = parent,
	})
end

local function addStroke(parent, color, thickness, transparency)
	return create("UIStroke", {
		Color = color or Color3.fromRGB(58, 62, 78),
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = parent,
	})
end

-- Fluent-style 45° glass beveled border gradient
local function addGlassStroke(parent, strokeColor, highlightColor, thickness)
	local stroke = addStroke(parent, Color3.new(1, 1, 1), thickness or 1, 0.15)
	local grad = create("UIGradient", {
		Rotation = 45,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, highlightColor or Color3.fromRGB(105, 112, 140)),
			ColorSequenceKeypoint.new(0.5, strokeColor or Color3.fromRGB(58, 62, 78)),
			ColorSequenceKeypoint.new(1, strokeColor or Color3.fromRGB(40, 42, 54)),
		}),
		Parent = stroke,
	})
	return stroke, grad
end

-- Procedural multi-layer soft drop shadow (works everywhere without asset IDs)
local function addSoftShadow(parent, cornerRadius, registry)
	local holder = create("Frame", {
		Name = "DropShadow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 4),
		Size = UDim2.new(1, 14, 1, 14),
		BackgroundTransparency = 1,
		ZIndex = math.max((parent.ZIndex or 1) - 1, 0),
		Parent = parent,
	})
	local layers = {
		{ pad = 4, alpha = 0.72, r = (cornerRadius or 10) + 2 },
		{ pad = 10, alpha = 0.84, r = (cornerRadius or 10) + 5 },
		{ pad = 18, alpha = 0.92, r = (cornerRadius or 10) + 9 },
	}
	for _, l in ipairs(layers) do
		local sh = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(1, l.pad, 1, l.pad),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = l.alpha,
			BorderSizePixel = 0,
			ZIndex = holder.ZIndex,
			Parent = holder,
		})
		addCorner(sh, l.r)
		if registry then
			table.insert(registry, { obj = sh, baseAlpha = l.alpha })
		end
	end
	return holder
end

-- Material / Fluent Click Ripple effect inside any ClipsDescendants button
local function spawnRipple(button, color)
	button.ClipsDescendants = true
	local mousePos = UserInputService:GetMouseLocation()
	local relX = mousePos.X - button.AbsolutePosition.X
	local relY = mousePos.Y - button.AbsolutePosition.Y
	local maxDim = math.max(button.AbsoluteSize.X, button.AbsoluteSize.Y) * 2.2

	local circle = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(relX, relY),
		Size = UDim2.fromOffset(0, 0),
		BackgroundColor3 = color or Color3.new(1, 1, 1),
		BackgroundTransparency = 0.78,
		ZIndex = (button.ZIndex or 1) + 2,
		Parent = button,
	})
	addCorner(circle, 999)

	tween(circle, 0.45, {
		Size = UDim2.fromOffset(maxDim, maxDim),
		BackgroundTransparency = 1,
	}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	task.delay(0.48, function()
		if circle.Parent then
			circle:Destroy()
		end
	end)
end

local function roundToStep(value, step)
	step = step or 1
	local inv = 1 / step
	local rounded = math.floor(value * inv + 0.5) / inv
	local decimals = 0
	local s = tostring(step)
	local dot = string.find(s, ".", 1, true)
	if dot then
		decimals = #s - dot
	end
	return tonumber(string.format("%." .. decimals .. "f", rounded)) or rounded
end

local function formatNumber(value, step)
	local s = tostring(step or 1)
	local dot = string.find(s, ".", 1, true)
	if dot then
		local decimals = #s - dot
		return string.format("%." .. decimals .. "f", value)
	end
	return tostring(math.floor(value + 0.5))
end

local function colorToHex(color)
	local r = math.clamp(math.floor(color.R * 255 + 0.5), 0, 255)
	local g = math.clamp(math.floor(color.G * 255 + 0.5), 0, 255)
	local b = math.clamp(math.floor(color.B * 255 + 0.5), 0, 255)
	return string.format("#%02X%02X%02X", r, g, b)
end

local function hexToColor(hex)
	if type(hex) ~= "string" then
		return nil
	end
	hex = hex:gsub("#", ""):gsub("%s+", "")
	if #hex ~= 6 then
		return nil
	end
	local r = tonumber(hex:sub(1, 2), 16)
	local g = tonumber(hex:sub(3, 4), 16)
	local b = tonumber(hex:sub(5, 6), 16)
	if r and g and b then
		return Color3.fromRGB(r, g, b)
	end
	return nil
end

local function makeDraggable(handle, target, trackFn, canDragFn)
	target = target or handle
	local dragging = false
	local dragStart = Vector2.zero
	local startPos = UDim2.new()

	trackFn(handle.InputBegan:Connect(function(input)
		if canDragFn and not canDragFn() then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = UserInputService:GetMouseLocation()
			startPos = target.Position
		end
	end))

	trackFn(UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))

	trackFn(UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = UserInputService:GetMouseLocation() - dragStart
			target.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end))
end

local function inputName(input)
	if input.UserInputType == Enum.UserInputType.Keyboard then
		return input.KeyCode.Name
	elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
		return "MB1"
	elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
		return "MB2"
	elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
		return "MB3"
	end
	return nil
end

local function matchesInput(input, bound)
	if not bound then
		return false
	end
	if typeof(bound) == "EnumItem" then
		if bound.EnumType == Enum.KeyCode then
			return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == bound
		elseif bound.EnumType == Enum.UserInputType then
			return input.UserInputType == bound
		end
	elseif type(bound) == "string" then
		return inputName(input) == bound
	end
	return false
end

local function bindLabel(bound)
	if not bound then
		return "None"
	end
	if typeof(bound) == "EnumItem" then
		if bound == Enum.UserInputType.MouseButton1 then return "MB1" end
		if bound == Enum.UserInputType.MouseButton2 then return "MB2" end
		if bound == Enum.UserInputType.MouseButton3 then return "MB3" end
		return bound.Name
	end
	return tostring(bound)
end

--==============================================================================
-- Constructor & Core Window
--==============================================================================

function ModernUI.new(options)
	options = options or {}
	local self = setmetatable({}, ModernUI)

	self.Title = options.Title or "ModernUI"
	self.Subtitle = options.Subtitle or "Customize your experience"
	self.FolderName = options.Folder or "ModernLuaUI"
	self.SidebarStyle = options.SidebarStyle or "Expanded" -- "Expanded" | "Compact"
	self.ToggleKey = options.ToggleKey or Enum.KeyCode.RightShift
	self.UseBlur = options.Blur == true
	self.Acrylic = options.Acrylic ~= false
	self.NotificationSound = options.NotificationSound
	self.NotificationSide = options.NotificationSide or "TopRight"

	-- Theme initialization
	local preset = (type(options.Theme) == "string" and ModernUI.Themes[options.Theme]) or ModernUI.Themes.FluentDark
	self.ThemeName = (type(options.Theme) == "string" and ModernUI.Themes[options.Theme]) and options.Theme or "FluentDark"
	self.Theme = {}
	for k, v in pairs(preset) do
		self.Theme[k] = v
	end
	if type(options.Theme) == "table" then
		for k, v in pairs(options.Theme) do
			self.Theme[k] = v
		end
	end

	self.Connections = {}
	self._themeBindings = {}
	self._glassStrokes = {}
	self._transparencyBindings = {}
	self._shadowLayers = {}
	self.Transparency = {
		Window = self.Acrylic and 0.06 or 0,
		Sidebar = self.Acrylic and 0.08 or 0,
		Section = self.Acrylic and 0.06 or 0,
		Stroke = 0.15,
		Shadow = 1, -- 1 = full shadow, 0 = no shadow
	}
	self.UIScale = options.Scale or 1
	self.Tabs = {}
	self.ActiveTab = nil
	self.Options = {}
	self.Flags = {}
	self.Keybinds = {}
	self._memoryConfigs = {}
	self._memoryAutoLoad = nil
	self.Visible = not (options.LoadHidden == true)
	self.Minimized = false
	self._activePopup = nil
	self._builtInSettingsTab = nil
	self._builtInPlayersTab = nil

	local function track(conn)
		table.insert(self.Connections, conn)
		return conn
	end
	self._track = track

	-- Root ScreenGui
	local guiParent = getGuiParent()
	local guiName = "ModernLuaUI_" .. self.Title
	local old = guiParent:FindFirstChild(guiName)
	if old then
		old:Destroy()
	end

	self.ScreenGui = create("ScreenGui", {
		Name = guiName,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		Parent = guiParent,
	})

	-- Optional BlurEffect
	if self.UseBlur then
		local existingBlur = Lighting:FindFirstChild("ModernLuaUI_Blur")
		if existingBlur then
			existingBlur:Destroy()
		end
		self._blur = create("BlurEffect", {
			Name = "ModernLuaUI_Blur",
			Size = self.Visible and 14 or 0,
			Parent = Lighting,
		})
	end

	-- Overlay Layer (Popups, Tooltips, Modals)
	self.OverlayLayer = create("Frame", {
		Name = "OverlayLayer",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		ZIndex = 50,
		Parent = self.ScreenGui,
	})

	-- Floating Tooltip Pill
	self._tooltipFrame = create("Frame", {
		Name = "Tooltip",
		Size = UDim2.fromOffset(100, 26),
		BackgroundColor3 = self.Theme.Element,
		Visible = false,
		ZIndex = 90,
		Parent = self.OverlayLayer,
	})
	addCorner(self._tooltipFrame, 6)
	addStroke(self._tooltipFrame, self.Theme.StrokeHighlight, 1)
	self._tooltipLabel = create("TextLabel", {
		Size = UDim2.new(1, -16, 1, 0),
		Position = UDim2.fromOffset(8, 0),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		ZIndex = 91,
		Parent = self._tooltipFrame,
	})

	-- Notification Container
	local isLeft = self.NotificationSide == "TopLeft"
	self.NotificationContainer = create("Frame", {
		Name = "Notifications",
		AnchorPoint = Vector2.new(isLeft and 0 or 1, 0),
		Position = isLeft and UDim2.new(0, 20, 0, 20) or UDim2.new(1, -20, 0, 64),
		Size = UDim2.new(0, 320, 1, -84),
		BackgroundTransparency = 1,
		ZIndex = 40,
		Parent = self.ScreenGui,
	}, {
		create("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
			HorizontalAlignment = isLeft and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Top,
		}),
	})

	-- Main Window Container (holds shadow + clipped acrylic body)
	local sidebarWidth = (self.SidebarStyle == "Compact") and 64 or 196
	local windowSize = options.Size or UDim2.new(0, 780, 0, 515)
	self._windowSize = windowSize

	self.WindowRoot = create("Frame", {
		Name = "WindowRoot",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = windowSize,
		BackgroundTransparency = 1,
		Visible = self.Visible,
		ZIndex = 5,
		Parent = self.ScreenGui,
	})
	self._windowScale = create("UIScale", {
		Scale = self.Visible and self.UIScale or (self.UIScale * 0.94),
		Parent = self.WindowRoot,
	})
	addSoftShadow(self.WindowRoot, 12, self._shadowLayers)

	self.MainFrame = create("Frame", {
		Name = "MainFrame",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = self.Theme.Background,
		BackgroundTransparency = self.Transparency.Window,
		ClipsDescendants = true,
		ZIndex = 6,
		Parent = self.WindowRoot,
	})
	addCorner(self.MainFrame, 12)
	local mainStroke, mainStrokeGrad = addGlassStroke(self.MainFrame, self.Theme.Stroke, self.Theme.StrokeHighlight, 1)
	mainStroke.Transparency = self.Transparency.Stroke
	table.insert(self._glassStrokes, { stroke = mainStroke, grad = mainStrokeGrad })
	self:_bindTheme(self.MainFrame, "BackgroundColor3", "Background")
	self:_bindTransparency(self.MainFrame, "BackgroundTransparency", "Window")
	self:_bindTransparency(mainStroke, "Transparency", "Stroke")

	-- Subtle Acrylic Top Sheen Gradient
	create("Frame", {
		Name = "AcrylicSheen",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.965,
		ZIndex = 6,
		Parent = self.MainFrame,
	}, {
		create("UIGradient", {
			Rotation = 120,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.2),
				NumberSequenceKeypoint.new(0.45, 0.85),
				NumberSequenceKeypoint.new(1, 1),
			}),
		}),
	})

	-- Sidebar
	self.Sidebar = create("Frame", {
		Name = "Sidebar",
		Size = UDim2.new(0, sidebarWidth, 1, 0),
		BackgroundColor3 = self.Theme.Sidebar,
		BackgroundTransparency = self.Transparency.Sidebar,
		ZIndex = 7,
		Parent = self.MainFrame,
	})
	self:_bindTheme(self.Sidebar, "BackgroundColor3", "Sidebar")
	self:_bindTransparency(self.Sidebar, "BackgroundTransparency", "Sidebar")

	local sidebarDiv = create("Frame", {
		Name = "Divider",
		Position = UDim2.new(1, -1, 0, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundColor3 = self.Theme.Stroke,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ZIndex = 8,
		Parent = self.Sidebar,
	})
	self:_bindTheme(sidebarDiv, "BackgroundColor3", "Stroke")

	-- Brand Header in Sidebar
	local brandContainer = create("Frame", {
		Name = "BrandHeader",
		Size = UDim2.new(1, 0, 0, 60),
		BackgroundTransparency = 1,
		ZIndex = 8,
		Parent = self.Sidebar,
	})

	local brandBadge = create("Frame", {
		Position = (self.SidebarStyle == "Compact") and UDim2.new(0.5, -17, 0.5, -17) or UDim2.new(0, 16, 0.5, -15),
		Size = (self.SidebarStyle == "Compact") and UDim2.new(0, 34, 0, 34) or UDim2.new(0, 30, 0, 30),
		BackgroundColor3 = self.Theme.Accent,
		ZIndex = 9,
		Parent = brandContainer,
	}, {
		create("UIGradient", {
			Rotation = 45,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 220)),
			}),
		}),
		create("TextLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = string.sub(self.Title, 1, 1):upper(),
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamBold,
			TextSize = 16,
			ZIndex = 10,
		}),
	})
	addCorner(brandBadge, 9)
	self:_bindTheme(brandBadge, "BackgroundColor3", "Accent")

	if self.SidebarStyle ~= "Compact" then
		local brandLbl = create("TextLabel", {
			Position = UDim2.new(0, 56, 0, 0),
			Size = UDim2.new(1, -66, 1, 0),
			BackgroundTransparency = 1,
			Text = self.Title,
			TextColor3 = self.Theme.Text,
			Font = Enum.Font.GothamBold,
			TextSize = 15,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 9,
			Parent = brandContainer,
		})
		self:_bindTheme(brandLbl, "TextColor3", "Text")

		-- Search Bar
		local searchHolder = create("Frame", {
			Name = "SearchBar",
			Position = UDim2.new(0, 12, 0, 62),
			Size = UDim2.new(1, -24, 0, 32),
			BackgroundColor3 = self.Theme.Element,
			BackgroundTransparency = 0.2,
			ZIndex = 8,
			Parent = self.Sidebar,
		})
		addCorner(searchHolder, 8)
		local searchStroke = addStroke(searchHolder, self.Theme.Stroke, 1, 0.25)
		self:_bindTheme(searchHolder, "BackgroundColor3", "Element")
		self:_bindTheme(searchStroke, "Color", "Stroke")

		create("TextLabel", {
			Position = UDim2.new(0, 10, 0, 0),
			Size = UDim2.new(0, 16, 1, 0),
			BackgroundTransparency = 1,
			Text = "Q",
			TextColor3 = self.Theme.SubText,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			ZIndex = 9,
			Parent = searchHolder,
		})

		self.SearchBox = create("TextBox", {
			Position = UDim2.new(0, 28, 0, 0),
			Size = UDim2.new(1, -34, 1, 0),
			BackgroundTransparency = 1,
			PlaceholderText = "Search...",
			PlaceholderColor3 = self.Theme.SubText,
			Text = "",
			TextColor3 = self.Theme.Text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
			ZIndex = 9,
			Parent = searchHolder,
		})
		self:_bindTheme(self.SearchBox, "TextColor3", "Text")
		self:_bindTheme(self.SearchBox, "PlaceholderColor3", "SubText")

		self.SearchBox.Focused:Connect(function()
			tween(searchStroke, 0.18, { Color = self.Theme.Accent, Transparency = 0 })
		end)
		self.SearchBox.FocusLost:Connect(function()
			tween(searchStroke, 0.18, { Color = self.Theme.Stroke, Transparency = 0.25 })
		end)
		track(self.SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
			self:_applySearchFilter(self.SearchBox.Text)
		end))
	end

	-- Tab Container
	local tabsTop = (self.SidebarStyle == "Compact") and 66 or 106
	self.TabContainer = create("ScrollingFrame", {
		Name = "Tabs",
		Position = UDim2.new(0, 0, 0, tabsTop),
		Size = UDim2.new(1, 0, 1, -(tabsTop + 62)),
		BackgroundTransparency = 1,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 8,
		Parent = self.Sidebar,
	}, {
		create("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 5),
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
		}),
		create("UIPadding", {
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
		}),
	})

	-- Sliding Accent Indicator inside Sidebar (moves smoothly between active tabs!)
	self._slidingIndicator = create("Frame", {
		Name = "SlidingIndicator",
		Position = UDim2.new(0, 10, 0, tabsTop + 7),
		Size = UDim2.new(0, 3, 0, 20),
		BackgroundColor3 = self.Theme.Accent,
		Visible = false,
		ZIndex = 12,
		Parent = self.Sidebar,
	})
	addCorner(self._slidingIndicator, 2)
	self:_bindTheme(self._slidingIndicator, "BackgroundColor3", "Accent")

	-- Bottom User Profile
	local profileBox = create("Frame", {
		Name = "Profile",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 56),
		BackgroundTransparency = 1,
		ZIndex = 8,
		Parent = self.Sidebar,
	})

	local avatarImg = create("ImageLabel", {
		Position = (self.SidebarStyle == "Compact") and UDim2.new(0.5, -17, 0.5, -17) or UDim2.new(0, 14, 0.5, -17),
		Size = UDim2.new(0, 34, 0, 34),
		BackgroundColor3 = self.Theme.Element,
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150",
		ZIndex = 9,
		Parent = profileBox,
	})
	addCorner(avatarImg, 17)
	local avStroke = addStroke(avatarImg, self.Theme.Accent, 1.2, 0.35)
	self:_bindTheme(avStroke, "Color", "Accent")

	if self.SidebarStyle ~= "Compact" then
		local dispLbl = create("TextLabel", {
			Position = UDim2.new(0, 56, 0, 12),
			Size = UDim2.new(1, -64, 0, 16),
			BackgroundTransparency = 1,
			Text = LocalPlayer.DisplayName,
			TextColor3 = self.Theme.Text,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 9,
			Parent = profileBox,
		})
		local userLbl = create("TextLabel", {
			Position = UDim2.new(0, 56, 0, 29),
			Size = UDim2.new(1, -64, 0, 14),
			BackgroundTransparency = 1,
			Text = "@" .. LocalPlayer.Name,
			TextColor3 = self.Theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 9,
			Parent = profileBox,
		})
		self:_bindTheme(dispLbl, "TextColor3", "Text")
		self:_bindTheme(userLbl, "TextColor3", "SubText")
	end

	-- Top Header
	self.Header = create("Frame", {
		Name = "Header",
		Position = UDim2.new(0, sidebarWidth, 0, 0),
		Size = UDim2.new(1, -sidebarWidth, 0, 60),
		BackgroundColor3 = self.Theme.Header,
		BackgroundTransparency = 1,
		ZIndex = 8,
		Parent = self.MainFrame,
	})

	local headerDiv = create("Frame", {
		Position = UDim2.new(0, 0, 1, -1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = self.Theme.Stroke,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ZIndex = 8,
		Parent = self.Header,
	})
	self:_bindTheme(headerDiv, "BackgroundColor3", "Stroke")

	self.HeaderTitle = create("TextLabel", {
		Position = UDim2.new(0, 20, 0, 12),
		Size = UDim2.new(0.55, 0, 0, 20),
		BackgroundTransparency = 1,
		Text = self.Title,
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 9,
		Parent = self.Header,
	})
	self:_bindTheme(self.HeaderTitle, "TextColor3", "Text")

	self.HeaderSubtitle = create("TextLabel", {
		Position = UDim2.new(0, 20, 0, 33),
		Size = UDim2.new(0.55, 0, 0, 16),
		BackgroundTransparency = 1,
		Text = self.Subtitle,
		TextColor3 = self.Theme.SubText,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 9,
		Parent = self.Header,
	})
	self:_bindTheme(self.HeaderSubtitle, "TextColor3", "SubText")

	-- Window Chrome Controls (Minimize & Hide/Close like Fluent)
	local chromeBar = create("Frame", {
		Name = "ChromeControls",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.new(0, 58, 0, 28),
		BackgroundTransparency = 1,
		ZIndex = 9,
		Parent = self.Header,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 6),
		}),
	})

	local function makeChromeBtn(symbol, hoverColor, onClick)
		local b = create("TextButton", {
			Size = UDim2.new(0, 26, 0, 26),
			BackgroundColor3 = self.Theme.Element,
			BackgroundTransparency = 0.45,
			Text = symbol,
			TextColor3 = self.Theme.SubText,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			AutoButtonColor = false,
			ZIndex = 10,
			Parent = chromeBar,
		})
		addCorner(b, 6)
		b.MouseEnter:Connect(function()
			tween(b, 0.15, { BackgroundColor3 = hoverColor or self.Theme.ElementHover, BackgroundTransparency = 0, TextColor3 = Color3.new(1, 1, 1) })
		end)
		b.MouseLeave:Connect(function()
			tween(b, 0.15, { BackgroundColor3 = self.Theme.Element, BackgroundTransparency = 0.45, TextColor3 = self.Theme.SubText })
		end)
		b.MouseButton1Click:Connect(onClick)
		return b
	end

	self._minimizeBtn = makeChromeBtn("-", self.Theme.ElementHover, function()
		self:SetMinimized(not self.Minimized)
	end)
	makeChromeBtn("x", self.Theme.Danger, function()
		self:Toggle(false)
		self:Notify({
			Title = self.Title,
			Content = "Menu hidden. Press " .. bindLabel(self.ToggleKey) .. " to reopen.",
			Duration = 3,
			Compact = true,
		})
	end)

	-- Header SubTab Dropdown
	self.SubTabDropdownBtn = create("TextButton", {
		Name = "SubTabDropdown",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -80, 0.5, 0),
		Size = UDim2.new(0, 150, 0, 30),
		BackgroundColor3 = self.Theme.Element,
		BackgroundTransparency = 0.15,
		Text = "",
		Visible = false,
		AutoButtonColor = false,
		ZIndex = 9,
		Parent = self.Header,
	})
	addCorner(self.SubTabDropdownBtn, 7)
	local subDropStroke = addStroke(self.SubTabDropdownBtn, self.Theme.Stroke, 1, 0.2)
	self:_bindTheme(self.SubTabDropdownBtn, "BackgroundColor3", "Element")
	self:_bindTheme(subDropStroke, "Color", "Stroke")

	self.SubTabDropdownText = create("TextLabel", {
		Position = UDim2.new(0, 12, 0, 0),
		Size = UDim2.new(1, -30, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 10,
		Parent = self.SubTabDropdownBtn,
	})
	self:_bindTheme(self.SubTabDropdownText, "TextColor3", "Text")

	create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.new(0, 14, 0, 14),
		BackgroundTransparency = 1,
		Text = "v",
		TextColor3 = self.Theme.SubText,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		ZIndex = 10,
		Parent = self.SubTabDropdownBtn,
	})

	-- Content Area
	self.ContentArea = create("Frame", {
		Name = "ContentArea",
		Position = UDim2.new(0, sidebarWidth, 0, 60),
		Size = UDim2.new(1, -sidebarWidth, 1, -60),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 7,
		Parent = self.MainFrame,
	})

	-- In-Window Dimmed Backdrop for Fluent Dialogs
	self._dialogBackdrop = create("Frame", {
		Name = "DialogBackdrop",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 30,
		Parent = self.MainFrame,
	})

	makeDraggable(self.Header, self.WindowRoot, track)

	-- Close popups on outside click
	track(UserInputService.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if self._activePopup and self._activePopup.Parent then
				local pos = UserInputService:GetMouseLocation()
				local pPos = self._activePopup.AbsolutePosition
				local pSize = self._activePopup.AbsoluteSize
				if pos.X < pPos.X or pos.X > pPos.X + pSize.X or pos.Y < pPos.Y or pos.Y > pPos.Y + pSize.Y then
					if not self._popupTrigger or not (
						pos.X >= self._popupTrigger.AbsolutePosition.X and pos.X <= self._popupTrigger.AbsolutePosition.X + self._popupTrigger.AbsoluteSize.X and
						pos.Y >= self._popupTrigger.AbsolutePosition.Y and pos.Y <= self._popupTrigger.AbsolutePosition.Y + self._popupTrigger.AbsoluteSize.Y
					) then
						self:_closePopup()
					end
				end
			end
		end
	end))

	-- Global Toggle Keybind
	track(UserInputService.InputBegan:Connect(function(input, processed)
		if processed then
			return
		end
		if matchesInput(input, self.ToggleKey) then
			self:Toggle()
		end
	end))

	-- Auto-initialize integrated HUD overlays (Watermark, KeybindList, MobileToggle)
	self:CreateWatermark({
		Text = options.WatermarkText or self.Title,
		Visible = options.Watermark ~= false,
	})
	self:CreateKeybindList(options.KeybindListTitle or "Keybind list")
	if options.KeybindList == false then
		self.KeybindList:SetVisible(false)
	end
	self:CreateMobileToggle(options.MobileToggleText or self.Title)
	if options.MobileToggle == false or (options.MobileToggle == nil and not UserInputService.TouchEnabled) then
		self.MobileToggle.Visible = false
	end

	-- Auto-integrate Built-in Players & Settings Tabs (pinned to bottom via LayoutOrder)
	if options.BuiltInPlayers ~= false then
		self:BuildPlayerListTab("Players")
	end
	if options.BuiltInSettings ~= false then
		self:BuildSettingsTab("Settings")
	end

	return self
end

--==============================================================================
-- Theme Engine & Tooltips
--==============================================================================

function ModernUI:_bindTheme(obj, prop, key, condFn)
	table.insert(self._themeBindings, {
		obj = obj,
		prop = prop,
		key = key,
		cond = condFn,
	})
end

function ModernUI:_bindTransparency(obj, prop, key)
	table.insert(self._transparencyBindings, {
		obj = obj,
		prop = prop,
		key = key,
	})
end

function ModernUI:SetTheme(themeOrName)
	local target = (type(themeOrName) == "string") and ModernUI.Themes[themeOrName] or themeOrName
	if type(target) ~= "table" then
		return
	end
	if type(themeOrName) == "string" then
		self.ThemeName = themeOrName
	end
	for k, v in pairs(target) do
		self.Theme[k] = v
	end
	self:_applyTheme()
end

function ModernUI:SetThemeColor(key, color)
	if self.Theme[key] ~= nil and typeof(color) == "Color3" then
		self.Theme[key] = color
		self:_applyTheme()
	end
end

function ModernUI:SetAccent(color)
	self:SetThemeColor("Accent", color)
end

function ModernUI:SetTransparency(key, value)
	if self.Transparency[key] ~= nil then
		self.Transparency[key] = math.clamp(tonumber(value) or 0, 0, 1)
		self:_applyTransparency()
	end
end

function ModernUI:SetAcrylic(enabled)
	self.Acrylic = enabled == true
	self.Transparency.Window = self.Acrylic and 0.08 or 0
	self.Transparency.Sidebar = self.Acrylic and 0.10 or 0
	self.Transparency.Section = self.Acrylic and 0.08 or 0
	self:_applyTransparency()
end

function ModernUI:SetBlur(enabled)
	self.UseBlur = enabled == true
	if self.UseBlur then
		if not self._blur or not self._blur.Parent then
			local existingBlur = Lighting:FindFirstChild("ModernLuaUI_Blur")
			if existingBlur then existingBlur:Destroy() end
			self._blur = create("BlurEffect", {
				Name = "ModernLuaUI_Blur",
				Size = self.Visible and 14 or 0,
				Parent = Lighting,
			})
		end
		tween(self._blur, 0.25, { Size = self.Visible and 14 or 0 })
	elseif self._blur and self._blur.Parent then
		tween(self._blur, 0.25, { Size = 0 })
	end
end

function ModernUI:SetScale(scale)
	self.UIScale = math.clamp(tonumber(scale) or 1, 0.65, 1.4)
	if self.Visible and self._windowScale then
		tween(self._windowScale, 0.2, { Scale = self.UIScale })
	end
end

function ModernUI:_applyTransparency()
	for i = #self._transparencyBindings, 1, -1 do
		local b = self._transparencyBindings[i]
		if not b.obj or not b.obj.Parent then
			table.remove(self._transparencyBindings, i)
		else
			local val = self.Transparency[b.key]
			if val ~= nil then
				b.obj[b.prop] = val
			end
		end
	end
	local shMul = self.Transparency.Shadow or 1
	for i = #self._shadowLayers, 1, -1 do
		local s = self._shadowLayers[i]
		if not s.obj or not s.obj.Parent then
			table.remove(self._shadowLayers, i)
		else
			-- Lerp from 1 (invisible) to baseAlpha based on Shadow strength [0..1]
			s.obj.BackgroundTransparency = 1 - (1 - s.baseAlpha) * shMul
		end
	end
end

function ModernUI:_applyTheme()
	for i = #self._themeBindings, 1, -1 do
		local b = self._themeBindings[i]
		if not b.obj or not b.obj.Parent then
			table.remove(self._themeBindings, i)
		else
			if not b.cond or b.cond() then
				local c = self.Theme[b.key]
				if c then
					b.obj[b.prop] = c
				end
			end
		end
	end
	for i = #self._glassStrokes, 1, -1 do
		local g = self._glassStrokes[i]
		if not g.grad or not g.grad.Parent then
			table.remove(self._glassStrokes, i)
		else
			g.grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, self.Theme.StrokeHighlight),
				ColorSequenceKeypoint.new(0.5, self.Theme.Stroke),
				ColorSequenceKeypoint.new(1, self.Theme.Stroke),
			})
		end
	end
end

function ModernUI:_attachTooltip(element, text)
	if not text or text == "" then
		return
	end
	local hovering = false
	element.MouseEnter:Connect(function()
		hovering = true
		task.delay(0.35, function()
			if hovering and element.Parent and self.Visible then
				self._tooltipLabel.Text = text
				local w = math.max(self._tooltipLabel.TextBounds.X + 20, 60)
				local pos = UserInputService:GetMouseLocation()
				local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
				self._tooltipFrame.Size = UDim2.fromOffset(w, 24)
				self._tooltipFrame.Position = UDim2.fromOffset(
					math.clamp(pos.X + 12, 8, vp.X - w - 8),
					math.clamp(pos.Y - 30, 8, vp.Y - 32)
				)
				self._tooltipFrame.Visible = true
			end
		end)
	end)
	element.MouseLeave:Connect(function()
		hovering = false
		self._tooltipFrame.Visible = false
	end)
end

--==============================================================================
-- Window State (Smooth Open/Close, Minimize, Mobile Pill)
--==============================================================================

function ModernUI:SetMinimized(state)
	self.Minimized = state == true
	if self.Minimized then
		self:_closePopup()
		self.ContentArea.Visible = false
		self.Sidebar.Visible = false
		self._wasSubDropVisible = self.SubTabDropdownBtn.Visible
		self.SubTabDropdownBtn.Visible = false
		self.HeaderTitle.Size = UDim2.new(1, -104, 0, 20)
		self.HeaderSubtitle.Size = UDim2.new(1, -104, 0, 16)
		if self._minimizeBtn then self._minimizeBtn.Text = "+" end
		self.Header.Position = UDim2.new(0, 0, 0, 0)
		self.Header.Size = UDim2.new(1, 0, 0, 60)
		tween(self.WindowRoot, 0.3, { Size = UDim2.new(0, 320, 0, 60) })
	else
		local sw = (self.SidebarStyle == "Compact") and 64 or 196
		self.Header.Position = UDim2.new(0, sw, 0, 0)
		self.Header.Size = UDim2.new(1, -sw, 0, 60)
		self.HeaderTitle.Size = UDim2.new(0.55, 0, 0, 20)
		self.HeaderSubtitle.Size = UDim2.new(0.55, 0, 0, 16)
		if self._minimizeBtn then self._minimizeBtn.Text = "-" end
		tween(self.WindowRoot, 0.32, { Size = self._windowSize })
		task.delay(0.12, function()
			if not self.Minimized then
				self.Sidebar.Visible = true
				self.ContentArea.Visible = true
				if self._wasSubDropVisible ~= nil then
					self.SubTabDropdownBtn.Visible = self._wasSubDropVisible
					self._wasSubDropVisible = nil
				end
			end
		end)
	end
end

function ModernUI:Toggle(forceState)
	local target = (forceState ~= nil) and (forceState == true) or (not self.Visible)
	if target == self.Visible then
		return
	end
	self.Visible = target
	self._tooltipFrame.Visible = false

	if self.Visible then
		self.WindowRoot.Visible = true
		self._windowScale.Scale = self.UIScale * 0.94
		tween(self._windowScale, 0.28, { Scale = self.UIScale }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		if self._blur then
			tween(self._blur, 0.28, { Size = 14 })
		end
	else
		self:_closePopup()
		tween(self._windowScale, 0.2, { Scale = self.UIScale * 0.94 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		if self._blur then
			tween(self._blur, 0.2, { Size = 0 })
		end
		task.delay(0.2, function()
			if not self.Visible and self.WindowRoot.Parent then
				self.WindowRoot.Visible = false
			end
		end)
	end
end

function ModernUI:CreateMobileToggle(text)
	if self.MobileToggle and self.MobileToggle.Parent then
		self.MobileToggle.Text = text or self.Title
		return self.MobileToggle
	end
	local pill = create("TextButton", {
		Name = "MobileToggle",
		Position = UDim2.new(0, 20, 0, 20),
		Size = UDim2.new(0, 96, 0, 36),
		BackgroundColor3 = self.Theme.Background,
		Text = text or self.Title,
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		AutoButtonColor = false,
		ZIndex = 20,
		Parent = self.ScreenGui,
	})
	addCorner(pill, 18)
	addSoftShadow(pill, 18)
	local st = addStroke(pill, self.Theme.Accent, 1.5)
	self:_bindTheme(pill, "BackgroundColor3", "Background")
	self:_bindTheme(pill, "TextColor3", "Text")
	self:_bindTheme(st, "Color", "Accent")

	makeDraggable(pill, pill, self._track)
	local moved = false
	local downPos = Vector2.zero
	pill.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			downPos = UserInputService:GetMouseLocation()
			moved = false
		end
	end)
	pill.InputChanged:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
			if (UserInputService:GetMouseLocation() - downPos).Magnitude > 6 then
				moved = true
			end
		end
	end)
	pill.MouseButton1Click:Connect(function()
		if not moved then
			spawnRipple(pill, self.Theme.Accent)
			self:Toggle()
		end
	end)
	self.MobileToggle = pill
	return pill
end

function ModernUI:Destroy()
	self:_closePopup()
	for _, conn in ipairs(self.Connections) do
		if conn.Connected then
			conn:Disconnect()
		end
	end
	table.clear(self.Connections)
	if self._blur then
		self._blur:Destroy()
	end
	if self.ScreenGui then
		self.ScreenGui:Destroy()
	end
end

--==============================================================================
-- Popups & Search Filter
--==============================================================================

function ModernUI:_closePopup()
	if self._activePopup then
		self._activePopup:Destroy()
		self._activePopup = nil
		self._popupTrigger = nil
	end
end

function ModernUI:_openPopupNear(trigger, size, buildFn)
	if self._popupTrigger == trigger and self._activePopup then
		self:_closePopup()
		return
	end
	self:_closePopup()

	local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	local tPos = trigger.AbsolutePosition
	local tSize = trigger.AbsoluteSize
	local x = math.clamp(tPos.X + tSize.X - size.X.Offset, 12, vp.X - size.X.Offset - 12)
	local y = math.clamp(tPos.Y + tSize.Y + 6, 12, vp.Y - size.Y.Offset - 12)

	local popup = create("Frame", {
		Name = "Popup",
		Position = UDim2.fromOffset(x, y),
		Size = size,
		BackgroundColor3 = self.Theme.Section,
		ZIndex = 60,
		Parent = self.OverlayLayer,
	})
	addCorner(popup, 10)
	addSoftShadow(popup, 10)
	addGlassStroke(popup, self.Theme.Stroke, self.Theme.StrokeHighlight, 1)

	local pScale = create("UIScale", { Scale = 0.92, Parent = popup })
	tween(pScale, 0.18, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

	self._activePopup = popup
	self._popupTrigger = trigger
	buildFn(popup)
	return popup
end

function ModernUI:_applySearchFilter(query)
	query = string.lower(query or "")
	if not self.ActiveTab then
		return
	end
	local page = self.ActiveTab._ActiveSubTab and self.ActiveTab._ActiveSubTab._Page or self.ActiveTab._DefaultPage
	if not page then
		return
	end
	for _, col in ipairs(page:GetChildren()) do
		if col:IsA("Frame") then
			for _, sec in ipairs(col:GetChildren()) do
				if sec:IsA("Frame") and sec:FindFirstChild("Items") then
					local anyVisible = false
					local secMatch = (query == "") or (string.find(string.lower(sec.Name), query, 1, true) ~= nil)
					for _, item in ipairs(sec.Items:GetChildren()) do
						if item:IsA("Frame") or item:IsA("TextButton") then
							if query == "" or secMatch then
								item.Visible = true
								anyVisible = true
							else
								local textMatch = false
								for _, d in ipairs(item:GetDescendants()) do
									if (d:IsA("TextLabel") or d:IsA("TextButton")) and string.find(string.lower(d.Text), query, 1, true) then
										textMatch = true
										break
									end
								end
								item.Visible = textMatch
								if textMatch then
									anyVisible = true
								end
							end
						end
					end
					sec.Visible = anyVisible or (query == "")
				end
			end
		end
	end
end

--==============================================================================
-- Toast Notifications (Slide-In, Shadow, Progress Bar, Close Button)
--==============================================================================

function ModernUI:Notify(opts)
	opts = opts or {}
	local title = opts.Title or self.Title
	local content = opts.Content or ""
	local duration = opts.Duration or 4
	local accent = opts.Color or self.Theme.Accent
	local compact = opts.Compact == true

	if self.NotificationSound then
		local snd = create("Sound", {
			SoundId = tostring(self.NotificationSound),
			Volume = 0.5,
			PlayOnRemove = true,
			Parent = self.ScreenGui,
		})
		snd:Destroy()
	end

	local height = compact and 44 or 70
	local wrapper = create("Frame", {
		Size = UDim2.new(0, 310, 0, height),
		BackgroundTransparency = 1,
		Parent = self.NotificationContainer,
	})

	local isLeft = self.NotificationSide == "TopLeft"
	local toast = create("Frame", {
		Position = UDim2.new(isLeft and -0.4 or 0.4, 0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = self.Theme.Background,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 41,
		Parent = wrapper,
	})
	addCorner(toast, 10)
	local stroke, _ = addGlassStroke(toast, self.Theme.Stroke, self.Theme.StrokeHighlight, 1)
	stroke.Transparency = 1

	local badge = create("Frame", {
		Position = UDim2.new(0, 12, 0, compact and 10 or 12),
		Size = UDim2.new(0, 24, 0, 24),
		BackgroundColor3 = accent,
		BackgroundTransparency = 1,
		ZIndex = 42,
		Parent = toast,
	}, {
		create("TextLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = opts.Icon or "!",
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			ZIndex = 43,
		}),
	})
	addCorner(badge, 7)

	local titleLbl = create("TextLabel", {
		Position = UDim2.new(0, 44, 0, compact and 13 or 10),
		Size = UDim2.new(1, -78, 0, 18),
		BackgroundTransparency = 1,
		Text = compact and (content ~= "" and content or title) or title,
		TextColor3 = self.Theme.Text,
		TextTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 42,
		Parent = toast,
	})

	local closeBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -10, 0, 9),
		Size = UDim2.new(0, 20, 0, 20),
		BackgroundTransparency = 1,
		Text = "x",
		TextColor3 = self.Theme.SubText,
		TextTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		ZIndex = 43,
		Parent = toast,
	})

	local descLbl, progressBg, progressFill
	if not compact then
		descLbl = create("TextLabel", {
			Position = UDim2.new(0, 44, 0, 31),
			Size = UDim2.new(1, -56, 0, 18),
			BackgroundTransparency = 1,
			Text = content,
			TextColor3 = self.Theme.SubText,
			TextTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 42,
			Parent = toast,
		})

		progressBg = create("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 12, 1, -8),
			Size = UDim2.new(1, -24, 0, 3),
			BackgroundColor3 = self.Theme.Element,
			BackgroundTransparency = 1,
			ZIndex = 42,
			Parent = toast,
		})
		addCorner(progressBg, 2)

		progressFill = create("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = accent,
			BackgroundTransparency = 1,
			ZIndex = 43,
			Parent = progressBg,
		})
		addCorner(progressFill, 2)
	end

	local dismissed = false
	local function dismiss()
		if dismissed or not wrapper.Parent then
			return
		end
		dismissed = true
		tween(toast, 0.28, { Position = UDim2.new(isLeft and -0.4 or 0.4, 0, 0, 0), BackgroundTransparency = 1 })
		tween(stroke, 0.25, { Transparency = 1 })
		tween(badge, 0.25, { BackgroundTransparency = 1 })
		tween(titleLbl, 0.25, { TextTransparency = 1 })
		tween(closeBtn, 0.25, { TextTransparency = 1 })
		if descLbl then tween(descLbl, 0.25, { TextTransparency = 1 }) end
		if progressBg then tween(progressBg, 0.25, { BackgroundTransparency = 1 }) end
		if progressFill then tween(progressFill, 0.25, { BackgroundTransparency = 1 }) end
		task.wait(0.3)
		if wrapper.Parent then
			wrapper:Destroy()
		end
	end

	closeBtn.MouseButton1Click:Connect(dismiss)

	tween(toast, 0.35, { Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0.05 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	tween(stroke, 0.28, { Transparency = 0.15 })
	tween(badge, 0.28, { BackgroundTransparency = 0.12 })
	tween(titleLbl, 0.28, { TextTransparency = 0 })
	tween(closeBtn, 0.28, { TextTransparency = 0.2 })
	if descLbl then tween(descLbl, 0.28, { TextTransparency = 0 }) end
	if progressBg then tween(progressBg, 0.28, { BackgroundTransparency = 0 }) end
	if progressFill then
		tween(progressFill, 0.28, { BackgroundTransparency = 0 })
		tween(progressFill, duration, { Size = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Linear)
	end

	task.delay(duration, dismiss)
end

--==============================================================================
-- Fluent In-Window Dialog & Floating Modal Prompt
--==============================================================================

function ModernUI:Dialog(opts)
	opts = opts or {}
	self._dialogBackdrop.Visible = true
	self._dialogBackdrop.BackgroundTransparency = 1
	tween(self._dialogBackdrop, 0.2, { BackgroundTransparency = 0.45 })

	local card = create("Frame", {
		Name = "FluentDialog",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 380, 0, 172),
		BackgroundColor3 = self.Theme.Section,
		ZIndex = 35,
		Parent = self._dialogBackdrop,
	})
	addCorner(card, 12)
	addSoftShadow(card, 12)
	addGlassStroke(card, self.Theme.Stroke, self.Theme.StrokeHighlight, 1)

	local dScale = create("UIScale", { Scale = 0.9, Parent = card })
	tween(dScale, 0.24, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

	create("TextLabel", {
		Position = UDim2.new(0, 20, 0, 18),
		Size = UDim2.new(1, -40, 0, 22),
		BackgroundTransparency = 1,
		Text = opts.Title or "Dialog",
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 36,
		Parent = card,
	})

	create("TextLabel", {
		Position = UDim2.new(0, 20, 0, 46),
		Size = UDim2.new(1, -40, 0, 60),
		BackgroundTransparency = 1,
		Text = opts.Content or "",
		TextColor3 = self.Theme.SubText,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 36,
		Parent = card,
	})

	local btnBar = create("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 20, 1, -16),
		Size = UDim2.new(1, -40, 0, 32),
		BackgroundTransparency = 1,
		ZIndex = 36,
		Parent = card,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, 8),
		}),
	})

	local function closeDialog()
		tween(dScale, 0.16, { Scale = 0.92 })
		tween(self._dialogBackdrop, 0.18, { BackgroundTransparency = 1 })
		task.delay(0.2, function()
			if card.Parent then card:Destroy() end
			self._dialogBackdrop.Visible = false
		end)
	end

	for _, b in ipairs(opts.Buttons or {
		{ Text = "Cancel", Style = "Default" },
		{ Text = "Confirm", Style = "Primary" },
	}) do
		local isPrimary = b.Style == "Primary"
		local isDanger = b.Style == "Danger"
		local bg = isPrimary and self.Theme.Accent or (isDanger and self.Theme.Danger or self.Theme.Element)
		local btn = create("TextButton", {
			Size = UDim2.new(0, 96, 1, 0),
			BackgroundColor3 = bg,
			Text = b.Text or "OK",
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			AutoButtonColor = false,
			ZIndex = 37,
			Parent = btnBar,
		})
		addCorner(btn, 7)
		btn.MouseButton1Click:Connect(function()
			spawnRipple(btn)
			closeDialog()
			if b.Callback then
				task.spawn(b.Callback)
			end
		end)
	end

	return card
end

-- Floating Modal Prompt (works even when MainFrame is hidden, like Sirius SecurityPrompt)
function ModernUI:Prompt(opts)
	opts = opts or {}
	local modal = create("Frame", {
		Name = "ModalPrompt",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 420, 0, 174),
		BackgroundColor3 = self.Theme.Background,
		ZIndex = 70,
		Parent = self.OverlayLayer,
	})
	addCorner(modal, 12)
	addSoftShadow(modal, 12)
	addGlassStroke(modal, self.Theme.Accent, self.Theme.StrokeHighlight, 1.2)

	local mScale = create("UIScale", { Scale = 0.9, Parent = modal })
	tween(mScale, 0.24, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

	create("TextLabel", {
		Position = UDim2.new(0, 20, 0, 18),
		Size = UDim2.new(1, -40, 0, 22),
		BackgroundTransparency = 1,
		Text = opts.Title or "Confirm",
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 71,
		Parent = modal,
	})

	create("TextLabel", {
		Position = UDim2.new(0, 20, 0, 46),
		Size = UDim2.new(1, -40, 0, 60),
		BackgroundTransparency = 1,
		Text = opts.Content or "Are you sure you want to continue?",
		TextColor3 = self.Theme.SubText,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 71,
		Parent = modal,
	})

	local btnBar = create("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 20, 1, -16),
		Size = UDim2.new(1, -40, 0, 32),
		BackgroundTransparency = 1,
		ZIndex = 71,
		Parent = modal,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, 10),
		}),
	})

	for _, b in ipairs(opts.Buttons or {
		{ Text = "Cancel", Style = "Default" },
		{ Text = "Confirm", Style = "Primary" },
	}) do
		local isPrimary = b.Style == "Primary"
		local isDanger = b.Style == "Danger"
		local bg = isPrimary and self.Theme.Accent or (isDanger and self.Theme.Danger or self.Theme.Element)
		local btn = create("TextButton", {
			Size = UDim2.new(0, 96, 1, 0),
			BackgroundColor3 = bg,
			Text = b.Text or "OK",
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			AutoButtonColor = false,
			ZIndex = 72,
			Parent = btnBar,
		})
		addCorner(btn, 7)
		btn.MouseButton1Click:Connect(function()
			modal:Destroy()
			if b.Callback then
				task.spawn(b.Callback)
			end
		end)
	end

	return modal
end

--==============================================================================
-- Watermark Pill (FPS, Ping, Players, Time, Accent Line)
--==============================================================================

function ModernUI:CreateWatermark(opts)
	opts = opts or {}
	local label = opts.Text or self.Title
	local visible = opts.Visible ~= false

	if self.Watermark and self.Watermark.Frame and self.Watermark.Frame.Parent then
		self.Watermark:SetText(label)
		self.Watermark:SetVisible(visible)
		if opts.Position then
			self.Watermark.Frame.Position = opts.Position
		end
		return self.Watermark
	end

	local bar = create("Frame", {
		Name = "Watermark",
		AnchorPoint = Vector2.new(1, 0),
		Position = opts.Position or UDim2.new(1, -20, 0, 16),
		Size = UDim2.new(0, 360, 0, 34),
		BackgroundColor3 = self.Theme.Background,
		BackgroundTransparency = self.Transparency.Window,
		Visible = visible,
		ZIndex = 15,
		Parent = self.ScreenGui,
	})
	addCorner(bar, 9)
	addSoftShadow(bar, 9, self._shadowLayers)
	local stroke, grad = addGlassStroke(bar, self.Theme.Stroke, self.Theme.StrokeHighlight, 1)
	table.insert(self._glassStrokes, { stroke = stroke, grad = grad })
	self:_bindTheme(bar, "BackgroundColor3", "Background")
	self:_bindTransparency(bar, "BackgroundTransparency", "Window")
	self:_bindTransparency(stroke, "Transparency", "Stroke")

	local accentDot = create("Frame", {
		Position = UDim2.new(0, 12, 0.5, -4),
		Size = UDim2.new(0, 8, 0, 8),
		BackgroundColor3 = self.Theme.Accent,
		ZIndex = 16,
		Parent = bar,
	})
	addCorner(accentDot, 4)
	self:_bindTheme(accentDot, "BackgroundColor3", "Accent")

	local infoText = create("TextLabel", {
		Position = UDim2.new(0, 28, 0, 0),
		Size = UDim2.new(1, -40, 1, 0),
		BackgroundTransparency = 1,
		Text = label,
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 16,
		Parent = bar,
	})
	self:_bindTheme(infoText, "TextColor3", "Text")

	makeDraggable(bar, bar, self._track)

	local fps = 60
	self._track(RunService.RenderStepped:Connect(function(dt)
		if dt > 0 then
			fps = math.floor(fps * 0.9 + (1 / dt) * 0.1)
		end
	end))

	task.spawn(function()
		while self.ScreenGui.Parent do
			if bar.Visible then
				local pingOk, ping = pcall(function()
					return math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
				end)
				local pingStr = pingOk and (tostring(ping) .. "ms") or "0ms"
				local plrs = #Players:GetPlayers()
				infoText.Text = string.format("%s  |  %d FPS  |  %s  |  %d Plrs  |  %s", label, fps, pingStr, plrs, os.date("%H:%M:%S"))
				bar.Size = UDim2.new(0, infoText.TextBounds.X + 42, 0, 34)
			end
			task.wait(0.5)
		end
	end)

	self.Watermark = {
		Frame = bar,
		SetVisible = function(_, v) bar.Visible = v end,
		SetText = function(_, t) label = t end,
	}
	return self.Watermark
end

--==============================================================================
-- Keybind List Overlay (Pin Toggle + Live Active Highlight)
--==============================================================================

function ModernUI:CreateKeybindList(titleText)
	if self.KeybindList and self.KeybindList.Frame and self.KeybindList.Frame.Parent then
		self.KeybindList:SetVisible(true)
		if titleText and self._keybindTitleLbl then
			self._keybindTitleLbl.Text = titleText
		end
		return self.KeybindList
	end

	local pinned = false
	local panel = create("Frame", {
		Name = "KeybindList",
		Position = UDim2.new(0, 20, 0.5, -90),
		Size = UDim2.new(0, 254, 0, 64),
		BackgroundColor3 = self.Theme.Background,
		BackgroundTransparency = self.Transparency.Window,
		ZIndex = 15,
		Parent = self.ScreenGui,
	})
	addCorner(panel, 10)
	addSoftShadow(panel, 10, self._shadowLayers)
	local stroke, grad = addGlassStroke(panel, self.Theme.Stroke, self.Theme.StrokeHighlight, 1)
	table.insert(self._glassStrokes, { stroke = stroke, grad = grad })
	self:_bindTheme(panel, "BackgroundColor3", "Background")
	self:_bindTransparency(panel, "BackgroundTransparency", "Window")
	self:_bindTransparency(stroke, "Transparency", "Stroke")

	local kbTitle = create("TextLabel", {
		Position = UDim2.new(0, 14, 0, 0),
		Size = UDim2.new(1, -54, 1, 0),
		BackgroundTransparency = 1,
		Text = titleText or "Keybind list",
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 16,
	})
	self._keybindTitleLbl = kbTitle
	self:_bindTheme(kbTitle, "TextColor3", "Text")

	local header = create("Frame", {
		Size = UDim2.new(1, 0, 0, 36),
		BackgroundTransparency = 1,
		ZIndex = 16,
		Parent = panel,
	}, { kbTitle })

	local pinBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.new(0, 28, 0, 20),
		BackgroundColor3 = self.Theme.Element,
		Text = "Pin",
		TextColor3 = self.Theme.SubText,
		Font = Enum.Font.GothamMedium,
		TextSize = 10,
		AutoButtonColor = false,
		ZIndex = 17,
		Parent = header,
	})
	addCorner(pinBtn, 4)

	pinBtn.MouseButton1Click:Connect(function()
		pinned = not pinned
		pinBtn.TextColor3 = pinned and self.Theme.Accent or self.Theme.SubText
	end)

	create("Frame", {
		Position = UDim2.new(0, 0, 0, 34),
		Size = UDim2.new(1, 0, 0, 20),
		BackgroundTransparency = 1,
		ZIndex = 16,
		Parent = panel,
	}, {
		create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }),
		create("TextLabel", {
			Size = UDim2.new(0.55, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "Function",
			TextColor3 = self.Theme.SubText,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 16,
		}),
		create("TextLabel", {
			Position = UDim2.new(0.55, 0, 0, 0),
			Size = UDim2.new(0.25, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "Hotkey",
			TextColor3 = self.Theme.SubText,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			ZIndex = 16,
		}),
		create("TextLabel", {
			Position = UDim2.new(0.8, 0, 0, 0),
			Size = UDim2.new(0.2, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "Mode",
			TextColor3 = self.Theme.SubText,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right,
			ZIndex = 16,
		}),
	})

	local list = create("Frame", {
		Position = UDim2.new(0, 0, 0, 54),
		Size = UDim2.new(1, 0, 0, 10),
		BackgroundTransparency = 1,
		ZIndex = 16,
		Parent = panel,
	}, {
		create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) }),
		create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14), PaddingBottom = UDim.new(0, 10) }),
	})

	makeDraggable(header, panel, self._track, function()
		return not pinned
	end)
	self._keybindPanel = panel
	self._keybindListContainer = list

	self.KeybindList = {
		Frame = panel,
		SetVisible = function(_, v) panel.Visible = v end,
	}
	self:_refreshKeybindList()
	return self.KeybindList
end

function ModernUI:_refreshKeybindList()
	if not self._keybindListContainer then
		return
	end
	for _, child in ipairs(self._keybindListContainer:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
	local rowCount = 0
	for _, kb in ipairs(self.Keybinds) do
		if kb.Key then
			rowCount += 1
			create("Frame", {
				Size = UDim2.new(1, 0, 0, 22),
				BackgroundTransparency = 1,
				ZIndex = 16,
				Parent = self._keybindListContainer,
			}, {
				create("TextLabel", {
					Size = UDim2.new(0.55, 0, 1, 0),
					BackgroundTransparency = 1,
					Text = kb.Name,
					TextColor3 = kb.Active and self.Theme.Text or self.Theme.SubText,
					Font = kb.Active and Enum.Font.GothamMedium or Enum.Font.Gotham,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 16,
				}),
				create("TextLabel", {
					Position = UDim2.new(0.55, 0, 0, 0),
					Size = UDim2.new(0.25, 0, 1, 0),
					BackgroundTransparency = 1,
					Text = bindLabel(kb.Key),
					TextColor3 = kb.Active and self.Theme.Accent or self.Theme.SubText,
					Font = Enum.Font.GothamBold,
					TextSize = 11,
					ZIndex = 16,
				}),
				create("TextLabel", {
					Position = UDim2.new(0.8, 0, 0, 0),
					Size = UDim2.new(0.2, 0, 1, 0),
					BackgroundTransparency = 1,
					Text = kb.Mode or "Toggle",
					TextColor3 = kb.Active and self.Theme.Success or self.Theme.SubText,
					Font = Enum.Font.Gotham,
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Right,
					ZIndex = 16,
				}),
			})
		end
	end
	if self._keybindPanel then
		local listH = (rowCount > 0) and (rowCount * 26 + 6) or 10
		self._keybindListContainer.Size = UDim2.new(1, 0, 0, listH)
		self._keybindPanel.Size = UDim2.new(0, 254, 0, 54 + listH)
	end
end

--==============================================================================
-- Config Manager (JSON Save/Load/Delete/AutoLoad/Export/Import)
--==============================================================================

function ModernUI:_configFolder()
	return self.FolderName .. "/Configs"
end

function ModernUI:_ensureConfigFolder()
	if fs.isfolder and fs.makefolder then
		if not fs.isfolder(self.FolderName) then
			pcall(fs.makefolder, self.FolderName)
		end
		if not fs.isfolder(self:_configFolder()) then
			pcall(fs.makefolder, self:_configFolder())
		end
	end
end

function ModernUI:ExportConfig()
	local data = {}
	for flag, opt in pairs(self.Options) do
		if opt.Type == "ColorPicker" then
			local c, a = opt.Get()
			data[flag] = { R = c.R, G = c.G, B = c.B, A = a or 1 }
		elseif opt.Type == "Keybind" then
			local k, m = opt.Get()
			data[flag] = { Key = bindLabel(k), Mode = m }
		else
			data[flag] = opt.Get()
		end
	end
	local customColors = {}
	for k, c in pairs(self.Theme) do
		if typeof(c) == "Color3" then
			customColors[k] = { R = c.R, G = c.G, B = c.B }
		end
	end
	data.__Theme = {
		Colors = customColors,
		Transparency = self.Transparency,
		UIScale = self.UIScale,
	}
	local ok, encoded = pcall(HttpService.JSONEncode, HttpService, data)
	return ok and encoded or "{}"
end

function ModernUI:ImportConfig(jsonStr)
	local ok, decoded = pcall(HttpService.JSONDecode, HttpService, jsonStr)
	if not ok or type(decoded) ~= "table" then
		return false
	end
	if type(decoded.__Theme) == "table" then
		if type(decoded.__Theme.Colors) == "table" then
			for k, rgb in pairs(decoded.__Theme.Colors) do
				if type(rgb) == "table" and rgb.R then
					self.Theme[k] = Color3.new(rgb.R, rgb.G, rgb.B)
				end
			end
			self:_applyTheme()
		end
		if type(decoded.__Theme.Transparency) == "table" then
			for k, v in pairs(decoded.__Theme.Transparency) do
				if self.Transparency[k] ~= nil then
					self.Transparency[k] = v
				end
			end
			self:_applyTransparency()
		end
		if type(decoded.__Theme.UIScale) == "number" then
			self:SetScale(decoded.__Theme.UIScale)
		end
	end
	for flag, val in pairs(decoded) do
		if flag ~= "__Theme" then
			local opt = self.Options[flag]
			if opt and opt.Set then
				if opt.Type == "ColorPicker" and type(val) == "table" and val.R then
					pcall(opt.Set, Color3.new(val.R, val.G, val.B), val.A or 1)
				elseif opt.Type == "Keybind" and type(val) == "table" then
					local kc = val.Key and val.Key ~= "None" and (pcall(function() return Enum.KeyCode[val.Key] end) and Enum.KeyCode[val.Key] or val.Key) or nil
					pcall(opt.Set, kc, val.Mode)
				else
					pcall(opt.Set, val)
				end
			end
		end
	end
	return true
end

function ModernUI:SaveConfig(name)
	name = (name and name ~= "") and name or "default"
	local encoded = self:ExportConfig()
	self._memoryConfigs[name] = encoded
	if fs.writefile then
		self:_ensureConfigFolder()
		pcall(fs.writefile, self:_configFolder() .. "/" .. name .. ".json", encoded)
	end
	return true
end

function ModernUI:LoadConfig(name)
	name = (name and name ~= "") and name or "default"
	local raw = self._memoryConfigs[name]
	if fs.isfile and fs.readfile then
		local path = self:_configFolder() .. "/" .. name .. ".json"
		if fs.isfile(path) then
			local ok, fileData = pcall(fs.readfile, path)
			if ok and fileData then
				raw = fileData
			end
		end
	end
	if not raw then
		return false
	end
	return self:ImportConfig(raw)
end

function ModernUI:SetAutoLoadConfig(name)
	self._memoryAutoLoad = name
	if fs.writefile then
		self:_ensureConfigFolder()
		pcall(fs.writefile, self.FolderName .. "/autoload.txt", tostring(name or ""))
	end
end

function ModernUI:LoadAutoLoadConfig()
	local target = self._memoryAutoLoad
	if fs.isfile and fs.readfile then
		local path = self.FolderName .. "/autoload.txt"
		if fs.isfile(path) then
			local ok, val = pcall(fs.readfile, path)
			if ok and val and val ~= "" then
				target = val
			end
		end
	end
	if target and target ~= "" then
		return self:LoadConfig(target), target
	end
	return false, nil
end

function ModernUI:DeleteConfig(name)
	self._memoryConfigs[name] = nil
	if fs.isfile and fs.delfile then
		local path = self:_configFolder() .. "/" .. name .. ".json"
		if fs.isfile(path) then
			pcall(fs.delfile, path)
		end
	end
end

function ModernUI:ListConfigs()
	local names = {}
	local seen = {}
	for k in pairs(self._memoryConfigs) do
		seen[k] = true
		table.insert(names, k)
	end
	if fs.listfiles and fs.isfolder and fs.isfolder(self:_configFolder()) then
		local ok, files = pcall(fs.listfiles, self:_configFolder())
		if ok and type(files) == "table" then
			for _, f in ipairs(files) do
				local base = f:match("([^/\\]+)%.json$")
				if base and not seen[base] then
					seen[base] = true
					table.insert(names, base)
				end
			end
		end
	end
	if #names == 0 then
		table.insert(names, "default")
	end
	table.sort(names)
	return names
end

--==============================================================================
-- Component Factory (shared by Sections AND Gear Popovers)
--==============================================================================

function ModernUI:_buildSectionAPI(itemsContainer)
	local lib = self
	local theme = self.Theme
	local track = self._track
	local api = {}

	-- Helper: Disabled Overlay & Control Base
	local function addControlMeta(frame, obj, titleLbl, descLbl)
		local disabled = false
		local lockOverlay = create("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.45,
			Visible = false,
			ZIndex = 25,
			Parent = frame,
		}, {
			create("TextLabel", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -6, 0.5, 0),
				Size = UDim2.new(0, 44, 0, 16),
				BackgroundTransparency = 1,
				Text = "LOCKED",
				TextColor3 = theme.SubText,
				Font = Enum.Font.GothamBold,
				TextSize = 9,
				ZIndex = 26,
			}),
		})
		addCorner(lockOverlay, 6)

		function obj:SetVisible(v)
			frame.Visible = v == true
		end
		function obj:SetDisabled(v)
			disabled = v == true
			lockOverlay.Visible = disabled
		end
		function obj:IsDisabled()
			return disabled
		end
		if titleLbl then
			function obj:SetTitle(t) titleLbl.Text = t end
		end
		if descLbl then
			function obj:SetDescription(t) descLbl.Text = t end
		end
		return function() return disabled end
	end

	-- Divider
	function api:AddDivider()
		local line = create("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = theme.Stroke,
			BackgroundTransparency = 0.35,
			BorderSizePixel = 0,
			ZIndex = 9,
			Parent = itemsContainer,
		})
		lib:_bindTheme(line, "BackgroundColor3", "Stroke")
		return line
	end

	-- Label
	function api:AddLabel(text)
		local lbl = create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 18),
			BackgroundTransparency = 1,
			Text = text or "Label",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 9,
			Parent = itemsContainer,
		})
		lib:_bindTheme(lbl, "TextColor3", "SubText")
		return {
			Set = function(a, b) lbl.Text = (type(a) == "table") and b or a end,
		}
	end

	-- Paragraph
	function api:AddParagraph(opts)
		opts = opts or {}
		local holder = create("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = theme.Element,
			BackgroundTransparency = 0.25,
			ZIndex = 9,
			Parent = itemsContainer,
		})
		addCorner(holder, 7)
		addStroke(holder, theme.Stroke, 1, 0.35)
		create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = holder })
		create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3), Parent = holder })

		local tLbl = create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Title or "Info",
			TextColor3 = theme.Text,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = holder,
		})
		local cLbl = create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Text = opts.Content or "",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = holder,
		})
		return {
			Set = function(a, b, c)
				if type(a) == "table" then
					if b then tLbl.Text = b end
					if c then cLbl.Text = c end
				else
					if a then tLbl.Text = a end
					if b then cLbl.Text = b end
				end
			end,
		}
	end

	-- Banner / Image Card
	function api:AddBanner(opts)
		opts = opts or {}
		local card = create("Frame", {
			Size = UDim2.new(1, 0, 0, 56),
			BackgroundColor3 = theme.Element,
			BackgroundTransparency = 0.15,
			ZIndex = 9,
			Parent = itemsContainer,
		})
		addCorner(card, 8)
		addStroke(card, theme.Stroke, 1, 0.25)

		local img = create("ImageLabel", {
			Position = UDim2.new(0, 8, 0.5, -20),
			Size = UDim2.new(0, 40, 0, 40),
			BackgroundColor3 = theme.Section,
			Image = opts.Image or ("rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150"),
			ZIndex = 10,
			Parent = card,
		})
		addCorner(img, 8)

		local tLbl = create("TextLabel", {
			Position = UDim2.new(0, 58, 0, 10),
			Size = UDim2.new(1, -66, 0, 18),
			BackgroundTransparency = 1,
			Text = opts.Title or LocalPlayer.DisplayName,
			TextColor3 = theme.Text,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = card,
		})
		local sLbl = create("TextLabel", {
			Position = UDim2.new(0, 58, 0, 29),
			Size = UDim2.new(1, -66, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Subtitle or ("@" .. LocalPlayer.Name),
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = card,
		})
		return {
			Set = function(_, title, sub, imageId)
				if title then tLbl.Text = title end
				if sub then sLbl.Text = sub end
				if imageId then img.Image = imageId end
			end,
		}
	end

	-- ProgressBar
	function api:AddProgressBar(opts)
		opts = opts or {}
		local pct = math.clamp(opts.Default or 0, 0, 100)
		local holder = create("Frame", {
			Size = UDim2.new(1, 0, 0, 34),
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = itemsContainer,
		})
		local titleLbl = create("TextLabel", {
			Size = UDim2.new(0.7, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Name or "Progress",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = holder,
		})
		local valLbl = create("TextLabel", {
			Position = UDim2.new(0.7, 0, 0, 0),
			Size = UDim2.new(0.3, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = tostring(math.floor(pct)) .. "%",
			TextColor3 = theme.Text,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Right,
			ZIndex = 10,
			Parent = holder,
		})
		local barBg = create("Frame", {
			Position = UDim2.new(0, 0, 0, 22),
			Size = UDim2.new(1, 0, 0, 7),
			BackgroundColor3 = theme.Element,
			ZIndex = 10,
			Parent = holder,
		})
		addCorner(barBg, 4)
		local fill = create("Frame", {
			Size = UDim2.new(pct / 100, 0, 1, 0),
			BackgroundColor3 = opts.Color or theme.Accent,
			ZIndex = 11,
			Parent = barBg,
		})
		addCorner(fill, 4)
		if not opts.Color then
			lib:_bindTheme(fill, "BackgroundColor3", "Accent")
		end

		local progObj = {}
		function progObj:Set(newPct, newText)
			pct = math.clamp(tonumber(newPct) or 0, 0, 100)
			tween(fill, 0.25, { Size = UDim2.new(pct / 100, 0, 1, 0) })
			valLbl.Text = newText or (tostring(math.floor(pct)) .. "%")
		end
		function progObj:Get() return pct end
		return progObj
	end

	-- Segmented Control (Horizontal Pill Switcher)
	function api:AddSegmented(opts)
		opts = opts or {}
		local list = opts.Options or { "Option 1", "Option 2" }
		local selected = opts.Default or list[1]
		local flag = opts.Flag or opts.Name

		local holder = create("Frame", {
			Size = UDim2.new(1, 0, 0, opts.Name and 50 or 32),
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = itemsContainer,
		})

		local yOff = 0
		if opts.Name then
			create("TextLabel", {
				Size = UDim2.new(1, 0, 0, 16),
				BackgroundTransparency = 1,
				Text = opts.Name,
				TextColor3 = theme.SubText,
				Font = Enum.Font.Gotham,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 10,
				Parent = holder,
			})
			yOff = 20
		end

		local bar = create("Frame", {
			Position = UDim2.new(0, 0, 0, yOff),
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = theme.Element,
			ZIndex = 10,
			Parent = holder,
		})
		addCorner(bar, 7)
		addStroke(bar, theme.Stroke, 1, 0.3)

		local pillWidth = 1 / math.max(#list, 1)
		local activePill = create("Frame", {
			Position = UDim2.new(0, 2, 0, 2),
			Size = UDim2.new(pillWidth, -4, 1, -4),
			BackgroundColor3 = theme.Accent,
			ZIndex = 11,
			Parent = bar,
		})
		addCorner(activePill, 5)
		lib:_bindTheme(activePill, "BackgroundColor3", "Accent")

		local btns = {}
		local function selectIndex(idx, silent)
			selected = list[idx]
			tween(activePill, 0.22, { Position = UDim2.new((idx - 1) * pillWidth, 2, 0, 2) })
			for i, b in ipairs(btns) do
				tween(b, 0.18, { TextColor3 = (i == idx) and Color3.new(1, 1, 1) or theme.SubText })
			end
			if flag then lib.Flags[flag] = selected end
			if not silent and opts.Callback then
				task.spawn(opts.Callback, selected)
			end
		end

		for i, opt in ipairs(list) do
			local b = create("TextButton", {
				Position = UDim2.new((i - 1) * pillWidth, 0, 0, 0),
				Size = UDim2.new(pillWidth, 0, 1, 0),
				BackgroundTransparency = 1,
				Text = tostring(opt),
				TextColor3 = (opt == selected) and Color3.new(1, 1, 1) or theme.SubText,
				Font = Enum.Font.GothamMedium,
				TextSize = 11,
				ZIndex = 12,
				Parent = bar,
			})
			table.insert(btns, b)
			b.MouseButton1Click:Connect(function()
				selectIndex(i)
			end)
		end

		local initIdx = table.find(list, selected) or 1
		selectIndex(initIdx, true)

		local segObj
		segObj = {
			Type = "Segmented",
			Get = function() return selected end,
			Set = function(a, b)
				local v = (a == segObj) and b or a
				local idx = table.find(list, v)
				if idx then selectIndex(idx) end
			end,
		}
		if flag then
			lib.Flags[flag] = selected
			lib.Options[flag] = segObj
		end
		return segObj
	end

	-- Button (with Ripple, Press Scale, Styles & Double-Click Confirm)
	function api:AddButton(opts)
		opts = opts or {}
		local style = opts.Style or "Default"
		local needConfirm = opts.Confirm == true
		local confirming = false

		local function baseColor()
			if style == "Primary" then return theme.Accent end
			if style == "Danger" then return theme.Danger end
			return theme.Element
		end

		local btn = create("TextButton", {
			Size = UDim2.new(1, 0, 0, 32),
			BackgroundColor3 = baseColor(),
			Text = opts.Name or "Button",
			TextColor3 = theme.Text,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			AutoButtonColor = false,
			ZIndex = 10,
			Parent = itemsContainer,
		})
		addCorner(btn, 7)
		local stroke = addStroke(btn, theme.Stroke, 1, 0.2)
		lib:_bindTheme(stroke, "Color", "Stroke")
		lib:_bindTheme(btn, "TextColor3", "Text")
		if style == "Primary" then
			lib:_bindTheme(btn, "BackgroundColor3", "Accent")
		elseif style == "Default" then
			lib:_bindTheme(btn, "BackgroundColor3", "Element")
		end

		local bScale = create("UIScale", { Scale = 1, Parent = btn })
		local btnObj = { Button = btn }
		local isDisabled = addControlMeta(btn, btnObj, btn)

		if opts.Tooltip then
			lib:_attachTooltip(btn, opts.Tooltip)
		end

		btn.MouseEnter:Connect(function()
			if isDisabled() then return end
			if style == "Default" then
				tween(btn, 0.15, { BackgroundColor3 = theme.ElementHover })
				tween(stroke, 0.15, { Color = theme.StrokeHighlight })
			else
				tween(btn, 0.15, { BackgroundTransparency = 0.12 })
			end
		end)
		btn.MouseLeave:Connect(function()
			tween(btn, 0.15, { BackgroundColor3 = baseColor(), BackgroundTransparency = 0 })
			tween(stroke, 0.15, { Color = theme.Stroke })
		end)
		btn.MouseButton1Down:Connect(function()
			if isDisabled() then return end
			tween(bScale, 0.08, { Scale = 0.97 })
		end)
		btn.MouseButton1Up:Connect(function()
			tween(bScale, 0.15, { Scale = 1 })
		end)
		btn.MouseButton1Click:Connect(function()
			if isDisabled() then return end
			spawnRipple(btn, (style == "Default") and theme.Accent or Color3.new(1, 1, 1))
			if needConfirm and not confirming then
				confirming = true
				btn.Text = "Click again to confirm"
				task.delay(2.5, function()
					if confirming and btn.Parent then
						confirming = false
						btn.Text = opts.Name or "Button"
					end
				end)
				return
			end
			confirming = false
			btn.Text = opts.Name or "Button"
			if opts.Callback then
				task.spawn(opts.Callback)
			end
		end)

		return btnObj
	end

	-- Toggle (Switch/Checkbox, Description, Tooltip, Gear Popover, Inline Keybind)
	function api:AddToggle(opts)
		opts = opts or {}
		local state = opts.Default == true
		local flag = opts.Flag or opts.Name
		local style = opts.Style or "Switch"
		local hasDesc = type(opts.Description) == "string" and opts.Description ~= ""

		local row = create("Frame", {
			Size = UDim2.new(1, 0, 0, hasDesc and 42 or 28),
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = itemsContainer,
		})

		local titleLbl = create("TextLabel", {
			Position = UDim2.new(0, 0, 0, hasDesc and 2 or 0),
			Size = UDim2.new(1, -90, 0, hasDesc and 18 or 28),
			BackgroundTransparency = 1,
			Text = opts.Name or "Toggle",
			TextColor3 = state and theme.Text or theme.SubText,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 10,
			Parent = row,
		})
		lib:_bindTheme(titleLbl, "TextColor3", "Text", function() return state end)
		lib:_bindTheme(titleLbl, "TextColor3", "SubText", function() return not state end)

		local descLbl
		if hasDesc then
			descLbl = create("TextLabel", {
				Position = UDim2.new(0, 0, 0, 21),
				Size = UDim2.new(1, -90, 0, 16),
				BackgroundTransparency = 1,
				Text = opts.Description,
				TextColor3 = theme.SubText,
				Font = Enum.Font.Gotham,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 10,
				Parent = row,
			})
			lib:_bindTheme(descLbl, "TextColor3", "SubText")
		end

		local accessories = create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 96, 1, 0),
			BackgroundTransparency = 1,
			ZIndex = 10,
			Parent = row,
		}, {
			create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})

		local switch, knob, checkMark
		if style == "Checkbox" then
			switch = create("TextButton", {
				LayoutOrder = 10,
				Size = UDim2.new(0, 19, 0, 19),
				BackgroundColor3 = state and theme.Accent or theme.Element,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 11,
				Parent = accessories,
			})
			addCorner(switch, 5)
			addStroke(switch, theme.Stroke, 1, 0.15)
			checkMark = create("TextLabel", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Text = state and "v" or "",
				TextColor3 = Color3.new(1, 1, 1),
				Font = Enum.Font.GothamBold,
				TextSize = 11,
				ZIndex = 12,
				Parent = switch,
			})
		else
			switch = create("TextButton", {
				LayoutOrder = 10,
				Size = UDim2.new(0, 38, 0, 20),
				BackgroundColor3 = state and theme.Accent or theme.Element,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 11,
				Parent = accessories,
			})
			addCorner(switch, 10)
			addStroke(switch, theme.Stroke, 1, 0.35)
			knob = create("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = state and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
				Size = UDim2.new(0, 14, 0, 14),
				BackgroundColor3 = Color3.new(1, 1, 1),
				ZIndex = 12,
				Parent = switch,
			})
			addCorner(knob, 7)
		end

		lib:_bindTheme(switch, "BackgroundColor3", "Accent", function() return state end)
		lib:_bindTheme(switch, "BackgroundColor3", "Element", function() return not state end)

		local linkedKeybindEntry = nil
		local toggleObj = { Type = "Toggle" }
		local isDisabled = addControlMeta(row, toggleObj, titleLbl, descLbl)

		if opts.Tooltip then
			lib:_attachTooltip(row, opts.Tooltip)
		end

		local function setState(val, silent)
			state = val == true
			if flag then lib.Flags[flag] = state end
			if linkedKeybindEntry then
				linkedKeybindEntry.Active = state
				lib:_refreshKeybindList()
			end
			tween(switch, 0.2, { BackgroundColor3 = state and theme.Accent or theme.Element })
			tween(titleLbl, 0.2, { TextColor3 = state and theme.Text or theme.SubText })
			if knob then
				-- Sirius-style stretch & settle animation
				tween(knob, 0.1, { Size = UDim2.new(0, 18, 0, 11) })
				tween(knob, 0.2, { Position = state and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) })
				task.delay(0.08, function()
					if knob.Parent then
						tween(knob, 0.14, { Size = UDim2.new(0, 14, 0, 14) })
					end
				end)
			elseif checkMark then
				checkMark.Text = state and "v" or ""
			end
			if not silent and opts.Callback then
				task.spawn(opts.Callback, state)
			end
		end

		switch.MouseButton1Click:Connect(function()
			if isDisabled() then return end
			setState(not state)
		end)

		toggleObj.Get = function() return state end
		toggleObj.Set = function(a, b)
			local val = (a == toggleObj) and b or a
			setState(val)
		end

		function toggleObj:AddGear(buildGearFn)
			local gearBtn = create("TextButton", {
				LayoutOrder = 5,
				Size = UDim2.new(0, 20, 0, 20),
				BackgroundColor3 = theme.Element,
				Text = "*",
				TextColor3 = theme.SubText,
				Font = Enum.Font.GothamBold,
				TextSize = 14,
				AutoButtonColor = false,
				ZIndex = 11,
				Parent = accessories,
			})
			addCorner(gearBtn, 5)
			gearBtn.MouseEnter:Connect(function()
				tween(gearBtn, 0.15, { BackgroundColor3 = theme.ElementHover, TextColor3 = theme.Text })
			end)
			gearBtn.MouseLeave:Connect(function()
				tween(gearBtn, 0.15, { BackgroundColor3 = theme.Element, TextColor3 = theme.SubText })
			end)
			gearBtn.MouseButton1Click:Connect(function()
				if isDisabled() then return end
				lib:_openPopupNear(gearBtn, UDim2.new(0, 250, 0, 180), function(popup)
					popup.AutomaticSize = Enum.AutomaticSize.Y
					local inner = create("Frame", {
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						ZIndex = 61,
						Parent = popup,
					}, {
						create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }),
						create("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
					})
					local gearApi = lib:_buildSectionAPI(inner)
					gearApi:AddLabel((opts.Name or "Toggle") .. " Settings")
					if buildGearFn then
						buildGearFn(gearApi)
					end
				end)
			end)
			return toggleObj
		end

		function toggleObj:AddKeybind(kbOpts)
			kbOpts = kbOpts or {}
			local key = kbOpts.Default
			local listening = false
			local kbEntry = {
				Name = opts.Name or "Toggle",
				Key = key,
				Mode = kbOpts.Mode or "Toggle",
				Active = state,
			}
			linkedKeybindEntry = kbEntry
			table.insert(lib.Keybinds, kbEntry)
			lib:_refreshKeybindList()

			local bindBtn = create("TextButton", {
				LayoutOrder = 2,
				Size = UDim2.new(0, 44, 0, 19),
				BackgroundColor3 = theme.Element,
				Text = bindLabel(key),
				TextColor3 = theme.SubText,
				Font = Enum.Font.GothamMedium,
				TextSize = 10,
				AutoButtonColor = false,
				ZIndex = 11,
				Parent = accessories,
			})
			addCorner(bindBtn, 4)

			bindBtn.MouseButton1Click:Connect(function()
				if isDisabled() then return end
				listening = true
				bindBtn.Text = "..."
			end)

			track(UserInputService.InputBegan:Connect(function(input, processed)
				if listening then
					if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Escape then
						key = nil
					else
						local n = inputName(input)
						if not n then return end
						key = (input.UserInputType == Enum.UserInputType.Keyboard) and input.KeyCode or input.UserInputType
					end
					listening = false
					bindBtn.Text = bindLabel(key)
					kbEntry.Key = key
					lib:_refreshKeybindList()
					return
				end

				if not isDisabled() and not processed and matchesInput(input, key) then
					if kbEntry.Mode == "Hold" then
						setState(true)
					else
						setState(not state)
					end
				end
			end))

			track(UserInputService.InputEnded:Connect(function(input)
				if not isDisabled() and kbEntry.Mode == "Hold" and matchesInput(input, key) then
					setState(false)
				end
			end))

			return toggleObj
		end

		if flag then
			lib.Flags[flag] = state
			lib.Options[flag] = toggleObj
		end
		return toggleObj
	end

	-- Single Slider (Glowing Knob + Hover Scale + Click-to-Edit)
	function api:AddSlider(opts)
		opts = opts or {}
		local min = opts.Min or 0
		local max = opts.Max or 100
		local step = opts.Increment or 1
		local suffix = opts.Suffix or ""
		local flag = opts.Flag or opts.Name
		local value = roundToStep(math.clamp(opts.Default or min, min, max), step)

		local container = create("Frame", {
			Size = UDim2.new(1, 0, 0, 40),
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = itemsContainer,
		})

		local titleLbl = create("TextLabel", {
			Size = UDim2.new(0.65, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Name or "Slider",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = container,
		})
		lib:_bindTheme(titleLbl, "TextColor3", "SubText")

		local valBox = create("TextBox", {
			Position = UDim2.new(0.65, 0, 0, 0),
			Size = UDim2.new(0.35, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = formatNumber(value, step) .. suffix,
			TextColor3 = theme.Text,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Right,
			ClearTextOnFocus = false,
			ZIndex = 10,
			Parent = container,
		})
		lib:_bindTheme(valBox, "TextColor3", "Text")

		local trackBtn = create("TextButton", {
			Position = UDim2.new(0, 0, 0, 25),
			Size = UDim2.new(1, 0, 0, 7),
			BackgroundColor3 = theme.Element,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 10,
			Parent = container,
		})
		addCorner(trackBtn, 4)
		lib:_bindTheme(trackBtn, "BackgroundColor3", "Element")

		local span = math.max(max - min, 1e-6)
		local fill = create("Frame", {
			Size = UDim2.new((value - min) / span, 0, 1, 0),
			BackgroundColor3 = theme.Accent,
			ZIndex = 11,
			Parent = trackBtn,
		})
		addCorner(fill, 4)
		lib:_bindTheme(fill, "BackgroundColor3", "Accent")

		local knob = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new((value - min) / span, 0, 0.5, 0),
			Size = UDim2.new(0, 13, 0, 13),
			BackgroundColor3 = Color3.new(1, 1, 1),
			ZIndex = 12,
			Parent = trackBtn,
		})
		addCorner(knob, 7)
		local knobStroke = addStroke(knob, theme.Accent, 2, 0.7)
		lib:_bindTheme(knobStroke, "Color", "Accent")

		local sliderObj = { Type = "Slider" }
		local isDisabled = addControlMeta(container, sliderObj, titleLbl)
		if opts.Tooltip then
			lib:_attachTooltip(container, opts.Tooltip)
		end

		local function setValue(v, silent)
			value = roundToStep(math.clamp(tonumber(v) or min, min, max), step)
			local pct = (value - min) / span
			tween(fill, 0.08, { Size = UDim2.new(pct, 0, 1, 0) })
			tween(knob, 0.08, { Position = UDim2.new(pct, 0, 0.5, 0) })
			valBox.Text = formatNumber(value, step) .. suffix
			if flag then lib.Flags[flag] = value end
			if not silent and opts.Callback then
				task.spawn(opts.Callback, value)
			end
		end

		valBox.FocusLost:Connect(function()
			if isDisabled() then
				valBox.Text = formatNumber(value, step) .. suffix
				return
			end
			local num = tonumber((valBox.Text:gsub("[^%d%.%-]", "")))
			setValue(num or value)
		end)

		local dragging = false
		local function updateFromPointer()
			local pct = math.clamp((UserInputService:GetMouseLocation().X - trackBtn.AbsolutePosition.X) / math.max(trackBtn.AbsoluteSize.X, 1), 0, 1)
			setValue(min + span * pct)
		end

		trackBtn.MouseEnter:Connect(function()
			if not isDisabled() then
				tween(knob, 0.15, { Size = UDim2.new(0, 15, 0, 15) })
				tween(knobStroke, 0.15, { Transparency = 0.25 })
			end
		end)
		trackBtn.MouseLeave:Connect(function()
			if not dragging then
				tween(knob, 0.15, { Size = UDim2.new(0, 13, 0, 13) })
				tween(knobStroke, 0.15, { Transparency = 0.7 })
			end
		end)
		trackBtn.InputBegan:Connect(function(input)
			if isDisabled() then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				tween(knob, 0.12, { Size = UDim2.new(0, 16, 0, 16) })
				tween(knobStroke, 0.12, { Transparency = 0.1 })
				updateFromPointer()
			end
		end)
		track(UserInputService.InputEnded:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				tween(knob, 0.15, { Size = UDim2.new(0, 13, 0, 13) })
				tween(knobStroke, 0.15, { Transparency = 0.7 })
			end
		end))
		track(UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				updateFromPointer()
			end
		end))

		sliderObj.Get = function() return value end
		sliderObj.Set = function(a, b)
			local v = (a == sliderObj) and b or a
			setValue(v)
		end
		if flag then
			lib.Flags[flag] = value
			lib.Options[flag] = sliderObj
		end
		return sliderObj
	end

	-- Dual-Handle Range Slider
	function api:AddRangeSlider(opts)
		opts = opts or {}
		local min = opts.Min or 0
		local max = opts.Max or 100
		local step = opts.Increment or 1
		local suffix = opts.Suffix or ""
		local flag = opts.Flag or opts.Name
		local low = roundToStep(math.clamp((opts.Default and opts.Default[1]) or min, min, max), step)
		local high = roundToStep(math.clamp((opts.Default and opts.Default[2]) or max, low, max), step)

		local container = create("Frame", {
			Size = UDim2.new(1, 0, 0, 40),
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = itemsContainer,
		})

		local titleLbl = create("TextLabel", {
			Size = UDim2.new(0.55, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Name or "Range",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = container,
		})

		local valLbl = create("TextLabel", {
			Position = UDim2.new(0.55, 0, 0, 0),
			Size = UDim2.new(0.45, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = string.format("%s%s - %s%s", formatNumber(low, step), suffix, formatNumber(high, step), suffix),
			TextColor3 = theme.Text,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Right,
			ZIndex = 10,
			Parent = container,
		})

		local trackBtn = create("TextButton", {
			Position = UDim2.new(0, 0, 0, 25),
			Size = UDim2.new(1, 0, 0, 7),
			BackgroundColor3 = theme.Element,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 10,
			Parent = container,
		})
		addCorner(trackBtn, 4)

		local span = math.max(max - min, 1e-6)
		local fill = create("Frame", {
			Position = UDim2.new((low - min) / span, 0, 0, 0),
			Size = UDim2.new((high - low) / span, 0, 1, 0),
			BackgroundColor3 = theme.Accent,
			ZIndex = 11,
			Parent = trackBtn,
		})
		addCorner(fill, 4)
		lib:_bindTheme(fill, "BackgroundColor3", "Accent")

		local lowKnob = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new((low - min) / span, 0, 0.5, 0),
			Size = UDim2.new(0, 13, 0, 13),
			BackgroundColor3 = Color3.new(1, 1, 1),
			ZIndex = 12,
			Parent = trackBtn,
		})
		addCorner(lowKnob, 7)
		local lowStroke = addStroke(lowKnob, theme.Accent, 2, 0.7)
		lib:_bindTheme(lowStroke, "Color", "Accent")

		local highKnob = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new((high - min) / span, 0, 0.5, 0),
			Size = UDim2.new(0, 13, 0, 13),
			BackgroundColor3 = Color3.new(1, 1, 1),
			ZIndex = 12,
			Parent = trackBtn,
		})
		addCorner(highKnob, 7)
		local highStroke = addStroke(highKnob, theme.Accent, 2, 0.7)
		lib:_bindTheme(highStroke, "Color", "Accent")

		local rangeObj = { Type = "RangeSlider" }
		local isDisabled = addControlMeta(container, rangeObj, titleLbl)

		local function setRange(newLow, newHigh, silent)
			if type(newLow) == "table" then
				newHigh = newLow[2]
				newLow = newLow[1]
			end
			low = roundToStep(math.clamp(newLow or min, min, max), step)
			high = roundToStep(math.clamp(newHigh or max, low, max), step)
			local lowPct = (low - min) / span
			local highPct = (high - min) / span
			fill.Position = UDim2.new(lowPct, 0, 0, 0)
			fill.Size = UDim2.new(highPct - lowPct, 0, 1, 0)
			lowKnob.Position = UDim2.new(lowPct, 0, 0.5, 0)
			highKnob.Position = UDim2.new(highPct, 0, 0.5, 0)
			valLbl.Text = string.format("%s%s - %s%s", formatNumber(low, step), suffix, formatNumber(high, step), suffix)
			if flag then lib.Flags[flag] = { low, high } end
			if not silent and opts.Callback then
				task.spawn(opts.Callback, low, high)
			end
		end

		local activeHandle = nil
		local function updateFromPointer()
			local pct = math.clamp((UserInputService:GetMouseLocation().X - trackBtn.AbsolutePosition.X) / math.max(trackBtn.AbsoluteSize.X, 1), 0, 1)
			local snapped = roundToStep(math.clamp(min + span * pct, min, max), step)
			if activeHandle == "low" then
				setRange(math.min(snapped, high), high)
			elseif activeHandle == "high" then
				setRange(low, math.max(snapped, low))
			end
		end

		trackBtn.InputBegan:Connect(function(input)
			if isDisabled() then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				local pct = math.clamp((UserInputService:GetMouseLocation().X - trackBtn.AbsolutePosition.X) / math.max(trackBtn.AbsoluteSize.X, 1), 0, 1)
				local lowPct = (low - min) / span
				local highPct = (high - min) / span
				activeHandle = (math.abs(pct - lowPct) <= math.abs(pct - highPct)) and "low" or "high"
				updateFromPointer()
			end
		end)
		track(UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				activeHandle = nil
			end
		end))
		track(UserInputService.InputChanged:Connect(function(input)
			if activeHandle and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				updateFromPointer()
			end
		end))

		rangeObj.Get = function() return { low, high } end
		rangeObj.Set = function(a, b, c)
			if a == rangeObj then setRange(b, c) else setRange(a, b) end
		end
		if flag then
			lib.Flags[flag] = { low, high }
			lib.Options[flag] = rangeObj
		end
		return rangeObj
	end

	-- Dropdown (Single & Multi-Select, Searchable, Smooth Height Tween)
	function api:AddDropdown(opts)
		opts = opts or {}
		local optionsList = opts.Options or {}
		local multi = opts.Multi == true
		local searchable = opts.Searchable == true
		local flag = opts.Flag or opts.Name
		local open = false
		local selected = multi and {} or (opts.Default or optionsList[1] or "None")
		if multi and type(opts.Default) == "table" then
			for _, v in ipairs(opts.Default) do
				selected[v] = true
			end
		end

		local holder = create("Frame", {
			Size = UDim2.new(1, 0, 0, 50),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = itemsContainer,
		})

		local titleLbl = create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Name or "Dropdown",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = holder,
		})

		local function displayText()
			if not multi then
				return tostring(selected)
			end
			local list = {}
			for _, opt in ipairs(optionsList) do
				if selected[opt] then
					table.insert(list, tostring(opt))
				end
			end
			return (#list > 0) and table.concat(list, ", ") or "None"
		end

		local dropBtn = create("TextButton", {
			Position = UDim2.new(0, 0, 0, 20),
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = theme.Element,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 10,
			Parent = holder,
		})
		addCorner(dropBtn, 7)
		local dStroke = addStroke(dropBtn, theme.Stroke, 1, 0.2)
		lib:_bindTheme(titleLbl, "TextColor3", "SubText")
		lib:_bindTheme(dropBtn, "BackgroundColor3", "Element")
		lib:_bindTheme(dStroke, "Color", "Stroke")

		local dropLabel = create("TextLabel", {
			Position = UDim2.new(0, 10, 0, 0),
			Size = UDim2.new(1, -28, 1, 0),
			BackgroundTransparency = 1,
			Text = displayText(),
			TextColor3 = theme.Text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 11,
			Parent = dropBtn,
		})
		lib:_bindTheme(dropLabel, "TextColor3", "Text")

		local arrow = create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 12, 0, 12),
			BackgroundTransparency = 1,
			Text = "v",
			TextColor3 = theme.SubText,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			ZIndex = 11,
			Parent = dropBtn,
		})

		local listWrapper = create("Frame", {
			Position = UDim2.new(0, 0, 0, 54),
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundColor3 = theme.Element,
			ClipsDescendants = true,
			Visible = false,
			ZIndex = 10,
			Parent = holder,
		})
		addCorner(listWrapper, 7)
		addStroke(listWrapper, theme.Stroke, 1, 0.2)

		local filterBox
		local scrollTop = 4
		if searchable then
			filterBox = create("TextBox", {
				Position = UDim2.new(0, 6, 0, 6),
				Size = UDim2.new(1, -12, 0, 24),
				BackgroundColor3 = theme.Section,
				PlaceholderText = "Filter...",
				PlaceholderColor3 = theme.SubText,
				Text = "",
				TextColor3 = theme.Text,
				Font = Enum.Font.Gotham,
				TextSize = 11,
				ClearTextOnFocus = false,
				ZIndex = 12,
				Parent = listWrapper,
			})
			addCorner(filterBox, 5)
			scrollTop = 34
		end

		local listFrame = create("ScrollingFrame", {
			Position = UDim2.new(0, 0, 0, scrollTop),
			Size = UDim2.new(1, 0, 1, -scrollTop),
			BackgroundTransparency = 1,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = theme.Stroke,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = 11,
			Parent = listWrapper,
		}, {
			create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }),
			create("UIPadding", { PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
		})

		local dropObj = { Type = "Dropdown" }
		local isDisabled = addControlMeta(holder, dropObj, titleLbl)

		local optButtons = {}
		local function refreshOptions(filterQuery)
			for _, b in ipairs(optButtons) do
				b:Destroy()
			end
			table.clear(optButtons)
			local q = string.lower(filterQuery or "")

			for _, opt in ipairs(optionsList) do
				if q == "" or string.find(string.lower(tostring(opt)), q, 1, true) then
					local isSel = multi and (selected[opt] == true) or (selected == opt)
					local optBtn = create("TextButton", {
						Size = UDim2.new(1, 0, 0, 24),
						BackgroundColor3 = theme.ElementHover,
						BackgroundTransparency = isSel and 0.35 or 1,
						Text = (multi and (isSel and "  [v] " or "  [  ] ") or "  ") .. tostring(opt),
						TextColor3 = isSel and theme.Accent or theme.Text,
						Font = isSel and Enum.Font.GothamMedium or Enum.Font.Gotham,
						TextSize = 12,
						TextXAlignment = Enum.TextXAlignment.Left,
						AutoButtonColor = false,
						ZIndex = 12,
						Parent = listFrame,
					})
					addCorner(optBtn, 5)
					table.insert(optButtons, optBtn)

					optBtn.MouseButton1Click:Connect(function()
						if multi then
							selected[opt] = not selected[opt] or nil
							dropLabel.Text = displayText()
							refreshOptions(filterBox and filterBox.Text or "")
							if flag then lib.Flags[flag] = selected end
							if opts.Callback then
								local out = {}
								for _, o in ipairs(optionsList) do
									if selected[o] then table.insert(out, o) end
								end
								task.spawn(opts.Callback, out)
							end
						else
							selected = opt
							dropLabel.Text = displayText()
							open = false
							tween(arrow, 0.2, { Rotation = 0 })
							tween(listWrapper, 0.2, { Size = UDim2.new(1, 0, 0, 0) })
							task.delay(0.2, function()
								if not open and listWrapper.Parent then
									listWrapper.Visible = false
								end
							end)
							refreshOptions(filterBox and filterBox.Text or "")
							if flag then lib.Flags[flag] = selected end
							if opts.Callback then
								task.spawn(opts.Callback, selected)
							end
						end
					end)
				end
			end
		end

		if filterBox then
			filterBox:GetPropertyChangedSignal("Text"):Connect(function()
				refreshOptions(filterBox.Text)
			end)
		end

		refreshOptions()

		dropBtn.MouseEnter:Connect(function()
			if not isDisabled() then
				tween(dStroke, 0.15, { Color = theme.StrokeHighlight })
			end
		end)
		dropBtn.MouseLeave:Connect(function()
			tween(dStroke, 0.15, { Color = theme.Stroke })
		end)

		dropBtn.MouseButton1Click:Connect(function()
			if isDisabled() then return end
			open = not open
			tween(arrow, 0.2, { Rotation = open and 180 or 0 })
			local targetH = math.min(#optionsList * 26 + scrollTop + 6, 155)
			if open then
				listWrapper.Visible = true
				tween(listWrapper, 0.22, { Size = UDim2.new(1, 0, 0, targetH) })
			else
				tween(listWrapper, 0.18, { Size = UDim2.new(1, 0, 0, 0) })
				task.delay(0.18, function()
					if not open and listWrapper.Parent then
						listWrapper.Visible = false
					end
				end)
			end
		end)

		dropObj.Get = function() return selected end
		dropObj.Set = function(a, b)
			local val = (a == dropObj) and b or a
			if multi and type(val) == "table" then
				table.clear(selected)
				for k, v in pairs(val) do
					if type(k) == "number" then selected[v] = true elseif v then selected[k] = true end
				end
			else
				selected = val
			end
			dropLabel.Text = displayText()
			refreshOptions(filterBox and filterBox.Text or "")
			if flag then lib.Flags[flag] = selected end
			if opts.Callback then task.spawn(opts.Callback, selected) end
		end
		dropObj.Refresh = function(_, newList)
			optionsList = newList or {}
			refreshOptions(filterBox and filterBox.Text or "")
		end

		if flag then
			lib.Flags[flag] = selected
			lib.Options[flag] = dropObj
		end
		return dropObj
	end

	-- ColorPicker (SV Box + Hue Bar + Alpha Bar + Quick Presets + Hex Input)
	function api:AddColorPicker(opts)
		opts = opts or {}
		local color = opts.Default or Color3.fromRGB(225, 72, 82)
		local alpha = opts.Alpha or 1
		local flag = opts.Flag or opts.Name
		local h, s, v = Color3.toHSV(color)

		local row = create("Frame", {
			Size = UDim2.new(1, 0, 0, 28),
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = itemsContainer,
		})

		local titleLbl = create("TextLabel", {
			Size = UDim2.new(1, -40, 1, 0),
			BackgroundTransparency = 1,
			Text = opts.Name or "Color",
			TextColor3 = theme.Text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = row,
		})

		local swatch = create("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 22, 0, 22),
			BackgroundColor3 = color,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 11,
			Parent = row,
		})
		addCorner(swatch, 11)
		addStroke(swatch, theme.StrokeHighlight, 1.5)

		local cpObj = { Type = "ColorPicker" }
		local isDisabled = addControlMeta(row, cpObj, titleLbl)

		local function setColor(newCol, newAlpha, silent)
			color = newCol
			alpha = math.clamp(newAlpha or alpha, 0, 1)
			h, s, v = Color3.toHSV(color)
			swatch.BackgroundColor3 = color
			swatch.BackgroundTransparency = 1 - alpha
			if flag then lib.Flags[flag] = color end
			if not silent and opts.Callback then
				task.spawn(opts.Callback, color, alpha)
			end
		end

		swatch.MouseButton1Click:Connect(function()
			if isDisabled() then return end
			lib:_openPopupNear(swatch, UDim2.new(0, 228, 0, 272), function(popup)
				local svBox = create("TextButton", {
					Position = UDim2.new(0, 12, 0, 12),
					Size = UDim2.new(1, -24, 0, 125),
					BackgroundColor3 = Color3.fromHSV(h, 1, 1),
					Text = "",
					AutoButtonColor = false,
					ZIndex = 61,
					Parent = popup,
				})
				addCorner(svBox, 6)

				local whiteLayer = create("Frame", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(1, 1, 1),
					ZIndex = 62,
					Parent = svBox,
				}, { create("UIGradient", { Transparency = NumberSequence.new(0, 1) }) })
				addCorner(whiteLayer, 6)

				local blackLayer = create("Frame", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(0, 0, 0),
					ZIndex = 63,
					Parent = svBox,
				}, { create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }) })
				addCorner(blackLayer, 6)

				local svCursor = create("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(s, 0, 1 - v, 0),
					Size = UDim2.new(0, 10, 0, 10),
					BackgroundColor3 = Color3.new(1, 1, 1),
					ZIndex = 64,
					Parent = svBox,
				})
				addCorner(svCursor, 5)
				addStroke(svCursor, Color3.new(0, 0, 0), 1.5)

				-- Hue Bar
				local hueBar = create("TextButton", {
					Position = UDim2.new(0, 12, 0, 146),
					Size = UDim2.new(1, -24, 0, 12),
					BackgroundColor3 = Color3.new(1, 1, 1),
					Text = "",
					AutoButtonColor = false,
					ZIndex = 61,
					Parent = popup,
				}, {
					create("UIGradient", {
						Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
							ColorSequenceKeypoint.new(0.167, Color3.fromRGB(255, 255, 0)),
							ColorSequenceKeypoint.new(0.333, Color3.fromRGB(0, 255, 0)),
							ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
							ColorSequenceKeypoint.new(0.667, Color3.fromRGB(0, 0, 255)),
							ColorSequenceKeypoint.new(0.833, Color3.fromRGB(255, 0, 255)),
							ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
						}),
					}),
				})
				addCorner(hueBar, 6)

				local hueKnob = create("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(h, 0, 0.5, 0),
					Size = UDim2.new(0, 10, 0, 14),
					BackgroundColor3 = Color3.new(1, 1, 1),
					ZIndex = 62,
					Parent = hueBar,
				})
				addCorner(hueKnob, 4)

				-- Alpha Bar
				local alphaBar = create("TextButton", {
					Position = UDim2.new(0, 12, 0, 166),
					Size = UDim2.new(1, -24, 0, 12),
					BackgroundColor3 = color,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 61,
					Parent = popup,
				}, {
					create("UIGradient", { Transparency = NumberSequence.new(1, 0) }),
				})
				addCorner(alphaBar, 6)
				addStroke(alphaBar, theme.Stroke, 1)

				local alphaKnob = create("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(alpha, 0, 0.5, 0),
					Size = UDim2.new(0, 10, 0, 14),
					BackgroundColor3 = Color3.new(1, 1, 1),
					ZIndex = 62,
					Parent = alphaBar,
				})
				addCorner(alphaKnob, 4)

				-- Hex Box
				local hexBox = create("TextBox", {
					Position = UDim2.new(0, 12, 0, 188),
					Size = UDim2.new(1, -24, 0, 28),
					BackgroundColor3 = theme.Element,
					Text = colorToHex(color),
					TextColor3 = theme.Text,
					Font = Enum.Font.GothamMedium,
					TextSize = 12,
					ZIndex = 61,
					ClearTextOnFocus = false,
					Parent = popup,
				})
				addCorner(hexBox, 6)
				addStroke(hexBox, theme.Stroke, 1)

				-- Quick Preset Swatches
				local presetRow = create("Frame", {
					Position = UDim2.new(0, 12, 0, 224),
					Size = UDim2.new(1, -24, 0, 28),
					BackgroundTransparency = 1,
					ZIndex = 61,
					Parent = popup,
				}, {
					create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center }),
				})

				local quickColors = {
					Color3.fromRGB(96, 165, 250),
					Color3.fromRGB(124, 108, 245),
					Color3.fromRGB(232, 74, 88),
					Color3.fromRGB(48, 198, 128),
					Color3.fromRGB(240, 175, 55),
					Color3.fromRGB(245, 245, 245),
				}
				local function syncUI()
					svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
					alphaBar.BackgroundColor3 = color
					svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
					hueKnob.Position = UDim2.new(h, 0, 0.5, 0)
					alphaKnob.Position = UDim2.new(alpha, 0, 0.5, 0)
					hexBox.Text = colorToHex(color)
				end

				for _, qc in ipairs(quickColors) do
					local qb = create("TextButton", {
						Size = UDim2.new(0, 22, 0, 22),
						BackgroundColor3 = qc,
						Text = "",
						ZIndex = 62,
						Parent = presetRow,
					})
					addCorner(qb, 11)
					qb.MouseButton1Click:Connect(function()
						setColor(qc, alpha)
						syncUI()
					end)
				end

				local dragSV, dragHue, dragAlpha = false, false, false
				local function updateSV()
					local pos = UserInputService:GetMouseLocation()
					s = math.clamp((pos.X - svBox.AbsolutePosition.X) / math.max(svBox.AbsoluteSize.X, 1), 0, 1)
					v = 1 - math.clamp((pos.Y - svBox.AbsolutePosition.Y) / math.max(svBox.AbsoluteSize.Y, 1), 0, 1)
					setColor(Color3.fromHSV(h, s, v), alpha)
					syncUI()
				end
				local function updateHue()
					local pos = UserInputService:GetMouseLocation()
					h = math.clamp((pos.X - hueBar.AbsolutePosition.X) / math.max(hueBar.AbsoluteSize.X, 1), 0, 0.999)
					setColor(Color3.fromHSV(h, s, v), alpha)
					syncUI()
				end
				local function updateAlpha()
					local pos = UserInputService:GetMouseLocation()
					alpha = math.clamp((pos.X - alphaBar.AbsolutePosition.X) / math.max(alphaBar.AbsoluteSize.X, 1), 0, 1)
					setColor(color, alpha)
					syncUI()
				end

				svBox.InputBegan:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragSV = true; updateSV() end
				end)
				hueBar.InputBegan:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragHue = true; updateHue() end
				end)
				alphaBar.InputBegan:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragAlpha = true; updateAlpha() end
				end)

				local c1 = UserInputService.InputEnded:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
						dragSV, dragHue, dragAlpha = false, false, false
					end
				end)
				local c2 = UserInputService.InputChanged:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
						if dragSV then updateSV() elseif dragHue then updateHue() elseif dragAlpha then updateAlpha() end
					end
				end)
				popup.Destroying:Connect(function()
					c1:Disconnect()
					c2:Disconnect()
				end)

				hexBox.FocusLost:Connect(function()
					local parsed = hexToColor(hexBox.Text)
					if parsed then
						setColor(parsed, alpha)
						syncUI()
					else
						hexBox.Text = colorToHex(color)
					end
				end)
			end)
		end)

		cpObj.Get = function() return color, alpha end
		cpObj.Set = function(x, y, z)
			if x == cpObj then setColor(y, z) else setColor(x, y) end
		end
		if flag then
			lib.Flags[flag] = color
			lib.Options[flag] = cpObj
		end
		return cpObj
	end

	-- Input / TextBox
	function api:AddInput(opts)
		opts = opts or {}
		local flag = opts.Flag or opts.Name
		local numeric = opts.Numeric == true

		local holder = create("Frame", {
			Size = UDim2.new(1, 0, 0, 50),
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = itemsContainer,
		})

		local titleLbl = create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Name or "Input",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = holder,
		})

		local box = create("TextBox", {
			Position = UDim2.new(0, 0, 0, 20),
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = theme.Element,
			PlaceholderText = opts.Placeholder or "Type here...",
			PlaceholderColor3 = theme.SubText,
			Text = opts.Default or "",
			TextColor3 = theme.Text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			ClearTextOnFocus = opts.ClearOnFocus == true,
			ZIndex = 10,
			Parent = holder,
		})
		addCorner(box, 7)
		local bStroke = addStroke(box, theme.Stroke, 1, 0.2)
		lib:_bindTheme(titleLbl, "TextColor3", "SubText")
		lib:_bindTheme(box, "BackgroundColor3", "Element")
		lib:_bindTheme(box, "TextColor3", "Text")
		lib:_bindTheme(box, "PlaceholderColor3", "SubText")
		lib:_bindTheme(bStroke, "Color", "Stroke")

		local inputObj = { Type = "Input" }
		local isDisabled = addControlMeta(holder, inputObj, titleLbl)

		box.Focused:Connect(function()
			tween(bStroke, 0.15, { Color = theme.Accent, Transparency = 0 })
		end)
		box.FocusLost:Connect(function(enterPressed)
			tween(bStroke, 0.15, { Color = theme.Stroke, Transparency = 0.2 })
			if isDisabled() then return end
			if numeric then
				box.Text = box.Text:gsub("[^%d%.%-]", "")
			end
			if flag then lib.Flags[flag] = box.Text end
			if opts.Callback then
				task.spawn(opts.Callback, box.Text, enterPressed)
			end
		end)

		inputObj.Get = function() return box.Text end
		inputObj.Set = function(a, b)
			local t = (a == inputObj) and b or a
			box.Text = tostring(t or "")
			if flag then lib.Flags[flag] = box.Text end
		end
		if flag then
			lib.Flags[flag] = box.Text
			lib.Options[flag] = inputObj
		end
		return inputObj
	end

	-- Keybind
	function api:AddKeybind(opts)
		opts = opts or {}
		local key = opts.Default
		local mode = opts.Mode or "Toggle"
		local flag = opts.Flag or opts.Name
		local listening = false

		local kbEntry = {
			Name = opts.Name or "Keybind",
			Key = key,
			Mode = mode,
			Active = false,
		}
		table.insert(lib.Keybinds, kbEntry)
		lib:_refreshKeybindList()

		local row = create("Frame", {
			Size = UDim2.new(1, 0, 0, 28),
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = itemsContainer,
		})

		local titleLbl = create("TextLabel", {
			Size = UDim2.new(0.55, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = kbEntry.Name,
			TextColor3 = theme.Text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = row,
		})

		local bindBtn = create("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 76, 0, 22),
			BackgroundColor3 = theme.Element,
			Text = bindLabel(key),
			TextColor3 = theme.SubText,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			AutoButtonColor = false,
			ZIndex = 11,
			Parent = row,
		})
		addCorner(bindBtn, 5)
		local bindStroke = addStroke(bindBtn, theme.Stroke, 1, 0.25)
		lib:_bindTheme(titleLbl, "TextColor3", "Text")
		lib:_bindTheme(bindBtn, "BackgroundColor3", "Element")
		lib:_bindTheme(bindBtn, "TextColor3", "SubText")
		lib:_bindTheme(bindStroke, "Color", "Stroke")

		local kbObj = { Type = "Keybind" }
		local isDisabled = addControlMeta(row, kbObj, titleLbl)

		bindBtn.MouseButton1Click:Connect(function()
			if isDisabled() then return end
			listening = true
			bindBtn.Text = "..."
		end)

		bindBtn.MouseButton2Click:Connect(function()
			if isDisabled() then return end
			if mode == "Toggle" then
				mode = "Hold"
			elseif mode == "Hold" then
				mode = "Always"
				kbEntry.Active = true
			else
				mode = "Toggle"
				kbEntry.Active = false
			end
			kbEntry.Mode = mode
			lib:_refreshKeybindList()
		end)

		track(UserInputService.InputBegan:Connect(function(input, processed)
			if listening then
				if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Escape then
					key = nil
				else
					local n = inputName(input)
					if not n then return end
					key = (input.UserInputType == Enum.UserInputType.Keyboard) and input.KeyCode or input.UserInputType
				end
				listening = false
				bindBtn.Text = bindLabel(key)
				kbEntry.Key = key
				lib:_refreshKeybindList()
				return
			end

			if not isDisabled() and not processed and mode ~= "Always" and matchesInput(input, key) then
				if mode == "Hold" then
					kbEntry.Active = true
				else
					kbEntry.Active = not kbEntry.Active
				end
				lib:_refreshKeybindList()
				if opts.Callback then
					task.spawn(opts.Callback, kbEntry.Active)
				end
			end
		end))

		track(UserInputService.InputEnded:Connect(function(input)
			if not isDisabled() and mode == "Hold" and matchesInput(input, key) then
				kbEntry.Active = false
				lib:_refreshKeybindList()
				if opts.Callback then
					task.spawn(opts.Callback, false)
				end
			end
		end))

		kbObj.Get = function() return key, mode end
		kbObj.Set = function(x, y, z)
			local k, m = x, y
			if x == kbObj then k, m = y, z end
			key = k
			if m then mode = m end
			kbEntry.Key = key
			kbEntry.Mode = mode
			bindBtn.Text = bindLabel(key)
			lib:_refreshKeybindList()
		end
		if flag then
			lib.Options[flag] = kbObj
		end
		return kbObj
	end

	return api
end

--==============================================================================
-- Tabs, Sub-Tabs & Dual-Column Sections (Sliding Pill + Page Transition)
--==============================================================================

function ModernUI:CreateTab(name, iconText, layoutOrder)
	local tab = {
		Name = name,
		Library = self,
		SubTabs = {},
		_ActiveSubTab = nil,
		_IsBuiltIn = (layoutOrder ~= nil and layoutOrder >= 900),
	}

	local isCompact = self.SidebarStyle == "Compact"
	local order = layoutOrder or (#self.Tabs + 1)
	local btn = create("TextButton", {
		Name = name,
		LayoutOrder = order,
		Size = isCompact and UDim2.new(0, 42, 0, 42) or UDim2.new(1, 0, 0, 34),
		BackgroundColor3 = self.Theme.Element,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 9,
		Parent = self.TabContainer,
	})
	addCorner(btn, 8)
	self:_bindTheme(btn, "BackgroundColor3", "Element")

	local btnLabel = create("TextLabel", {
		Position = isCompact and UDim2.new(0, 0, 0, 0) or UDim2.new(0, 14, 0, 0),
		Size = isCompact and UDim2.new(1, 0, 1, 0) or UDim2.new(1, -20, 1, 0),
		BackgroundTransparency = 1,
		Text = isCompact and (iconText or string.sub(name, 1, 2):upper()) or ((iconText and (iconText .. "  ") or "") .. name),
		TextColor3 = self.Theme.SubText,
		Font = Enum.Font.GothamMedium,
		TextSize = isCompact and 12 or 13,
		TextXAlignment = isCompact and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
		ZIndex = 10,
		Parent = btn,
	})

	btn.MouseEnter:Connect(function()
		if self.ActiveTab ~= tab then
			tween(btn, 0.15, { BackgroundTransparency = 0.65 })
		end
	end)
	btn.MouseLeave:Connect(function()
		if self.ActiveTab ~= tab then
			tween(btn, 0.15, { BackgroundTransparency = 1 })
		end
	end)

	local function createTwoColumnPage()
		local page = create("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.new(0, 0, 0, 0),
			BackgroundTransparency = 1,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = self.Theme.Stroke,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
			ZIndex = 8,
			Parent = self.ContentArea,
		}, {
			create("UIPadding", { PaddingTop = UDim.new(0, 16), PaddingBottom = UDim.new(0, 16), PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18) }),
		})

		local leftCol = create("Frame", {
			Name = "Left",
			Size = UDim2.new(0.5, -8, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 8,
			Parent = page,
		}, {
			create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 12) }),
		})

		local rightCol = create("Frame", {
			Name = "Right",
			Position = UDim2.new(0.5, 8, 0, 0),
			Size = UDim2.new(0.5, -8, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 8,
			Parent = page,
		}, {
			create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 12) }),
		})

		return page, leftCol, rightCol
	end

	local defaultPage, defaultLeft, defaultRight = createTwoColumnPage()
	tab._DefaultPage = defaultPage
	tab._DefaultLeft = defaultLeft
	tab._DefaultRight = defaultRight
	tab._Button = btn
	tab._Label = btnLabel

	local function animatePageIn(p)
		p.Position = UDim2.new(0, 0, 0, 10)
		p.Visible = true
		tween(p, 0.25, { Position = UDim2.new(0, 0, 0, 0) })
	end

	local function updateHeaderForTab()
		if #tab.SubTabs > 0 and tab._ActiveSubTab then
			self.HeaderTitle.Text = name .. "  /  " .. tab._ActiveSubTab.Name
			self.SubTabDropdownBtn.Visible = not self.Minimized
			if self.Minimized then
				self._wasSubDropVisible = true
			end
			self.SubTabDropdownText.Text = tab._ActiveSubTab.Name
		else
			self.HeaderTitle.Text = name
			self.SubTabDropdownBtn.Visible = false
			self._wasSubDropVisible = false
		end
	end

	local function moveSlidingIndicator()
		task.defer(function()
			if not btn.Parent or not self.Sidebar.Parent then return end
			local relY = btn.AbsolutePosition.Y - self.Sidebar.AbsolutePosition.Y + (btn.AbsoluteSize.Y - 20) * 0.5
			self._slidingIndicator.Visible = true
			tween(self._slidingIndicator, 0.24, { Position = UDim2.new(0, isCompact and 4 or 10, 0, relY) })
		end)
	end

	local function selectTab()
		self:_closePopup()
		for _, other in ipairs(self.Tabs) do
			other._DefaultPage.Visible = false
			for _, st in ipairs(other.SubTabs) do
				st._Page.Visible = false
			end
			tween(other._Button, 0.18, { BackgroundTransparency = 1 })
			tween(other._Label, 0.18, { TextColor3 = self.Theme.SubText })
		end

		if #tab.SubTabs > 0 then
			if not tab._ActiveSubTab then
				tab._ActiveSubTab = tab.SubTabs[1]
			end
			animatePageIn(tab._ActiveSubTab._Page)
		else
			animatePageIn(defaultPage)
		end

		tween(btn, 0.18, { BackgroundTransparency = 0.22 })
		tween(btnLabel, 0.18, { TextColor3 = self.Theme.Text })
		moveSlidingIndicator()
		self.ActiveTab = tab
		updateHeaderForTab()

		if self.SearchBox and self.SearchBox.Text ~= "" then
			self:_applySearchFilter(self.SearchBox.Text)
		end
	end

	if not self._subDropWired then
		self._subDropWired = true
		self.SubTabDropdownBtn.MouseButton1Click:Connect(function()
			local active = self.ActiveTab
			if not active or #active.SubTabs == 0 then
				return
			end
			self:_openPopupNear(self.SubTabDropdownBtn, UDim2.new(0, 154, 0, #active.SubTabs * 28 + 12), function(popup)
				create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3), Parent = popup })
				create("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), Parent = popup })
				for _, st in ipairs(active.SubTabs) do
					local item = create("TextButton", {
						Size = UDim2.new(1, 0, 0, 26),
						BackgroundColor3 = self.Theme.Element,
						BackgroundTransparency = (active._ActiveSubTab == st) and 0.2 or 1,
						Text = "  " .. st.Name,
						TextColor3 = (active._ActiveSubTab == st) and self.Theme.Accent or self.Theme.Text,
						Font = Enum.Font.GothamMedium,
						TextSize = 12,
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 62,
						Parent = popup,
					})
					addCorner(item, 5)
					item.MouseButton1Click:Connect(function()
						for _, otherSt in ipairs(active.SubTabs) do
							otherSt._Page.Visible = false
						end
						active._ActiveSubTab = st
						animatePageIn(st._Page)
						updateHeaderForTab()
						self:_closePopup()
					end)
				end
			end)
		end)
	end

	btn.MouseButton1Click:Connect(selectTab)
	table.insert(self.Tabs, tab)
	if #self.Tabs == 1 or (not tab._IsBuiltIn and self.ActiveTab and self.ActiveTab._IsBuiltIn) then
		selectTab()
	end

	local function buildSectionIn(leftC, rightC, sectionName, side, collapsible)
		local parentCol = (side == "Right") and rightC or leftC
		local theme = self.Theme
		local collapsed = false

		local sectionFrame = create("Frame", {
			Name = sectionName,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = theme.Section,
			BackgroundTransparency = self.Transparency.Section,
			ZIndex = 8,
			Parent = parentCol,
		})
		addCorner(sectionFrame, 10)
		local secStroke, secGrad = addGlassStroke(sectionFrame, theme.Stroke, theme.StrokeHighlight, 1)
		secStroke.Transparency = self.Transparency.Stroke
		table.insert(self._glassStrokes, { stroke = secStroke, grad = secGrad })
		self:_bindTheme(sectionFrame, "BackgroundColor3", "Section")
		self:_bindTransparency(sectionFrame, "BackgroundTransparency", "Section")
		self:_bindTransparency(secStroke, "Transparency", "Stroke")

		local secHeader = create("TextButton", {
			Size = UDim2.new(1, 0, 0, 34),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 9,
			Parent = sectionFrame,
		})

		local secTitle = create("TextLabel", {
			Position = UDim2.new(0, 14, 0, 9),
			Size = UDim2.new(1, -40, 0, 18),
			BackgroundTransparency = 1,
			Text = sectionName,
			TextColor3 = theme.Text,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 10,
			Parent = secHeader,
		})
		self:_bindTheme(secTitle, "TextColor3", "Text")

		local items = create("Frame", {
			Name = "Items",
			Position = UDim2.new(0, 0, 0, 36),
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = sectionFrame,
		}, {
			create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 9) }),
			create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14) }),
		})

		if collapsible then
			local colBtn = create("TextLabel", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.new(0, 14, 0, 14),
				BackgroundTransparency = 1,
				Text = "-",
				TextColor3 = theme.SubText,
				Font = Enum.Font.GothamBold,
				TextSize = 14,
				ZIndex = 10,
				Parent = secHeader,
			})
			secHeader.MouseButton1Click:Connect(function()
				collapsed = not collapsed
				items.Visible = not collapsed
				colBtn.Text = collapsed and "+" or "-"
			end)
		end

		return self:_buildSectionAPI(items)
	end

	function tab:CreateSubTab(subName)
		local page, leftC, rightC = createTwoColumnPage()
		local subTab = {
			Name = subName,
			_Page = page,
		}
		table.insert(tab.SubTabs, subTab)
		if #tab.SubTabs == 1 then
			tab._ActiveSubTab = subTab
			if self.Library.ActiveTab == tab then
				defaultPage.Visible = false
				animatePageIn(page)
				updateHeaderForTab()
			end
		end
		function subTab:CreateSection(sectionName, side, collapsible)
			return buildSectionIn(leftC, rightC, sectionName, side, collapsible)
		end
		return subTab
	end

	function tab:CreateSection(sectionName, side, collapsible)
		return buildSectionIn(defaultLeft, defaultRight, sectionName, side, collapsible)
	end

	return tab
end

--==============================================================================
-- Built-in PlayerList Inspector Tab (Sirius-style, Safe Client Actions)
--==============================================================================

function ModernUI:BuildPlayerListTab(tabName, customActions)
	if self._builtInPlayersTab then
		for _, act in ipairs(customActions or {}) do
			self._playersInfoSec:AddButton({
				Name = act.Name or "Action",
				Style = act.Style or "Default",
				Callback = function()
					if act.Callback and self._selectedPlayer then
						act.Callback(self._selectedPlayer)
					end
				end,
			})
		end
		return self._builtInPlayersTab
	end

	local tab = self:CreateTab(tabName or "Players", "PL", 998)
	local listSec = tab:CreateSection("Online Players", "Left")
	local infoSec = tab:CreateSection("Selected Player", "Right")
	self._builtInPlayersTab = tab
	self._playersInfoSec = infoSec
	self._selectedPlayer = LocalPlayer

	local selectedPlayer = LocalPlayer
	local spectating = nil

	local banner = infoSec:AddBanner({
		Title = LocalPlayer.DisplayName,
		Subtitle = "@" .. LocalPlayer.Name .. "  |  ID: " .. LocalPlayer.UserId,
	})

	local roleLabel = infoSec:AddLabel("Status: Local Player")

	infoSec:AddButton({
		Name = "Spectate / Unspectate",
		Style = "Primary",
		Callback = function()
			local cam = workspace.CurrentCamera
			if not cam then return end
			if spectating == selectedPlayer then
				spectating = nil
				local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
				if hum then cam.CameraSubject = hum end
				self:Notify({ Title = "Spectate", Content = "Returned camera to your character.", Compact = true, Duration = 2 })
			elseif selectedPlayer and selectedPlayer.Character then
				local hum = selectedPlayer.Character:FindFirstChildOfClass("Humanoid")
				if hum then
					spectating = selectedPlayer
					cam.CameraSubject = hum
					self:Notify({ Title = "Spectate", Content = "Spectating " .. selectedPlayer.DisplayName, Compact = true, Duration = 2 })
				end
			end
		end,
	})

	if fs.setclipboard then
		infoSec:AddButton({
			Name = "Copy Username & ID",
			Callback = function()
				if selectedPlayer then
					fs.setclipboard(selectedPlayer.Name .. " (" .. tostring(selectedPlayer.UserId) .. ")")
					self:Notify({ Title = "Copied", Content = "Copied player info to clipboard", Compact = true, Duration = 2 })
				end
			end,
		})
	end

	for _, act in ipairs(customActions or {}) do
		infoSec:AddButton({
			Name = act.Name or "Action",
			Style = act.Style or "Default",
			Callback = function()
				if act.Callback and selectedPlayer then
					act.Callback(selectedPlayer)
				end
			end,
		})
	end

	local function getNames()
		local out = {}
		for _, p in ipairs(Players:GetPlayers()) do
			table.insert(out, p.DisplayName .. " (@" .. p.Name .. ")")
		end
		return out
	end

	local plrDrop = listSec:AddDropdown({
		Name = "Select Player",
		Options = getNames(),
		Searchable = true,
		Default = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")",
		Callback = function(sel)
			local uname = sel:match("@([^%)]+)")
			local found = uname and Players:FindFirstChild(uname) or LocalPlayer
			selectedPlayer = found
			self._selectedPlayer = found
			if found then
				banner:Set(
					found.DisplayName,
					"@" .. found.Name .. "  |  ID: " .. found.UserId,
					"rbxthumb://type=AvatarHeadShot&id=" .. found.UserId .. "&w=150&h=150"
				)
				roleLabel:Set(found == LocalPlayer and "Status: Local Player" or "Status: In Server")
			end
		end,
	})

	listSec:AddButton({
		Name = "Refresh Player List",
		Callback = function()
			plrDrop:Refresh(getNames())
		end,
	})

	self._track(Players.PlayerAdded:Connect(function()
		plrDrop:Refresh(getNames())
	end))
	self._track(Players.PlayerRemoving:Connect(function(p)
		if spectating == p then
			spectating = nil
			local cam = workspace.CurrentCamera
			local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			if cam and hum then cam.CameraSubject = hum end
		end
		task.defer(function()
			plrDrop:Refresh(getNames())
		end)
	end))

	return tab
end

--==============================================================================
-- Built-in Settings & Config Manager Tab Helper
--==============================================================================

function ModernUI:BuildSettingsTab(tabName)
	if self._builtInSettingsTab then
		return self._builtInSettingsTab
	end

	local tab = self:CreateTab(tabName or "Settings", "ST", 999)
	self._builtInSettingsTab = tab

	local themeSec = tab:CreateSection("Custom Theme Studio", "Left", true)
	local transSec = tab:CreateSection("Transparency & Visuals", "Left", true)
	local hudSec = tab:CreateSection("Interface & HUD", "Right", true)
	local configSec = tab:CreateSection("Configuration", "Right", true)

	local themeNames = {}
	for k in pairs(ModernUI.Themes) do
		table.insert(themeNames, k)
	end
	table.sort(themeNames)

	local colorPickers = {}
	local colorKeys = {
		{ Key = "Accent", Label = "Accent Color" },
		{ Key = "Background", Label = "Window Background" },
		{ Key = "Sidebar", Label = "Sidebar Color" },
		{ Key = "Section", Label = "Section / Card Color" },
		{ Key = "Element", Label = "Element Surface" },
		{ Key = "StrokeHighlight", Label = "Border Highlight" },
		{ Key = "Stroke", Label = "Border Base" },
		{ Key = "Text", Label = "Primary Text" },
		{ Key = "SubText", Label = "Secondary Text" },
	}

	local function syncPickersFromTheme()
		for k, cp in pairs(colorPickers) do
			if self.Theme[k] then
				cp:Set(self.Theme[k], 1)
			end
		end
	end

	themeSec:AddDropdown({
		Name = "Base Preset",
		Options = themeNames,
		Default = self.ThemeName,
		Callback = function(selected)
			self:SetTheme(selected)
			syncPickersFromTheme()
		end,
	})

	for _, item in ipairs(colorKeys) do
		colorPickers[item.Key] = themeSec:AddColorPicker({
			Name = item.Label,
			Default = self.Theme[item.Key],
			Callback = function(c)
				self:SetThemeColor(item.Key, c)
			end,
		})
	end

	themeSec:AddButton({
		Name = "Reset Colors to Preset",
		Callback = function()
			self:SetTheme(self.ThemeName)
			syncPickersFromTheme()
			self:Notify({ Title = "Theme", Content = "Reset colors to " .. self.ThemeName, Compact = true, Duration = 2 })
		end,
	})

	-- Transparency & Visuals Section
	local winTransSlider, sideTransSlider, secTransSlider
	transSec:AddToggle({
		Name = "Acrylic Mode",
		Description = "Translucent glass surfaces",
		Default = self.Acrylic,
		Callback = function(v)
			self:SetAcrylic(v)
			if winTransSlider then winTransSlider:Set(self.Transparency.Window) end
			if sideTransSlider then sideTransSlider:Set(self.Transparency.Sidebar) end
			if secTransSlider then secTransSlider:Set(self.Transparency.Section) end
		end,
	})

	transSec:AddToggle({
		Name = "Background Blur",
		Description = "Blur game world when menu is open",
		Default = self.UseBlur,
		Callback = function(v)
			self:SetBlur(v)
		end,
	})

	winTransSlider = transSec:AddSlider({
		Name = "Window Transparency",
		Min = 0,
		Max = 0.75,
		Increment = 0.02,
		Default = self.Transparency.Window,
		Callback = function(v)
			self:SetTransparency("Window", v)
		end,
	})

	sideTransSlider = transSec:AddSlider({
		Name = "Sidebar Transparency",
		Min = 0,
		Max = 0.75,
		Increment = 0.02,
		Default = self.Transparency.Sidebar,
		Callback = function(v)
			self:SetTransparency("Sidebar", v)
		end,
	})

	secTransSlider = transSec:AddSlider({
		Name = "Section Transparency",
		Min = 0,
		Max = 0.75,
		Increment = 0.02,
		Default = self.Transparency.Section,
		Callback = function(v)
			self:SetTransparency("Section", v)
		end,
	})

	transSec:AddSlider({
		Name = "Border Transparency",
		Min = 0,
		Max = 1,
		Increment = 0.05,
		Default = self.Transparency.Stroke,
		Callback = function(v)
			self:SetTransparency("Stroke", v)
		end,
	})

	transSec:AddSlider({
		Name = "Shadow Strength",
		Min = 0,
		Max = 1,
		Increment = 0.05,
		Default = self.Transparency.Shadow,
		Callback = function(v)
			self:SetTransparency("Shadow", v)
		end,
	})

	transSec:AddSlider({
		Name = "UI Scale",
		Min = 0.75,
		Max = 1.25,
		Increment = 0.05,
		Default = self.UIScale,
		Suffix = "x",
		Callback = function(v)
			self:SetScale(v)
		end,
	})

	-- Interface & HUD Section
	hudSec:AddKeybind({
		Name = "Toggle Menu Key",
		Default = self.ToggleKey,
		Callback = function()
			self:Toggle()
		end,
	})

	if self.Watermark then
		hudSec:AddToggle({
			Name = "Show Watermark",
			Default = self.Watermark.Frame.Visible,
			Callback = function(v)
				self.Watermark:SetVisible(v)
			end,
		})
	end

	if self.KeybindList then
		hudSec:AddToggle({
			Name = "Show Keybind List",
			Default = self.KeybindList.Frame.Visible,
			Callback = function(v)
				self.KeybindList:SetVisible(v)
			end,
		})
	end

	if self.MobileToggle then
		hudSec:AddToggle({
			Name = "Show Mobile Toggle Pill",
			Default = self.MobileToggle.Visible,
			Callback = function(v)
				self.MobileToggle.Visible = v
			end,
		})
	end

	hudSec:AddButton({
		Name = "Unload Interface",
		Style = "Danger",
		Confirm = true,
		Callback = function()
			self:Destroy()
		end,
	})

	-- Configuration Section
	local cfgName = "default"
	local cfgListDrop
	configSec:AddInput({
		Name = "Config Name",
		Placeholder = "default",
		Default = "default",
		Callback = function(txt)
			cfgName = (txt ~= "") and txt or "default"
		end,
	})

	cfgListDrop = configSec:AddDropdown({
		Name = "Saved Configs",
		Options = self:ListConfigs(),
		Default = "default",
		Callback = function(sel)
			cfgName = sel
		end,
	})

	configSec:AddButton({
		Name = "Save Config",
		Style = "Primary",
		Callback = function()
			self:SaveConfig(cfgName)
			cfgListDrop:Refresh(self:ListConfigs())
			self:Notify({ Title = "Config", Content = "Saved '" .. cfgName .. "'", Duration = 2.5 })
		end,
	})

	configSec:AddButton({
		Name = "Load Config",
		Callback = function()
			local ok = self:LoadConfig(cfgName)
			syncPickersFromTheme()
			self:Notify({
				Title = "Config",
				Content = ok and ("Loaded '" .. cfgName .. "'") or ("Config '" .. cfgName .. "' not found"),
				Duration = 2.5,
			})
		end,
	})

	configSec:AddButton({
		Name = "Set as Auto-Load",
		Callback = function()
			self:SetAutoLoadConfig(cfgName)
			self:Notify({ Title = "Config", Content = "Auto-load set to '" .. cfgName .. "'", Duration = 2.5 })
		end,
	})

	configSec:AddButton({
		Name = "Delete Config",
		Style = "Danger",
		Confirm = true,
		Callback = function()
			self:DeleteConfig(cfgName)
			cfgListDrop:Refresh(self:ListConfigs())
			self:Notify({ Title = "Config", Content = "Deleted '" .. cfgName .. "'", Duration = 2.5 })
		end,
	})

	local importStr = ""
	configSec:AddInput({
		Name = "Import Config JSON",
		Placeholder = "Paste exported JSON here...",
		Callback = function(txt)
			importStr = txt
		end,
	})
	configSec:AddButton({
		Name = "Apply Imported JSON",
		Callback = function()
			local ok = self:ImportConfig(importStr)
			syncPickersFromTheme()
			self:Notify({
				Title = "Config",
				Content = ok and "Imported config JSON!" or "Invalid JSON string",
				Duration = 2.5,
			})
		end,
	})

	if fs.setclipboard then
		configSec:AddButton({
			Name = "Copy Config JSON",
			Callback = function()
				fs.setclipboard(self:ExportConfig())
				self:Notify({ Title = "Config", Content = "Copied JSON to clipboard", Duration = 2.5 })
			end,
		})
	end

	return tab
end

return ModernUI
