--[[
	============================================================================
	ModernLuaUI v2.0 - Complete Procedural Roblox Luau UI Library
	============================================================================
	Inspired by Sirius (architecture & safety), Past Owl & Evenesce (visuals).

	Features:
	- 100% Procedural Instance creation (zero external asset dependencies)
	- 5 Built-in Themes + Live Theme Switching + Custom Color3 overrides
	- 2 Sidebar Modes: "Expanded" (Evenesce w/ Search) & "Compact" (Past Owl)
	- Tabs & Sub-Tabs (Breadcrumb + Top-Right SubTab Dropdown)
	- Dual-Column Sections (Left / Right) + Collapsible Sections
	- Full Components:
	    * Toggle (Switch or Checkbox) + Keybind / ColorPicker / Gear Popover
	    * Slider (Single handle, float Increment, click-to-edit value)
	    * RangeSlider (Dual circular handles for Min - Max)
	    * Dropdown (Single & Multi-select, searchable list)
	    * ColorPicker (HSV SV-Square, Hue slider, Alpha slider, Hex input)
	    * Keybind (Keyboard & Mouse, Toggle / Hold / Always modes)
	    * Input / TextBox (Numeric mode, Placeholder, ClearOnFocus)
	    * Button (Styles: Default / Primary / Danger, Double-click Confirm)
	    * Label, Paragraph, Divider
	- Overlays & HUD:
	    * Watermark Pill (FPS, Ping, Time, Custom text, Draggable)
	    * Keybind List (Pin toggle, Active highlight, Mode badge, Draggable)
	    * Toast Notifications (Stacked, Progress bar, Close button, Sound)
	    * Modal Prompt / Confirmation Dialog (like Sirius SecurityPrompt)
	    * Mobile Toggle Button (Draggable floating pill)
	- Config Manager:
	    * Save / Load / Delete / List / Export / Import JSON configs
	    * Executor filesystem support + Studio in-memory fallback
	- Safe Connection Tracking & Clean :Destroy() Teardown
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
	Evenesce = {
		Background = Color3.fromRGB(16, 17, 22),
		Sidebar = Color3.fromRGB(13, 14, 18),
		Header = Color3.fromRGB(16, 17, 22),
		Section = Color3.fromRGB(22, 23, 30),
		Element = Color3.fromRGB(30, 31, 40),
		ElementHover = Color3.fromRGB(38, 40, 52),
		Stroke = Color3.fromRGB(44, 46, 58),
		Text = Color3.fromRGB(240, 240, 246),
		SubText = Color3.fromRGB(142, 145, 165),
		Accent = Color3.fromRGB(115, 103, 240),
		Success = Color3.fromRGB(61, 179, 98),
		Warning = Color3.fromRGB(235, 170, 50),
		Danger = Color3.fromRGB(220, 65, 75),
	},
	PastOwl = {
		Background = Color3.fromRGB(15, 15, 18),
		Sidebar = Color3.fromRGB(12, 12, 15),
		Header = Color3.fromRGB(15, 15, 18),
		Section = Color3.fromRGB(21, 21, 26),
		Element = Color3.fromRGB(30, 30, 36),
		ElementHover = Color3.fromRGB(40, 40, 48),
		Stroke = Color3.fromRGB(42, 42, 50),
		Text = Color3.fromRGB(242, 242, 245),
		SubText = Color3.fromRGB(145, 145, 155),
		Accent = Color3.fromRGB(225, 72, 82),
		Success = Color3.fromRGB(61, 179, 98),
		Warning = Color3.fromRGB(235, 170, 50),
		Danger = Color3.fromRGB(225, 72, 82),
	},
	Sirius = {
		Background = Color3.fromRGB(14, 16, 20),
		Sidebar = Color3.fromRGB(10, 12, 16),
		Header = Color3.fromRGB(14, 16, 20),
		Section = Color3.fromRGB(20, 23, 29),
		Element = Color3.fromRGB(28, 32, 40),
		ElementHover = Color3.fromRGB(36, 41, 52),
		Stroke = Color3.fromRGB(42, 48, 60),
		Text = Color3.fromRGB(240, 245, 250),
		SubText = Color3.fromRGB(140, 152, 170),
		Accent = Color3.fromRGB(30, 144, 255),
		Success = Color3.fromRGB(61, 179, 98),
		Warning = Color3.fromRGB(235, 170, 50),
		Danger = Color3.fromRGB(220, 65, 75),
	},
	Emerald = {
		Background = Color3.fromRGB(14, 18, 17),
		Sidebar = Color3.fromRGB(11, 14, 13),
		Header = Color3.fromRGB(14, 18, 17),
		Section = Color3.fromRGB(20, 26, 24),
		Element = Color3.fromRGB(28, 36, 33),
		ElementHover = Color3.fromRGB(36, 46, 42),
		Stroke = Color3.fromRGB(44, 56, 51),
		Text = Color3.fromRGB(238, 246, 242),
		SubText = Color3.fromRGB(142, 162, 154),
		Accent = Color3.fromRGB(44, 185, 120),
		Success = Color3.fromRGB(44, 185, 120),
		Warning = Color3.fromRGB(235, 170, 50),
		Danger = Color3.fromRGB(220, 65, 75),
	},
	Monochrome = {
		Background = Color3.fromRGB(16, 16, 16),
		Sidebar = Color3.fromRGB(12, 12, 12),
		Header = Color3.fromRGB(16, 16, 16),
		Section = Color3.fromRGB(24, 24, 24),
		Element = Color3.fromRGB(34, 34, 34),
		ElementHover = Color3.fromRGB(45, 45, 45),
		Stroke = Color3.fromRGB(52, 52, 52),
		Text = Color3.fromRGB(245, 245, 245),
		SubText = Color3.fromRGB(150, 150, 150),
		Accent = Color3.fromRGB(230, 230, 230),
		Success = Color3.fromRGB(95, 200, 125),
		Warning = Color3.fromRGB(235, 170, 50),
		Danger = Color3.fromRGB(220, 75, 75),
	},
}

-- Safe Optional Filesystem Globals (Sirius pattern)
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

-- Safe Parent Resolution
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
		Color = color or Color3.fromRGB(44, 46, 58),
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = parent,
	})
end

local function roundToStep(value, step)
	step = step or 1
	local inv = 1 / step
	local rounded = math.floor(value * inv + 0.5) / inv
	-- Avoid floating point artifacts like 0.30000000000004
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
	self.SidebarStyle = options.SidebarStyle or "Expanded" -- "Expanded" (Evenesce) or "Compact" (Past Owl)
	self.ToggleKey = options.ToggleKey or Enum.KeyCode.RightShift
	self.UseBlur = options.Blur == true
	self.NotificationSound = options.NotificationSound
	self.NotificationSide = options.NotificationSide or "TopRight" -- "TopRight" | "TopLeft"

	-- Theme initialization
	local preset = (type(options.Theme) == "string" and ModernUI.Themes[options.Theme]) or ModernUI.Themes.Evenesce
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
	self._themeBindings = {} -- { {obj, prop, key, conditionFn?} }
	self.Tabs = {}
	self.ActiveTab = nil
	self.Options = {} -- Flag registry for Config save/load
	self.Flags = {} -- Direct flag values
	self.Keybinds = {} -- Active keybind entries
	self._memoryConfigs = {}
	self.Visible = not (options.LoadHidden == true)
	self._activePopup = nil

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

	-- Overlay layer for Popups (ColorPicker, Gear Popover, Modals) so nothing gets clipped
	self.OverlayLayer = create("Frame", {
		Name = "OverlayLayer",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		ZIndex = 50,
		Parent = self.ScreenGui,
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

	-- Main Window
	local sidebarWidth = (self.SidebarStyle == "Compact") and 62 or 190
	local windowSize = options.Size or UDim2.new(0, 760, 0, 500)

	self.MainFrame = create("Frame", {
		Name = "MainFrame",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = windowSize,
		BackgroundColor3 = self.Theme.Background,
		ClipsDescendants = true,
		Visible = self.Visible,
		Parent = self.ScreenGui,
	})
	addCorner(self.MainFrame, 12)
	local mainStroke = addStroke(self.MainFrame, self.Theme.Stroke, 1)
	self:_bindTheme(self.MainFrame, "BackgroundColor3", "Background")
	self:_bindTheme(mainStroke, "Color", "Stroke")

	-- Sidebar
	self.Sidebar = create("Frame", {
		Name = "Sidebar",
		Size = UDim2.new(0, sidebarWidth, 1, 0),
		BackgroundColor3 = self.Theme.Sidebar,
		Parent = self.MainFrame,
	})
	self:_bindTheme(self.Sidebar, "BackgroundColor3", "Sidebar")

	local sidebarDiv = create("Frame", {
		Name = "Divider",
		Position = UDim2.new(1, -1, 0, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundColor3 = self.Theme.Stroke,
		BorderSizePixel = 0,
		Parent = self.Sidebar,
	})
	self:_bindTheme(sidebarDiv, "BackgroundColor3", "Stroke")

	-- Brand Header in Sidebar
	local brandContainer = create("Frame", {
		Name = "BrandHeader",
		Size = UDim2.new(1, 0, 0, 60),
		BackgroundTransparency = 1,
		Parent = self.Sidebar,
	})

	local brandBadge = create("Frame", {
		Position = (self.SidebarStyle == "Compact") and UDim2.new(0.5, -17, 0.5, -17) or UDim2.new(0, 16, 0.5, -15),
		Size = (self.SidebarStyle == "Compact") and UDim2.new(0, 34, 0, 34) or UDim2.new(0, 30, 0, 30),
		BackgroundColor3 = self.Theme.Accent,
		Parent = brandContainer,
	}, {
		create("TextLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = string.sub(self.Title, 1, 1):upper(),
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamBold,
			TextSize = 16,
		}),
	})
	addCorner(brandBadge, 8)
	self:_bindTheme(brandBadge, "BackgroundColor3", "Accent")

	if self.SidebarStyle ~= "Compact" then
		local brandLbl = create("TextLabel", {
			Position = UDim2.new(0, 56, 0, 0),
			Size = UDim2.new(1, -66, 1, 0),
			BackgroundTransparency = 1,
			Text = self.Title,
			TextColor3 = self.Theme.Text,
			Font = Enum.Font.GothamBold,
			TextSize = 16,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = brandContainer,
		})
		self:_bindTheme(brandLbl, "TextColor3", "Text")

		-- Search Bar (Expanded mode like Evenesce)
		local searchHolder = create("Frame", {
			Name = "SearchBar",
			Position = UDim2.new(0, 12, 0, 62),
			Size = UDim2.new(1, -24, 0, 32),
			BackgroundColor3 = self.Theme.Element,
			Parent = self.Sidebar,
		})
		addCorner(searchHolder, 7)
		local searchStroke = addStroke(searchHolder, self.Theme.Stroke, 1)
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
			Parent = searchHolder,
		})
		self:_bindTheme(self.SearchBox, "TextColor3", "Text")
		self:_bindTheme(self.SearchBox, "PlaceholderColor3", "SubText")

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
		Parent = self.Sidebar,
	}, {
		create("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 6),
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
		}),
		create("UIPadding", {
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
		}),
	})

	-- Bottom User Profile Card / Avatar
	local profileBox = create("Frame", {
		Name = "Profile",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 56),
		BackgroundTransparency = 1,
		Parent = self.Sidebar,
	})

	local avatarImg = create("ImageLabel", {
		Position = (self.SidebarStyle == "Compact") and UDim2.new(0.5, -17, 0.5, -17) or UDim2.new(0, 14, 0.5, -17),
		Size = UDim2.new(0, 34, 0, 34),
		BackgroundColor3 = self.Theme.Element,
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150",
		Parent = profileBox,
	})
	addCorner(avatarImg, 17)
	local avStroke = addStroke(avatarImg, self.Theme.Stroke, 1)
	self:_bindTheme(avStroke, "Color", "Stroke")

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
		Parent = self.MainFrame,
	})
	self:_bindTheme(self.Header, "BackgroundColor3", "Header")

	local headerDiv = create("Frame", {
		Position = UDim2.new(0, 0, 1, -1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = self.Theme.Stroke,
		BorderSizePixel = 0,
		Parent = self.Header,
	})
	self:_bindTheme(headerDiv, "BackgroundColor3", "Stroke")

	self.HeaderTitle = create("TextLabel", {
		Position = UDim2.new(0, 20, 0, 12),
		Size = UDim2.new(0.6, 0, 0, 20),
		BackgroundTransparency = 1,
		Text = self.Title,
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = self.Header,
	})
	self:_bindTheme(self.HeaderTitle, "TextColor3", "Text")

	self.HeaderSubtitle = create("TextLabel", {
		Position = UDim2.new(0, 20, 0, 33),
		Size = UDim2.new(0.6, 0, 0, 16),
		BackgroundTransparency = 1,
		Text = self.Subtitle,
		TextColor3 = self.Theme.SubText,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = self.Header,
	})
	self:_bindTheme(self.HeaderSubtitle, "TextColor3", "SubText")

	-- Header SubTab Dropdown (shown when a tab defines SubTabs, like Past Owl / Evenesce)
	self.SubTabDropdownBtn = create("TextButton", {
		Name = "SubTabDropdown",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -18, 0.5, 0),
		Size = UDim2.new(0, 160, 0, 30),
		BackgroundColor3 = self.Theme.Element,
		Text = "",
		Visible = false,
		AutoButtonColor = false,
		Parent = self.Header,
	})
	addCorner(self.SubTabDropdownBtn, 7)
	local subDropStroke = addStroke(self.SubTabDropdownBtn, self.Theme.Stroke, 1)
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
		Parent = self.SubTabDropdownBtn,
	})

	-- Content Area
	self.ContentArea = create("Frame", {
		Name = "ContentArea",
		Position = UDim2.new(0, sidebarWidth, 0, 60),
		Size = UDim2.new(1, -sidebarWidth, 1, -60),
		BackgroundTransparency = 1,
		Parent = self.MainFrame,
	})

	makeDraggable(self.Header, self.MainFrame, track)

	-- Close active overlay popups when clicking outside
	track(UserInputService.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if self._activePopup and self._activePopup.Parent then
				local pos = UserInputService:GetMouseLocation()
				local pPos = self._activePopup.AbsolutePosition
				local pSize = self._activePopup.AbsoluteSize
				if pos.X < pPos.X or pos.X > pPos.X + pSize.X or pos.Y < pPos.Y or pos.Y > pPos.Y + pSize.Y then
					-- Allow toggle button itself to manage closing if clicked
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

	return self
end

--==============================================================================
-- Theme Engine
--==============================================================================

function ModernUI:_bindTheme(obj, prop, key, condFn)
	table.insert(self._themeBindings, {
		obj = obj,
		prop = prop,
		key = key,
		cond = condFn,
	})
end

function ModernUI:SetTheme(themeOrName)
	local target = (type(themeOrName) == "string") and ModernUI.Themes[themeOrName] or themeOrName
	if type(target) ~= "table" then
		return
	end
	for k, v in pairs(target) do
		self.Theme[k] = v
	end
	self:_applyTheme()
end

function ModernUI:SetAccent(color)
	self.Theme.Accent = color
	self:_applyTheme()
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
end

--==============================================================================
-- Popup Helper & Search Filter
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
	addCorner(popup, 9)
	addStroke(popup, self.Theme.Stroke, 1)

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
-- Window Controls (Toggle, Destroy, Mobile Button)
--==============================================================================

function ModernUI:Toggle(forceState)
	if forceState ~= nil then
		self.Visible = forceState
	else
		self.Visible = not self.Visible
	end
	self.MainFrame.Visible = self.Visible
	if not self.Visible then
		self:_closePopup()
	end
	if self._blur then
		tween(self._blur, 0.25, { Size = self.Visible and 14 or 0 })
	end
end

function ModernUI:CreateMobileToggle(text)
	local pill = create("TextButton", {
		Name = "MobileToggle",
		Position = UDim2.new(0, 20, 0, 20),
		Size = UDim2.new(0, 96, 0, 34),
		BackgroundColor3 = self.Theme.Background,
		Text = text or self.Title,
		TextColor3 = self.Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		AutoButtonColor = false,
		Parent = self.ScreenGui,
	})
	addCorner(pill, 17)
	addStroke(pill, self.Theme.Accent, 1.5)
	self:_bindTheme(pill, "BackgroundColor3", "Background")
	self:_bindTheme(pill, "TextColor3", "Text")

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
			self:Toggle()
		end
	end)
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
-- Toast Notifications (Stacked, Progress Bar, Close Button, Sound)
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

	local height = compact and 42 or 68
	local toast = create("Frame", {
		Size = UDim2.new(0, 300, 0, height),
		BackgroundColor3 = self.Theme.Background,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = self.NotificationContainer,
	})
	addCorner(toast, 10)
	local stroke = addStroke(toast, self.Theme.Stroke, 1, 1)

	-- Accent Badge / Icon Circle
	local badge = create("Frame", {
		Position = UDim2.new(0, 12, 0, compact and 9 or 11),
		Size = UDim2.new(0, 24, 0, 24),
		BackgroundColor3 = accent,
		BackgroundTransparency = 1,
		Parent = toast,
	}, {
		create("TextLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = opts.Icon or "!",
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamBold,
			TextSize = 12,
		}),
	})
	addCorner(badge, 6)

	local titleLbl = create("TextLabel", {
		Position = UDim2.new(0, 44, 0, compact and 12 or 10),
		Size = UDim2.new(1, -76, 0, 18),
		BackgroundTransparency = 1,
		Text = compact and (content ~= "" and content or title) or title,
		TextColor3 = self.Theme.Text,
		TextTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = toast,
	})

	local closeBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -10, 0, 8),
		Size = UDim2.new(0, 20, 0, 20),
		BackgroundTransparency = 1,
		Text = "x",
		TextColor3 = self.Theme.SubText,
		TextTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		Parent = toast,
	})

	local descLbl, progressBg, progressFill
	if not compact then
		descLbl = create("TextLabel", {
			Position = UDim2.new(0, 44, 0, 30),
			Size = UDim2.new(1, -56, 0, 18),
			BackgroundTransparency = 1,
			Text = content,
			TextColor3 = self.Theme.SubText,
			TextTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = toast,
		})

		progressBg = create("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 12, 1, -8),
			Size = UDim2.new(1, -24, 0, 3),
			BackgroundColor3 = self.Theme.Element,
			BackgroundTransparency = 1,
			Parent = toast,
		})
		addCorner(progressBg, 2)

		progressFill = create("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = accent,
			BackgroundTransparency = 1,
			Parent = progressBg,
		})
		addCorner(progressFill, 2)
	end

	local dismissed = false
	local function dismiss()
		if dismissed or not toast.Parent then
			return
		end
		dismissed = true
		tween(toast, 0.22, { BackgroundTransparency = 1 })
		tween(stroke, 0.22, { Transparency = 1 })
		tween(badge, 0.22, { BackgroundTransparency = 1 })
		tween(titleLbl, 0.22, { TextTransparency = 1 })
		tween(closeBtn, 0.22, { TextTransparency = 1 })
		if descLbl then tween(descLbl, 0.22, { TextTransparency = 1 }) end
		if progressBg then tween(progressBg, 0.22, { BackgroundTransparency = 1 }) end
		if progressFill then tween(progressFill, 0.22, { BackgroundTransparency = 1 }) end
		task.wait(0.24)
		if toast.Parent then
			toast:Destroy()
		end
	end

	closeBtn.MouseButton1Click:Connect(dismiss)

	tween(toast, 0.25, { BackgroundTransparency = 0.04 })
	tween(stroke, 0.25, { Transparency = 0 })
	tween(badge, 0.25, { BackgroundTransparency = 0.15 })
	tween(titleLbl, 0.25, { TextTransparency = 0 })
	tween(closeBtn, 0.25, { TextTransparency = 0.2 })
	if descLbl then tween(descLbl, 0.25, { TextTransparency = 0 }) end
	if progressBg then tween(progressBg, 0.25, { BackgroundTransparency = 0 }) end
	if progressFill then
		tween(progressFill, 0.25, { BackgroundTransparency = 0 })
		tween(progressFill, duration, { Size = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Linear)
	end

	task.delay(duration, dismiss)
end

--==============================================================================
-- Modal Prompt Dialog (like Sirius SecurityPrompt)
--==============================================================================

function ModernUI:Prompt(opts)
	opts = opts or {}
	local modal = create("Frame", {
		Name = "ModalPrompt",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 420, 0, 170),
		BackgroundColor3 = self.Theme.Background,
		ZIndex = 70,
		Parent = self.OverlayLayer,
	})
	addCorner(modal, 12)
	addStroke(modal, self.Theme.Accent, 1.5)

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
-- Watermark Pill (FPS, Ping, Time, Draggable)
--==============================================================================

function ModernUI:CreateWatermark(opts)
	opts = opts or {}
	local label = opts.Text or self.Title
	local visible = opts.Visible ~= false

	local bar = create("Frame", {
		Name = "Watermark",
		AnchorPoint = Vector2.new(1, 0),
		Position = opts.Position or UDim2.new(1, -20, 0, 16),
		Size = UDim2.new(0, 340, 0, 34),
		BackgroundColor3 = self.Theme.Background,
		Visible = visible,
		Parent = self.ScreenGui,
	})
	addCorner(bar, 9)
	local stroke = addStroke(bar, self.Theme.Stroke, 1)
	self:_bindTheme(bar, "BackgroundColor3", "Background")
	self:_bindTheme(stroke, "Color", "Stroke")

	local accentDot = create("Frame", {
		Position = UDim2.new(0, 12, 0.5, -4),
		Size = UDim2.new(0, 8, 0, 8),
		BackgroundColor3 = self.Theme.Accent,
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
				local pingStr = pingOk and (tostring(ping) .. " ms") or "0 ms"
				infoText.Text = string.format("%s   |   %d FPS   |   %s   |   %s", label, fps, pingStr, os.date("%H:%M:%S"))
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
-- Keybind List Overlay (with Pin Toggle & Live Status)
--==============================================================================

function ModernUI:CreateKeybindList(titleText)
	local pinned = false
	local panel = create("Frame", {
		Name = "KeybindList",
		Position = UDim2.new(0, 20, 0.5, -90),
		Size = UDim2.new(0, 250, 0, 44),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = self.Theme.Background,
		Parent = self.ScreenGui,
	})
	addCorner(panel, 10)
	local stroke = addStroke(panel, self.Theme.Stroke, 1)
	self:_bindTheme(panel, "BackgroundColor3", "Background")
	self:_bindTheme(stroke, "Color", "Stroke")

	local header = create("Frame", {
		Size = UDim2.new(1, 0, 0, 36),
		BackgroundTransparency = 1,
		Parent = panel,
	}, {
		create("TextLabel", {
			Position = UDim2.new(0, 14, 0, 0),
			Size = UDim2.new(1, -54, 1, 0),
			BackgroundTransparency = 1,
			Text = titleText or "Keybind list",
			TextColor3 = self.Theme.Text,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
		}),
	})

	local pinBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.new(0, 24, 0, 20),
		BackgroundColor3 = self.Theme.Element,
		Text = "Pin",
		TextColor3 = self.Theme.SubText,
		Font = Enum.Font.GothamMedium,
		TextSize = 10,
		AutoButtonColor = false,
		Parent = header,
	})
	addCorner(pinBtn, 4)

	pinBtn.MouseButton1Click:Connect(function()
		pinned = not pinned
		pinBtn.TextColor3 = pinned and self.Theme.Accent or self.Theme.SubText
	end)

	-- Column Headers
	create("Frame", {
		Position = UDim2.new(0, 0, 0, 34),
		Size = UDim2.new(1, 0, 0, 20),
		BackgroundTransparency = 1,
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
		}),
		create("TextLabel", {
			Position = UDim2.new(0.55, 0, 0, 0),
			Size = UDim2.new(0.25, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "Hotkey",
			TextColor3 = self.Theme.SubText,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
		}),
		create("TextLabel", {
			Position = UDim2.new(0.8, 0, 0, 0),
			Size = UDim2.new(0.2, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "Status",
			TextColor3 = self.Theme.SubText,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right,
		}),
	})

	local list = create("Frame", {
		Position = UDim2.new(0, 0, 0, 54),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = panel,
	}, {
		create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) }),
		create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14), PaddingBottom = UDim.new(0, 10) }),
	})

	makeDraggable(header, panel, self._track, function()
		return not pinned
	end)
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
	for _, kb in ipairs(self.Keybinds) do
		if kb.Key then
			create("Frame", {
				Size = UDim2.new(1, 0, 0, 22),
				BackgroundTransparency = 1,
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
				}),
				create("TextLabel", {
					Position = UDim2.new(0.55, 0, 0, 0),
					Size = UDim2.new(0.25, 0, 1, 0),
					BackgroundTransparency = 1,
					Text = bindLabel(kb.Key),
					TextColor3 = kb.Active and self.Theme.Accent or self.Theme.SubText,
					Font = Enum.Font.GothamBold,
					TextSize = 11,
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
				}),
			})
		end
	end
end

--==============================================================================
-- Config Manager (JSON Save/Load/Delete/Export/Import)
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
	local ok, encoded = pcall(HttpService.JSONEncode, HttpService, data)
	return ok and encoded or "{}"
end

function ModernUI:ImportConfig(jsonStr)
	local ok, decoded = pcall(HttpService.JSONDecode, HttpService, jsonStr)
	if not ok or type(decoded) ~= "table" then
		return false
	end
	for flag, val in pairs(decoded) do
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

	-- Divider
	function api:AddDivider()
		local line = create("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = theme.Stroke,
			BorderSizePixel = 0,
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
			Parent = itemsContainer,
		})
		lib:_bindTheme(lbl, "TextColor3", "SubText")
		return {
			Set = function(_, newText) lbl.Text = newText end,
		}
	end

	-- Paragraph
	function api:AddParagraph(opts)
		opts = opts or {}
		local holder = create("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = theme.Element,
			Parent = itemsContainer,
		})
		addCorner(holder, 7)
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
			Parent = holder,
		})
		return {
			Set = function(_, title, content)
				if title then tLbl.Text = title end
				if content then cLbl.Text = content end
			end,
		}
	end

	-- Button
	function api:AddButton(opts)
		opts = opts or {}
		local style = opts.Style or "Default" -- "Default" | "Primary" | "Danger"
		local needConfirm = opts.Confirm == true
		local confirming = false

		local function baseColor()
			if style == "Primary" then return theme.Accent end
			if style == "Danger" then return theme.Danger end
			return theme.Element
		end

		local btn = create("TextButton", {
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = baseColor(),
			Text = opts.Name or "Button",
			TextColor3 = theme.Text,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			AutoButtonColor = false,
			Parent = itemsContainer,
		})
		addCorner(btn, 7)
		local stroke = addStroke(btn, theme.Stroke, 1)
		lib:_bindTheme(stroke, "Color", "Stroke")

		btn.MouseEnter:Connect(function()
			if style == "Default" then
				tween(btn, 0.15, { BackgroundColor3 = theme.ElementHover })
			else
				tween(btn, 0.15, { BackgroundTransparency = 0.15 })
			end
		end)
		btn.MouseLeave:Connect(function()
			tween(btn, 0.15, { BackgroundColor3 = baseColor(), BackgroundTransparency = 0 })
		end)
		btn.MouseButton1Click:Connect(function()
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

		return {
			SetText = function(_, t) btn.Text = t end,
			Button = btn,
		}
	end

	-- Toggle (Switch or Checkbox, with optional Gear Popover & Keybind)
	function api:AddToggle(opts)
		opts = opts or {}
		local state = opts.Default == true
		local flag = opts.Flag or opts.Name
		local style = opts.Style or "Switch" -- "Switch" (Past Owl) | "Checkbox" (Evenesce)

		local row = create("Frame", {
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			Parent = itemsContainer,
		})

		local titleLbl = create("TextLabel", {
			Size = UDim2.new(1, -80, 1, 0),
			BackgroundTransparency = 1,
			Text = opts.Name or "Toggle",
			TextColor3 = state and theme.Text or theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = row,
		})

		local accessories = create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 90, 1, 0),
			BackgroundTransparency = 1,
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
				Size = UDim2.new(0, 18, 0, 18),
				BackgroundColor3 = state and theme.Accent or theme.Element,
				Text = "",
				AutoButtonColor = false,
				Parent = accessories,
			})
			addCorner(switch, 5)
			addStroke(switch, theme.Stroke, 1)
			checkMark = create("TextLabel", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Text = state and "v" or "",
				TextColor3 = Color3.new(1, 1, 1),
				Font = Enum.Font.GothamBold,
				TextSize = 11,
				Parent = switch,
			})
		else
			switch = create("TextButton", {
				LayoutOrder = 10,
				Size = UDim2.new(0, 36, 0, 18),
				BackgroundColor3 = state and theme.Accent or theme.Element,
				Text = "",
				AutoButtonColor = false,
				Parent = accessories,
			})
			addCorner(switch, 9)
			knob = create("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = state and UDim2.new(1, -16, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
				Size = UDim2.new(0, 14, 0, 14),
				BackgroundColor3 = Color3.new(1, 1, 1),
				Parent = switch,
			})
			addCorner(knob, 7)
		end

		lib:_bindTheme(switch, "BackgroundColor3", "Accent", function() return state end)
		lib:_bindTheme(switch, "BackgroundColor3", "Element", function() return not state end)

		local linkedKeybindEntry = nil
		local function setState(val, silent)
			state = val == true
			lib.Flags[flag] = state
			if linkedKeybindEntry then
				linkedKeybindEntry.Active = state
				lib:_refreshKeybindList()
			end
			tween(switch, 0.18, { BackgroundColor3 = state and theme.Accent or theme.Element })
			tween(titleLbl, 0.18, { TextColor3 = state and theme.Text or theme.SubText })
			if knob then
				tween(knob, 0.18, { Position = state and UDim2.new(1, -16, 0.5, 0) or UDim2.new(0, 2, 0.5, 0) })
			elseif checkMark then
				checkMark.Text = state and "v" or ""
			end
			if not silent and opts.Callback then
				task.spawn(opts.Callback, state)
			end
		end

		switch.MouseButton1Click:Connect(function()
			setState(not state)
		end)

		local toggleObj
		toggleObj = {
			Type = "Toggle",
			Get = function() return state end,
			Set = function(a, b)
				local val = (a == toggleObj) and b or a
				setState(val)
			end,
		}

		-- Gear Popover (like ⚙ next to Aimbot in Past Owl / Evenesce)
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
				Parent = accessories,
			})
			addCorner(gearBtn, 5)
			gearBtn.MouseButton1Click:Connect(function()
				lib:_openPopupNear(gearBtn, UDim2.new(0, 240, 0, 180), function(popup)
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

		-- Inline Keybind attached to Toggle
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
				Size = UDim2.new(0, 44, 0, 18),
				BackgroundColor3 = theme.Element,
				Text = bindLabel(key),
				TextColor3 = theme.SubText,
				Font = Enum.Font.GothamMedium,
				TextSize = 10,
				AutoButtonColor = false,
				Parent = accessories,
			})
			addCorner(bindBtn, 4)

			bindBtn.MouseButton1Click:Connect(function()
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

				if not processed and matchesInput(input, key) then
					if kbEntry.Mode == "Hold" then
						setState(true)
					else
						setState(not state)
					end
					kbEntry.Active = state
					lib:_refreshKeybindList()
				end
			end))

			track(UserInputService.InputEnded:Connect(function(input)
				if kbEntry.Mode == "Hold" and matchesInput(input, key) then
					setState(false)
					kbEntry.Active = false
					lib:_refreshKeybindList()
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

	-- Single Slider (Circular Knob + Float Increment + Click-to-Edit)
	function api:AddSlider(opts)
		opts = opts or {}
		local min = opts.Min or 0
		local max = opts.Max or 100
		local step = opts.Increment or 1
		local suffix = opts.Suffix or ""
		local flag = opts.Flag or opts.Name
		local value = roundToStep(math.clamp(opts.Default or min, min, max), step)

		local container = create("Frame", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundTransparency = 1,
			Parent = itemsContainer,
		})

		create("TextLabel", {
			Size = UDim2.new(0.65, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Name or "Slider",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			Parent = container,
		})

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
			Parent = container,
		})

		local trackBtn = create("TextButton", {
			Position = UDim2.new(0, 0, 0, 24),
			Size = UDim2.new(1, 0, 0, 7),
			BackgroundColor3 = theme.Element,
			Text = "",
			AutoButtonColor = false,
			Parent = container,
		})
		addCorner(trackBtn, 4)

		local span = math.max(max - min, 1e-6)
		local fill = create("Frame", {
			Size = UDim2.new((value - min) / span, 0, 1, 0),
			BackgroundColor3 = theme.Accent,
			Parent = trackBtn,
		})
		addCorner(fill, 4)
		lib:_bindTheme(fill, "BackgroundColor3", "Accent")

		local knob = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new((value - min) / span, 0, 0.5, 0),
			Size = UDim2.new(0, 13, 0, 13),
			BackgroundColor3 = Color3.new(1, 1, 1),
			Parent = trackBtn,
		})
		addCorner(knob, 7)

		local function setValue(v, silent)
			value = roundToStep(math.clamp(tonumber(v) or min, min, max), step)
			local pct = (value - min) / span
			tween(fill, 0.08, { Size = UDim2.new(pct, 0, 1, 0) })
			tween(knob, 0.08, { Position = UDim2.new(pct, 0, 0.5, 0) })
			valBox.Text = formatNumber(value, step) .. suffix
			if flag then
				lib.Flags[flag] = value
			end
			if not silent and opts.Callback then
				task.spawn(opts.Callback, value)
			end
		end

		valBox.FocusLost:Connect(function()
			local num = tonumber((valBox.Text:gsub("[^%d%.%-]", "")))
			setValue(num or value)
		end)

		local dragging = false
		local function updateFromPointer()
			local pct = math.clamp((UserInputService:GetMouseLocation().X - trackBtn.AbsolutePosition.X) / math.max(trackBtn.AbsoluteSize.X, 1), 0, 1)
			setValue(min + span * pct)
		end

		trackBtn.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				updateFromPointer()
			end
		end)
		track(UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end))
		track(UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				updateFromPointer()
			end
		end))

		local sliderObj
		sliderObj = {
			Type = "Slider",
			Get = function() return value end,
			Set = function(a, b)
				local v = (a == sliderObj) and b or a
				setValue(v)
			end,
		}
		if flag then
			lib.Flags[flag] = value
			lib.Options[flag] = sliderObj
		end
		return sliderObj
	end

	-- Dual-Handle Range Slider (2 circular handles like Past Owl)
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
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundTransparency = 1,
			Parent = itemsContainer,
		})

		create("TextLabel", {
			Size = UDim2.new(0.55, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Name or "Range",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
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
			Parent = container,
		})

		local trackBtn = create("TextButton", {
			Position = UDim2.new(0, 0, 0, 24),
			Size = UDim2.new(1, 0, 0, 7),
			BackgroundColor3 = theme.Element,
			Text = "",
			AutoButtonColor = false,
			Parent = container,
		})
		addCorner(trackBtn, 4)

		local span = math.max(max - min, 1e-6)
		local fill = create("Frame", {
			Position = UDim2.new((low - min) / span, 0, 0, 0),
			Size = UDim2.new((high - low) / span, 0, 1, 0),
			BackgroundColor3 = theme.Accent,
			Parent = trackBtn,
		})
		addCorner(fill, 4)
		lib:_bindTheme(fill, "BackgroundColor3", "Accent")

		local lowKnob = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new((low - min) / span, 0, 0.5, 0),
			Size = UDim2.new(0, 13, 0, 13),
			BackgroundColor3 = Color3.new(1, 1, 1),
			Parent = trackBtn,
		})
		addCorner(lowKnob, 7)

		local highKnob = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new((high - min) / span, 0, 0.5, 0),
			Size = UDim2.new(0, 13, 0, 13),
			BackgroundColor3 = Color3.new(1, 1, 1),
			Parent = trackBtn,
		})
		addCorner(highKnob, 7)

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
			if flag then
				lib.Flags[flag] = { low, high }
			end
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

		local rangeObj
		rangeObj = {
			Type = "RangeSlider",
			Get = function() return { low, high } end,
			Set = function(a, b, c)
				if a == rangeObj then
					setRange(b, c)
				else
					setRange(a, b)
				end
			end,
		}
		if flag then
			lib.Flags[flag] = { low, high }
			lib.Options[flag] = rangeObj
		end
		return rangeObj
	end

	-- Dropdown (Single & Multi-Select)
	function api:AddDropdown(opts)
		opts = opts or {}
		local optionsList = opts.Options or {}
		local multi = opts.Multi == true
		local flag = opts.Flag or opts.Name
		local open = false
		local selected = multi and {} or (opts.Default or optionsList[1] or "None")
		if multi and type(opts.Default) == "table" then
			for _, v in ipairs(opts.Default) do
				selected[v] = true
			end
		end

		local holder = create("Frame", {
			Size = UDim2.new(1, 0, 0, 48),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Parent = itemsContainer,
		})

		create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Name or "Dropdown",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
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
			Size = UDim2.new(1, 0, 0, 28),
			BackgroundColor3 = theme.Element,
			Text = "",
			AutoButtonColor = false,
			Parent = holder,
		})
		addCorner(dropBtn, 6)
		addStroke(dropBtn, theme.Stroke, 1)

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
			Parent = dropBtn,
		})

		local arrow = create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 12, 0, 12),
			BackgroundTransparency = 1,
			Text = "v",
			TextColor3 = theme.SubText,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			Parent = dropBtn,
		})

		local listFrame = create("ScrollingFrame", {
			Position = UDim2.new(0, 0, 0, 52),
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundColor3 = theme.Element,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = theme.Stroke,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
			Parent = holder,
		}, {
			create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }),
			create("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
		})
		addCorner(listFrame, 6)
		addStroke(listFrame, theme.Stroke, 1)

		local optButtons = {}
		local function refreshOptions()
			for _, b in ipairs(optButtons) do
				b:Destroy()
			end
			table.clear(optButtons)

			for _, opt in ipairs(optionsList) do
				local isSel = multi and (selected[opt] == true) or (selected == opt)
				local optBtn = create("TextButton", {
					Size = UDim2.new(1, 0, 0, 24),
					BackgroundColor3 = theme.ElementHover,
					BackgroundTransparency = isSel and 0.4 or 1,
					Text = "  " .. tostring(opt),
					TextColor3 = isSel and theme.Accent or theme.Text,
					Font = isSel and Enum.Font.GothamMedium or Enum.Font.Gotham,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					AutoButtonColor = false,
					Parent = listFrame,
				})
				addCorner(optBtn, 4)
				table.insert(optButtons, optBtn)

				optBtn.MouseButton1Click:Connect(function()
					if multi then
						selected[opt] = not selected[opt] or nil
						dropLabel.Text = displayText()
						refreshOptions()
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
						listFrame.Visible = false
						arrow.Text = "v"
						refreshOptions()
						if flag then lib.Flags[flag] = selected end
						if opts.Callback then
							task.spawn(opts.Callback, selected)
						end
					end
				end)
			end
		end

		refreshOptions()

		dropBtn.MouseButton1Click:Connect(function()
			open = not open
			arrow.Text = open and "^" or "v"
			local targetH = math.min(#optionsList * 26 + 8, 140)
			if open then
				listFrame.Size = UDim2.new(1, 0, 0, targetH)
				listFrame.Visible = true
			else
				listFrame.Visible = false
			end
		end)

		local dropObj
		dropObj = {
			Type = "Dropdown",
			Get = function() return selected end,
			Set = function(a, b)
				local val = (a == dropObj) and b or a
				if multi and type(val) == "table" then
					table.clear(selected)
					for k, v in pairs(val) do
						if type(k) == "number" then
							selected[v] = true
						elseif v then
							selected[k] = true
						end
					end
				else
					selected = val
				end
				dropLabel.Text = displayText()
				refreshOptions()
				if flag then lib.Flags[flag] = selected end
				if opts.Callback then
					task.spawn(opts.Callback, selected)
				end
			end,
			Refresh = function(_, newList)
				optionsList = newList or {}
				refreshOptions()
			end,
		}
		if flag then
			lib.Flags[flag] = selected
			lib.Options[flag] = dropObj
		end
		return dropObj
	end

	-- ColorPicker (Full HSV Square + Hue Bar + Alpha Bar + Hex Input)
	function api:AddColorPicker(opts)
		opts = opts or {}
		local color = opts.Default or Color3.fromRGB(225, 72, 82)
		local alpha = opts.Alpha or 1
		local flag = opts.Flag or opts.Name
		local h, s, v = Color3.toHSV(color)

		local row = create("Frame", {
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			Parent = itemsContainer,
		})

		create("TextLabel", {
			Size = UDim2.new(1, -40, 1, 0),
			BackgroundTransparency = 1,
			Text = opts.Name or "Color",
			TextColor3 = theme.Text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			Parent = row,
		})

		local swatch = create("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 22, 0, 22),
			BackgroundColor3 = color,
			Text = "",
			AutoButtonColor = false,
			Parent = row,
		})
		addCorner(swatch, 11)
		addStroke(swatch, theme.Stroke, 1.5)

		local function setColor(newCol, newAlpha, silent)
			color = newCol
			alpha = newAlpha or alpha
			h, s, v = Color3.toHSV(color)
			swatch.BackgroundColor3 = color
			if flag then
				lib.Flags[flag] = color
			end
			if not silent and opts.Callback then
				task.spawn(opts.Callback, color, alpha)
			end
		end

		swatch.MouseButton1Click:Connect(function()
			lib:_openPopupNear(swatch, UDim2.new(0, 220, 0, 226), function(popup)
				-- SV Square
				local svBox = create("TextButton", {
					Position = UDim2.new(0, 12, 0, 12),
					Size = UDim2.new(1, -24, 0, 130),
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
				}, {
					create("UIGradient", {
						Transparency = NumberSequence.new(0, 1),
					}),
				})
				addCorner(whiteLayer, 6)

				local blackLayer = create("Frame", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(0, 0, 0),
					ZIndex = 63,
					Parent = svBox,
				}, {
					create("UIGradient", {
						Rotation = 90,
						Transparency = NumberSequence.new(1, 0),
					}),
				})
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

				-- Hue Slider
				local hueBar = create("TextButton", {
					Position = UDim2.new(0, 12, 0, 152),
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

				-- Hex Input Box
				local hexBox = create("TextBox", {
					Position = UDim2.new(0, 12, 0, 176),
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

				local function syncUI()
					svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
					svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
					hueKnob.Position = UDim2.new(h, 0, 0.5, 0)
					hexBox.Text = colorToHex(color)
				end

				local dragSV, dragHue = false, false
				local function updateSV()
					local pos = UserInputService:GetMouseLocation()
					s = math.clamp((pos.X - svBox.AbsolutePosition.X) / math.max(svBox.AbsoluteSize.X, 1), 0, 1)
					v = 1 - math.clamp((pos.Y - svBox.AbsolutePosition.Y) / math.max(svBox.AbsoluteSize.Y, 1), 0, 1)
					color = Color3.fromHSV(h, s, v)
					swatch.BackgroundColor3 = color
					syncUI()
					if flag then lib.Flags[flag] = color end
					if opts.Callback then task.spawn(opts.Callback, color, alpha) end
				end

				local function updateHue()
					local pos = UserInputService:GetMouseLocation()
					h = math.clamp((pos.X - hueBar.AbsolutePosition.X) / math.max(hueBar.AbsoluteSize.X, 1), 0, 0.999)
					color = Color3.fromHSV(h, s, v)
					swatch.BackgroundColor3 = color
					syncUI()
					if flag then lib.Flags[flag] = color end
					if opts.Callback then task.spawn(opts.Callback, color, alpha) end
				end

				svBox.InputBegan:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
						dragSV = true
						updateSV()
					end
				end)
				hueBar.InputBegan:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
						dragHue = true
						updateHue()
					end
				end)

				local c1 = UserInputService.InputEnded:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
						dragSV = false
						dragHue = false
					end
				end)
				local c2 = UserInputService.InputChanged:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
						if dragSV then updateSV() elseif dragHue then updateHue() end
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

		local cpObj
		cpObj = {
			Type = "ColorPicker",
			Get = function() return color, alpha end,
			Set = function(x, y, z)
				if x == cpObj then
					setColor(y, z)
				else
					setColor(x, y)
				end
			end,
		}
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
			Size = UDim2.new(1, 0, 0, 48),
			BackgroundTransparency = 1,
			Parent = itemsContainer,
		})

		create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = opts.Name or "Input",
			TextColor3 = theme.SubText,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			Parent = holder,
		})

		local box = create("TextBox", {
			Position = UDim2.new(0, 0, 0, 20),
			Size = UDim2.new(1, 0, 0, 28),
			BackgroundColor3 = theme.Element,
			PlaceholderText = opts.Placeholder or "Type here...",
			PlaceholderColor3 = theme.SubText,
			Text = opts.Default or "",
			TextColor3 = theme.Text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			ClearTextOnFocus = opts.ClearOnFocus == true,
			Parent = holder,
		})
		addCorner(box, 6)
		addStroke(box, theme.Stroke, 1)

		box.FocusLost:Connect(function(enterPressed)
			if numeric then
				box.Text = box.Text:gsub("[^%d%.%-]", "")
			end
			if flag then
				lib.Flags[flag] = box.Text
			end
			if opts.Callback then
				task.spawn(opts.Callback, box.Text, enterPressed)
			end
		end)

		local inputObj
		inputObj = {
			Type = "Input",
			Get = function() return box.Text end,
			Set = function(a, b)
				local t = (a == inputObj) and b or a
				box.Text = tostring(t or "")
				if flag then lib.Flags[flag] = box.Text end
			end,
		}
		if flag then
			lib.Flags[flag] = box.Text
			lib.Options[flag] = inputObj
		end
		return inputObj
	end

	-- Keybind (Standalone)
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
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			Parent = itemsContainer,
		})

		create("TextLabel", {
			Size = UDim2.new(0.55, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = kbEntry.Name,
			TextColor3 = theme.Text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			Parent = row,
		})

		local bindBtn = create("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 74, 0, 22),
			BackgroundColor3 = theme.Element,
			Text = bindLabel(key),
			TextColor3 = theme.SubText,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			AutoButtonColor = false,
			Parent = row,
		})
		addCorner(bindBtn, 5)
		addStroke(bindBtn, theme.Stroke, 1)

		bindBtn.MouseButton1Click:Connect(function()
			listening = true
			bindBtn.Text = "..."
		end)

		-- Right click cycles mode (Toggle -> Hold -> Always)
		bindBtn.MouseButton2Click:Connect(function()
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

			if not processed and mode ~= "Always" and matchesInput(input, key) then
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
			if mode == "Hold" and matchesInput(input, key) then
				kbEntry.Active = false
				lib:_refreshKeybindList()
				if opts.Callback then
					task.spawn(opts.Callback, false)
				end
			end
		end))

		local kbObj
		kbObj = {
			Type = "Keybind",
			Get = function() return key, mode end,
			Set = function(x, y, z)
				local k, m = x, y
				if x == kbObj then
					k, m = y, z
				end
				key = k
				if m then mode = m end
				kbEntry.Key = key
				kbEntry.Mode = mode
				bindBtn.Text = bindLabel(key)
				lib:_refreshKeybindList()
			end,
		}
		if flag then
			lib.Options[flag] = kbObj
		end
		return kbObj
	end

	return api
end

--==============================================================================
-- Tabs, Sub-Tabs & Dual-Column Sections
--==============================================================================

function ModernUI:CreateTab(name, iconText)
	local tab = {
		Name = name,
		Library = self,
		SubTabs = {},
		_ActiveSubTab = nil,
	}

	local isCompact = self.SidebarStyle == "Compact"
	local btn = create("TextButton", {
		Name = name,
		Size = isCompact and UDim2.new(0, 40, 0, 40) or UDim2.new(1, 0, 0, 34),
		BackgroundColor3 = self.Theme.Element,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = self.TabContainer,
	})
	addCorner(btn, 8)

	local activeIndicator = create("Frame", {
		Position = UDim2.new(0, 0, 0.2, 0),
		Size = UDim2.new(0, 3, 0.6, 0),
		BackgroundColor3 = self.Theme.Accent,
		Visible = false,
		Parent = btn,
	})
	addCorner(activeIndicator, 2)
	self:_bindTheme(activeIndicator, "BackgroundColor3", "Accent")

	local btnLabel = create("TextLabel", {
		Position = isCompact and UDim2.new(0, 0, 0, 0) or UDim2.new(0, 14, 0, 0),
		Size = isCompact and UDim2.new(1, 0, 1, 0) or UDim2.new(1, -20, 1, 0),
		BackgroundTransparency = 1,
		Text = isCompact and (iconText or string.sub(name, 1, 2):upper()) or ((iconText and (iconText .. "  ") or "") .. name),
		TextColor3 = self.Theme.SubText,
		Font = Enum.Font.GothamMedium,
		TextSize = isCompact and 12 or 13,
		TextXAlignment = isCompact and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
		Parent = btn,
	})

	local function createTwoColumnPage()
		local page = create("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = self.Theme.Stroke,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
			Parent = self.ContentArea,
		}, {
			create("UIPadding", { PaddingTop = UDim.new(0, 16), PaddingBottom = UDim.new(0, 16), PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18) }),
		})

		local leftCol = create("Frame", {
			Name = "Left",
			Size = UDim2.new(0.5, -8, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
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
	tab._Indicator = activeIndicator

	local function updateHeaderForTab()
		if #tab.SubTabs > 0 and tab._ActiveSubTab then
			self.HeaderTitle.Text = name .. "  /  " .. tab._ActiveSubTab.Name
			self.SubTabDropdownBtn.Visible = true
			self.SubTabDropdownText.Text = tab._ActiveSubTab.Name
		else
			self.HeaderTitle.Text = name
			self.SubTabDropdownBtn.Visible = false
		end
	end

	local function selectTab()
		self:_closePopup()
		for _, other in ipairs(self.Tabs) do
			other._DefaultPage.Visible = false
			for _, st in ipairs(other.SubTabs) do
				st._Page.Visible = false
			end
			other._Indicator.Visible = false
			tween(other._Button, 0.18, { BackgroundTransparency = 1 })
			tween(other._Label, 0.18, { TextColor3 = self.Theme.SubText })
		end

		if #tab.SubTabs > 0 then
			if not tab._ActiveSubTab then
				tab._ActiveSubTab = tab.SubTabs[1]
			end
			tab._ActiveSubTab._Page.Visible = true
		else
			defaultPage.Visible = true
		end

		activeIndicator.Visible = true
		tween(btn, 0.18, { BackgroundTransparency = 0.25 })
		tween(btnLabel, 0.18, { TextColor3 = self.Theme.Text })
		self.ActiveTab = tab
		updateHeaderForTab()

		if self.SearchBox and self.SearchBox.Text ~= "" then
			self:_applySearchFilter(self.SearchBox.Text)
		end
	end

	-- Wire Header SubTab Dropdown
	if not self._subDropWired then
		self._subDropWired = true
		self.SubTabDropdownBtn.MouseButton1Click:Connect(function()
			local active = self.ActiveTab
			if not active or #active.SubTabs == 0 then
				return
			end
			self:_openPopupNear(self.SubTabDropdownBtn, UDim2.new(0, 160, 0, #active.SubTabs * 28 + 12), function(popup)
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
						st._Page.Visible = true
						updateHeaderForTab()
						self:_closePopup()
					end)
				end
			end)
		end)
	end

	btn.MouseButton1Click:Connect(selectTab)
	table.insert(self.Tabs, tab)
	if #self.Tabs == 1 then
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
			Parent = parentCol,
		})
		addCorner(sectionFrame, 10)
		local secStroke = addStroke(sectionFrame, theme.Stroke, 1)
		self:_bindTheme(sectionFrame, "BackgroundColor3", "Section")
		self:_bindTheme(secStroke, "Color", "Stroke")

		local secHeader = create("TextButton", {
			Size = UDim2.new(1, 0, 0, 32),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Parent = sectionFrame,
		})

		local secTitle = create("TextLabel", {
			Position = UDim2.new(0, 14, 0, 8),
			Size = UDim2.new(1, -40, 0, 18),
			BackgroundTransparency = 1,
			Text = sectionName,
			TextColor3 = theme.Text,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			Parent = secHeader,
		})
		self:_bindTheme(secTitle, "TextColor3", "Text")

		local items = create("Frame", {
			Name = "Items",
			Position = UDim2.new(0, 0, 0, 34),
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Parent = sectionFrame,
		}, {
			create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }),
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

	-- CreateSubTab (optional, enables Top-Right Dropdown & Breadcrumb)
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
				page.Visible = true
				updateHeaderForTab()
			end
		end
		function subTab:CreateSection(sectionName, side, collapsible)
			return buildSectionIn(leftC, rightC, sectionName, side, collapsible)
		end
		return subTab
	end

	-- Direct CreateSection (when no SubTabs are used)
	function tab:CreateSection(sectionName, side, collapsible)
		return buildSectionIn(defaultLeft, defaultRight, sectionName, side, collapsible)
	end

	return tab
end

--==============================================================================
-- Built-in Ready-to-Use Settings & Config Tab Helper
--==============================================================================

function ModernUI:BuildSettingsTab(tabName)
	local tab = self:CreateTab(tabName or "Settings", "ST")
	local themeSec = tab:CreateSection("Appearance & Theme", "Left")
	local configSec = tab:CreateSection("Configuration", "Right")
	local hudSec = tab:CreateSection("Interface & HUD", "Left")

	local themeNames = {}
	for k in pairs(ModernUI.Themes) do
		table.insert(themeNames, k)
	end
	table.sort(themeNames)

	themeSec:AddDropdown({
		Name = "Theme Preset",
		Options = themeNames,
		Default = "Evenesce",
		Callback = function(selected)
			self:SetTheme(selected)
		end,
	})

	themeSec:AddColorPicker({
		Name = "Accent Color",
		Default = self.Theme.Accent,
		Callback = function(c)
			self:SetAccent(c)
		end,
	})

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

	hudSec:AddButton({
		Name = "Unload Interface",
		Style = "Danger",
		Confirm = true,
		Callback = function()
			self:Destroy()
		end,
	})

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
			self:Notify({
				Title = "Config",
				Content = ok and ("Loaded '" .. cfgName .. "'") or ("Config '" .. cfgName .. "' not found"),
				Duration = 2.5,
			})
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
