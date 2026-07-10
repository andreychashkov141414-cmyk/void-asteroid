-- =======================================================
-- OFFICIAL RELEASE: VOID ASTEROID GLOBAL SYSTEM (v1.0)
-- =======================================================
local P = game:GetService("Players")
local R = game:GetService("RunService")
local U = game:GetService("UserInputService")
local T = game:GetService("TweenService")

-- ... (весь остальной конфиг и инициализация frame из Части 1)

local Config = {
	pl = P.LocalPlayer,
	cam = workspace.CurrentCamera,
	flySp = 60,
	isFly = false,
	isTor = false,
	orbitAn = 0,
	flyC = nil,
	torC = nil,
	antiG = nil,
	noclC = nil,
	heldParts = {},
	TorRadius = 30,
	TorSpeed = 0.9,
	TorHeight = 6,
	isAutoLock = false, 
	useCtrl = true,     
	customTarget = nil, 
	currentTargetHighlight = nil,
	bFly = nil,
	bTor = nil,
	bAutoLock = nil, 
	bUseCtrl = nil,     
	isZenMode = false,
	elementsToHide = {},
	currentTab = "Main",
	
	-- НАСТРОЙКИ СИСТЕМЫ ЖИВЫХ ОБОЕВ (v8.6)
	activeTheme = "Void",
	themeSettings = {
		Void = {
			FrameBg = Color3.fromRGB(8, 8, 10),
			StrokeColor = Color3.fromRGB(0, 255, 120),
			ParticleColor = Color3.fromRGB(255, 255, 255),
			DirX = 0.5, DirY = 0,
			Type = "Star", Amount = 25
		},
		Vulcan = {
			FrameBg = Color3.fromRGB(14, 6, 6),
			StrokeColor = Color3.fromRGB(255, 60, 0),
			ParticleColor = Color3.fromRGB(255, 100, 0),
			DirX = 0, DirY = -1.2,
			Type = "LavaCube", Amount = 30
		},
		Storm = {
			FrameBg = Color3.fromRGB(6, 10, 16),
			StrokeColor = Color3.fromRGB(0, 160, 255),
			ParticleColor = Color3.fromRGB(120, 180, 255),
			DirX = 1.8, DirY = 1.2,
			Type = "StormLine", Amount = 35
		},
		Blizzard = { -- НОВАЯ ТЕМА: Снежная буря
			FrameBg = Color3.fromRGB(12, 14, 18),
			StrokeColor = Color3.fromRGB(230, 245, 255),
			ParticleColor = Color3.fromRGB(255, 255, 255),
			DirX = 0.4, DirY = 0.8,
			Type = "Snow", Amount = 30
		}
	}
}

-- Полный сброс предыдущих интерфейсов
local oldGui = Config.pl:WaitForChild("PlayerGui"):FindFirstChild("VoidAsteroid_v5")
if oldGui then oldGui:Destroy() end

local gui = Instance.new("ScreenGui", Config.pl:WaitForChild("PlayerGui"))
gui.Name, gui.ResetOnSpawn = "VoidAsteroid_v5", false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 240, 0, 260)
frame.Position = UDim2.new(0.02, 0, 0.4, 0)
frame.BackgroundColor3 = Config.themeSettings.Void.FrameBg
frame.BackgroundTransparency = 1 
frame.Active, frame.ClipsDescendants = true, true

local frameCorner = Instance.new("UICorner", frame)
frameCorner.CornerRadius = UDim.new(0, 5)

local stroke = Instance.new("UIStroke", frame)
stroke.Color = Config.themeSettings.Void.StrokeColor
stroke.Thickness = 1.0
stroke.Transparency = 1



-- =======================================================
-- ЧАСТЬ 2 ИЗ 7 (v8.6): ОСНОВНЫЕ КОМПОНЕНТЫ И СПЛЕШ-ЭКРАН
-- =======================================================
local sidebar = Instance.new("Frame", frame)
sidebar.Size = UDim2.new(1, 0, 0, 35)
sidebar.BackgroundColor3 = Color3.fromRGB(15, 16, 22)
sidebar.BackgroundTransparency = 1
table.insert(Config.elementsToHide, sidebar)

local sidebarStroke = Instance.new("UIStroke", sidebar)
sidebarStroke.Color = Color3.fromRGB(25, 27, 35)
sidebarStroke.Thickness = 1
sidebarStroke.Transparency = 1

local logo = Instance.new("TextLabel", sidebar)
logo.Size = UDim2.new(0, 110, 1, 0)
logo.Position = UDim2.new(0, 8, 0, 0)
logo.BackgroundTransparency = 1
logo.Text = "★ VOID ASTEROID"
logo.TextColor3 = Config.themeSettings.Void.StrokeColor
logo.Font = Enum.Font.Code
logo.TextSize = 11
logo.TextXAlignment = Enum.TextXAlignment.Left
logo.TextTransparency = 1
table.insert(Config.elementsToHide, logo)

local container = Instance.new("Frame", frame)
container.Size = UDim2.new(1, -12, 1, -45)
container.Position = UDim2.new(0, 6, 0, 40)
container.BackgroundTransparency = 1

Config.isOpen = true

local tabs = {
	Main = Instance.new("Frame", container),
	Settings = Instance.new("Frame", container)
}

for name, tFrame in pairs(tabs) do
	tFrame.Size = UDim2.new(1, 0, 1, 0)
	tFrame.BackgroundTransparency = 1
	tFrame.Visible = (name == "Main")
end

local zenBtn = Instance.new("TextButton", sidebar)
zenBtn.Size = UDim2.new(0, 20, 0, 20)
zenBtn.Position = UDim2.new(1, -26, 0.5, -10)
zenBtn.BackgroundColor3 = Color3.fromRGB(25, 27, 38)
zenBtn.BackgroundTransparency = 1
zenBtn.Text = "★"
zenBtn.TextColor3 = Config.themeSettings.Void.StrokeColor
zenBtn.Font = Enum.Font.Code
zenBtn.TextSize = 11
zenBtn.ZIndex = 6

local zenCorner = Instance.new("UICorner", zenBtn)
zenCorner.CornerRadius = UDim.new(0, 4)
local zenStroke = Instance.new("UIStroke", zenBtn)
zenStroke.Color = Config.themeSettings.Void.StrokeColor
zenStroke.Thickness = 1
zenStroke.Transparency = 1
zenBtn.TextTransparency = 1

task.spawn(function()
	task.wait(2.4)
	local ti = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	T:Create(zenBtn, ti, {BackgroundTransparency = 0.2}):Play()
	T:Create(zenBtn, ti, {TextTransparency = 0}):Play()
	T:Create(zenStroke, ti, {Transparency = 0}):Play()
end)

-- Сплеш-экран (Заставка загрузки под мини-размер)
local splash = Instance.new("Frame", gui)
splash.Size = UDim2.new(0, 220, 0, 120)
splash.Position = UDim2.new(0.5, -110, 0.5, -60)
splash.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
splash.ClipsDescendants = true
splash.ZIndex = 500
Instance.new("UICorner", splash).CornerRadius = UDim.new(0, 5)

local splashStroke = Instance.new("UIStroke", splash)
splashStroke.Color = Config.themeSettings.Void.StrokeColor
splashStroke.Thickness = 1.0

local splashText = Instance.new("TextLabel", splash)
splashText.Size = UDim2.new(1, 0, 0, 30)
splashText.Position = UDim2.new(0, 0, 0, 20)
splashText.BackgroundTransparency = 1
splashText.Text = "★ VOID ASTEROID ★"
splashText.TextColor3 = Config.themeSettings.Void.StrokeColor
splashText.Font = Enum.Font.Code
splashText.TextSize = 14
splashText.ZIndex = 505

local splashSub = Instance.new("TextLabel", splash)
splashSub.Size = UDim2.new(1, 0, 0, 20)
splashSub.Position = UDim2.new(0, 0, 0, 50)
splashSub.BackgroundTransparency = 1
splashSub.Text = "LAUNCHING GLOBAL SYSTEM v1.0..."
splashSub.TextColor3 = Color3.fromRGB(120, 125, 140)
splashSub.Font = Enum.Font.Code
splashSub.TextSize = 8
splashSub.ZIndex = 505

local meteorContainer = Instance.new("Frame", splash)
meteorContainer.Size = UDim2.new(0, 95, 0, 14)
meteorContainer.Position = UDim2.new(0, -105, 0, 85)
meteorContainer.BackgroundTransparency = 1
meteorContainer.ZIndex = 510

local meteorHead = Instance.new("Frame", meteorContainer)
meteorHead.Size = UDim2.new(0, 14, 0, 14)
meteorHead.Position = UDim2.new(1, -14, 0, 0)
meteorHead.BackgroundColor3 = Color3.fromRGB(139, 69, 19)
meteorHead.BorderSizePixel = 0
meteorHead.ZIndex = 512

local m_p1 = Instance.new("Frame", meteorHead)
m_p1.Size, m_p1.Position = UDim2.new(0, 4, 0, 4), UDim2.new(0, 2, 0, 2)
m_p1.BackgroundColor3, m_p1.BorderSizePixel, m_p1.ZIndex = Color3.fromRGB(0, 0, 0), 0, 513

local m_p2 = Instance.new("Frame", meteorHead)
m_p2.Size, m_p2.Position = UDim2.new(0, 4, 0, 4), UDim2.new(0, 8, 0, 8)
m_p2.BackgroundColor3, m_p2.BorderSizePixel, m_p2.ZIndex = Color3.fromRGB(0, 0, 0), 0, 513

local m_p3 = Instance.new("Frame", meteorHead)
m_p3.Size, m_p3.Position = UDim2.new(0, 2, 0, 2), UDim2.new(0, 8, 0, 2)
m_p3.BackgroundColor3, m_p3.BorderSizePixel, m_p3.ZIndex = Color3.fromRGB(0, 0, 0), 0, 513

local meteorTail = Instance.new("Frame", meteorContainer)
meteorTail.Size = UDim2.new(1, -14, 1, 0)
meteorTail.Position = UDim2.new(0, 0, 0, 0)
meteorTail.BorderSizePixel = 0
meteorTail.ZIndex = 511
local ugrad = Instance.new("UIGradient", meteorTail)
ugrad.Color = ColorSequence.new(Color3.fromRGB(75, 0, 130), Color3.fromRGB(186, 85, 211))
ugrad.Transparency = NumberSequence.new(1, 0)



-- =======================================================
-- ЧАСТЬ 3 ИЗ 7 (v8.6): ЛОГИКА ДЗЕН-РЕЖИМА И ПЕРЕКЛЮЧАТЕЛИ ВКЛАДОК
-- =======================================================
zenBtn.MouseButton1Click:Connect(function()
	if not Config.isOpen then return end
	Config.isZenMode = not Config.isZenMode
	local ti = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	
	T:Create(stroke, ti, {Transparency = Config.isZenMode and 1 or 0}):Play()
	for _, element in ipairs(Config.elementsToHide) do
		if element:IsA("TextLabel") or element:IsA("TextButton") then
			T:Create(element, ti, {TextTransparency = Config.isZenMode and 1 or 0}):Play()
		end
		if element:IsA("Frame") or element:IsA("TextButton") then
			T:Create(element, ti, {BackgroundTransparency = Config.isZenMode and 1 or 0.3}):Play()
		end
		local elementStroke = element:FindFirstChildOfClass("UIStroke")
		if elementStroke then
			T:Create(elementStroke, ti, {Transparency = Config.isZenMode and 1 or 0}):Play()
		end
	end
end)

local activeTabButton = nil
local function createTabBtn(name, x)
	local b = Instance.new("TextButton", sidebar)
	b.Size = UDim2.new(0, 45, 0, 20)
	b.Position = UDim2.new(0, x, 0.5, -10)
	b.BackgroundColor3 = (name == "Main") and Color3.fromRGB(25, 27, 38) or Color3.fromRGB(15, 16, 22)
	b.BackgroundTransparency = 1
	b.Text = name:upper()
	b.TextColor3 = (name == "Main") and Config.themeSettings[Config.activeTheme].StrokeColor or Color3.fromRGB(140, 145, 160)
	b.Font = Enum.Font.Code
	b.TextSize = 9
	b.TextTransparency = 1 

	local bStroke = Instance.new("UIStroke", b)
	bStroke.Color = (name == "Main") and Config.themeSettings[Config.activeTheme].StrokeColor or Color3.fromRGB(35, 37, 48)
	bStroke.Thickness = 1
	bStroke.Transparency = 1 
	
	if name == "Main" then activeTabButton = b end
	table.insert(Config.elementsToHide, b)
	
	task.spawn(function()
		task.wait(2.4) 
		local ti = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		T:Create(b, ti, {BackgroundTransparency = (Config.currentTab == name) and 0.2 or 1}):Play()
		T:Create(b, ti, {TextTransparency = 0}):Play() 
		T:Create(bStroke, ti, {Transparency = 0}):Play()
	end)
	
	b.MouseButton1Click:Connect(function()
		if Config.isZenMode or Config.currentTab == name or not Config.isOpen then return end
		if activeTabButton then
			T:Create(activeTabButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(15, 16, 22), BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(140, 145, 160)}):Play()
			T:Create(activeTabButton:FindFirstChildOfClass("UIStroke"), TweenInfo.new(0.2), {Color = Color3.fromRGB(35, 37, 48)}):Play()
		end
		Config.currentTab = name
		activeTabButton = b
		T:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25, 27, 38), BackgroundTransparency = 0.2, TextColor3 = Config.themeSettings[Config.activeTheme].StrokeColor}):Play()
		T:Create(bStroke, TweenInfo.new(0.2), {Color = Config.themeSettings[Config.activeTheme].StrokeColor}):Play()
		for tabName, tFrame in pairs(tabs) do tFrame.Visible = (tabName == name) end
	end)
end

createTabBtn("Main", 115)
createTabBtn("Settings", 165)



-- =======================================================
-- ЧАСТЬ 4 ИЗ 7 (v8.6): КОНСТРУКТОРЫ ЭЛЕМЕНТОВ И СЕТКА UI
-- =======================================================
local function updateToggleVisual(tFrame, dot, state)
	if Config.isZenMode then return end
	local currentStroke = Config.themeSettings[Config.activeTheme].StrokeColor
	local ti = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	T:Create(tFrame, ti, {BackgroundColor3 = state and Color3.fromRGB(0, 100, 50) or Color3.fromRGB(30, 32, 44)}):Play()
	T:Create(tFrame:FindFirstChildOfClass("UIStroke"), ti, {Color = state and currentStroke or Color3.fromRGB(50, 53, 70)}):Play()
	T:Create(dot, ti, {Position = state and UDim2.new(1, -14, 0.5, -5) or UDim2.new(0, 3, 0.5, -5), BackgroundColor3 = state and currentStroke or Color3.fromRGB(150, 155, 170)}):Play()
end

local function createToggle(txt, y, parentTab, defaultState, callback)
	local row = Instance.new("Frame", parentTab)
	row.Size = UDim2.new(1, -10, 0, 32) 
	row.Position = UDim2.new(0, 5, 0, y)
	row.BackgroundColor3 = Color3.fromRGB(18, 19, 26)
	row.BackgroundTransparency = 1 
	
	local rowCorner = Instance.new("UICorner", row)
	rowCorner.CornerRadius = UDim.new(0, 5)
	local rowStroke = Instance.new("UIStroke", row)
	rowStroke.Color = Color3.fromRGB(25, 27, 38)
	rowStroke.Thickness = 1
	rowStroke.Transparency = 1 

	local label = Instance.new("TextLabel", row)
	label.Size = UDim2.new(1, -55, 1, 0)
	label.Position = UDim2.new(0, 10, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = txt
	label.TextColor3 = Color3.fromRGB(220, 225, 240)
	label.Font = Enum.Font.Code
	label.TextSize = 11 
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextTransparency = 1

	local tFrame = Instance.new("TextButton", row)
	tFrame.Size = UDim2.new(0, 32, 0, 16)
	tFrame.Position = UDim2.new(1, -42, 0.5, -8)
	tFrame.BackgroundColor3 = defaultState and Color3.fromRGB(0, 100, 50) or Color3.fromRGB(30, 32, 44)
	tFrame.BackgroundTransparency = 1 
	tFrame.Text = ""
	
	local tfCorner = Instance.new("UICorner", tFrame)
	tfCorner.CornerRadius = UDim.new(1, 0)
	local tfStroke = Instance.new("UIStroke", tFrame)
	tfStroke.Color = defaultState and Config.themeSettings[Config.activeTheme].StrokeColor or Color3.fromRGB(50, 53, 70)
	tfStroke.Thickness = 1
	tfStroke.Transparency = 1 

	local dot = Instance.new("Frame", tFrame)
	dot.Size = UDim2.new(0, 10, 0, 10)
	dot.Position = defaultState and UDim2.new(1, -14, 0.5, -5) or UDim2.new(0, 3, 0.5, -5)
	dot.BackgroundColor3 = defaultState and Config.themeSettings[Config.activeTheme].StrokeColor or Color3.fromRGB(150, 155, 170)
	dot.BackgroundTransparency = 1 
	Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

	table.insert(Config.elementsToHide, row)
	table.insert(Config.elementsToHide, label)
	table.insert(Config.elementsToHide, tFrame)
	table.insert(Config.elementsToHide, dot)

	task.spawn(function()
		task.wait(2.4)
		local ti = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		T:Create(row, ti, {BackgroundTransparency = 0.3}):Play()
		T:Create(rowStroke, ti, {Transparency = 0}):Play()
		T:Create(label, ti, {TextTransparency = 0}):Play()
		T:Create(tFrame, ti, {BackgroundTransparency = 0}):Play()
		T:Create(tfStroke, ti, {Transparency = 0}):Play()
		T:Create(dot, ti, {BackgroundTransparency = 0}):Play()
	end)

	local state = defaultState
	tFrame.MouseButton1Click:Connect(function()
		if Config.isZenMode then return end
		state = not state
		updateToggleVisual(tFrame, dot, state)
		callback(state)
	end)
	
	return tFrame, dot
end

local function createModernSlider(txt, min, max, default, y, parentTab, callback)
	local row = Instance.new("Frame", parentTab)
	row.Size = UDim2.new(1, -10, 0, 42)
	row.Position = UDim2.new(0, 5, 0, y)
	row.BackgroundColor3 = Color3.fromRGB(18, 19, 26)
	row.BackgroundTransparency = 1 
	
	local rowCorner = Instance.new("UICorner", row)
	rowCorner.CornerRadius = UDim.new(0, 5)
	local rowStroke = Instance.new("UIStroke", row)
	rowStroke.Color = Color3.fromRGB(25, 27, 38)
	rowStroke.Thickness = 1
	rowStroke.Transparency = 1 

	local label = Instance.new("TextLabel", row)
	label.Size = UDim2.new(1, -20, 0, 18)
	label.Position = UDim2.new(0, 10, 0, 4)
	label.BackgroundTransparency = 1
	label.Text = txt .. ": " .. default
	label.TextColor3 = Color3.fromRGB(170, 175, 190)
	label.Font = Enum.Font.Code
	label.TextSize = 9
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextTransparency = 1
	
	local sFrame = Instance.new("TextButton", row)
	sFrame.Size = UDim2.new(1, -20, 0, 4)
	sFrame.Position = UDim2.new(0, 10, 0, 26)
	sFrame.BackgroundColor3 = Color3.fromRGB(35, 38, 50)
	sFrame.BackgroundTransparency = 1 
	sFrame.Text = ""
	Instance.new("UICorner", sFrame).CornerRadius = UDim.new(1, 0)
	
	local sBar = Instance.new("Frame", sFrame)
	sBar.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
	sBar.BackgroundColor3 = Config.themeSettings[Config.activeTheme].StrokeColor
	sBar.BorderSizePixel = 0
	sBar.BackgroundTransparency = 1 
	Instance.new("UICorner", sBar).CornerRadius = UDim.new(1, 0)
	
	table.insert(Config.elementsToHide, row)
	table.insert(Config.elementsToHide, label)
	table.insert(Config.elementsToHide, sFrame)
	table.insert(Config.elementsToHide, sBar)
	
	task.spawn(function()
		task.wait(2.4)
		local ti = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		T:Create(row, ti, {BackgroundTransparency = 0.3}):Play()
		T:Create(rowStroke, ti, {Transparency = 0}):Play()
		T:Create(label, ti, {TextTransparency = 0}):Play()
		T:Create(sFrame, ti, {BackgroundTransparency = 0}):Play()
		T:Create(sBar, ti, {BackgroundTransparency = 0}):Play()
	end)
	
	local activeSlider = false
	local function updateSliderPosition()
		if Config.isZenMode then return end
		local mouseX = U:GetMouseLocation().X
		local pct = math.clamp((mouseX - sFrame.AbsolutePosition.X) / sFrame.AbsoluteSize.X, 0, 1)
		sBar.Size = UDim2.new(pct, 0, 1, 0)
		local val = math.round(min + (pct * (max - min)))
		label.Text = txt .. ": " .. val
		callback(val)
	end
	
	sFrame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 and not Config.isZenMode then 
			activeSlider = true 
			frame.Draggable = false 
			updateSliderPosition() 
		end
	end)
	U.InputChanged:Connect(function(input)
		if activeSlider and input.UserInputType == Enum.UserInputType.MouseMovement then updateSliderPosition() end
	end)
	U.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then activeSlider = false frame.Draggable = true end
	end)
end



-- =======================================================
-- ЧАСТЬ 5 ИЗ 7 (v8.6): ИНИЦИАЛИЗАЦИЯ И ОБНОВЛЕННЫЙ СЕЛЕКТОР ТЕМ
-- =======================================================
local toggleFly, toggleTornado

Config.bFly, Config.bFlyDot = createToggle("FLY SYSTEM (KEY: F)", 2, tabs.Main, false, function(v) if v ~= Config.isFly then toggleFly() end end)
Config.bTor, Config.bTorDot = createToggle("ASTEROID TORNADO (KEY: X)", 38, tabs.Main, false, function(v) if v ~= Config.isTor then toggleTornado() end end)
Config.bAutoLock, Config.bAutoLockDot = createToggle("AUTO LOCK TARGET", 74, tabs.Main, false, function(v) Config.isAutoLock = v if not v then Config.customTarget = nil clearTargetHighlight() end end)
Config.bUseCtrl, Config.bUseCtrlDot = createToggle("USE CTRL FOR MANUAL LOCK", 110, tabs.Main, true, function(v) Config.useCtrl = v end)

createModernSlider("ORBIT RADIUS", 5, 100, Config.TorRadius, 2, tabs.Settings, function(v) Config.TorRadius = v end)
createModernSlider("ROTATION SPEED", 1, 20, 9, 48, tabs.Settings, function(v) Config.TorSpeed = v / 10 end)
createModernSlider("FLYING SPEED", 20, 150, Config.flySp, 94, tabs.Settings, function(v) Config.flySp = v end)

-- КОНСТРУКТОР СЕЛЕКТОРА ДЛЯ СМЕНЫ ОБОЕВ (ДОБАВЛЕН БЛИЗЗАРД)
local function createThemeSelector(y, parentTab)
	local row = Instance.new("Frame", parentTab)
	row.Size = UDim2.new(1, -10, 0, 48)
	row.Position = UDim2.new(0, 5, 0, y)
	row.BackgroundColor3 = Color3.fromRGB(18, 19, 26)
	row.BackgroundTransparency = 1
	
	local rowCorner = Instance.new("UICorner", row)
	rowCorner.CornerRadius = UDim.new(0, 5)
	local rowStroke = Instance.new("UIStroke", row)
	rowStroke.Color = Color3.fromRGB(25, 27, 38)
	rowStroke.Thickness = 1
	rowStroke.Transparency = 1

	local label = Instance.new("TextLabel", row)
	label.Size = UDim2.new(1, -20, 0, 16)
	label.Position = UDim2.new(0, 10, 0, 4)
	label.BackgroundTransparency = 1
	label.Text = "BACKGROUND LIVE WALLPAPER"
	label.TextColor3 = Color3.fromRGB(140, 145, 160)
	label.Font = Enum.Font.Code
	label.TextSize = 9
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextTransparency = 1
	
	local btnContainer = Instance.new("Frame", row)
	btnContainer.Size = UDim2.new(1, -10, 0, 20)
	btnContainer.Position = UDim2.new(0, 5, 0, 22)
	btnContainer.BackgroundTransparency = 1
	
	local themesList = {"Void", "Vulcan", "Storm", "Blizzard"}
	local buttons = {}
	
	for i, tName in ipairs(themesList) do
		local btn = Instance.new("TextButton", btnContainer)
		btn.Size = UDim2.new(0.23, 0, 1, 0)
		btn.Position = UDim2.new((i-1) * 0.25, 0, 0, 0)
		btn.BackgroundColor3 = (Config.activeTheme == tName) and Color3.fromRGB(25, 27, 38) or Color3.fromRGB(14, 15, 20)
		btn.BackgroundTransparency = 1
		btn.Text = tName:upper()
		btn.TextColor3 = (Config.activeTheme == tName) and Config.themeSettings[tName].StrokeColor or Color3.fromRGB(100, 105, 120)
		btn.Font = Enum.Font.Code
		btn.TextSize = 7
		btn.TextTransparency = 1
		
		local btnCorner = Instance.new("UICorner", btn)
		btnCorner.CornerRadius = UDim.new(0, 4)
		local btnStroke = Instance.new("UIStroke", btn)
		btnStroke.Color = (Config.activeTheme == tName) and Config.themeSettings[tName].StrokeColor or Color3.fromRGB(30, 32, 42)
		btnStroke.Thickness = 1
		btnStroke.Transparency = 1
		
		buttons[tName] = btn
		table.insert(Config.elementsToHide, btn)
		
		btn.MouseButton1Click:Connect(function()
			if Config.isZenMode or Config.activeTheme == tName then return end
			Config.activeTheme = tName
			local currentData = Config.themeSettings[tName]
			
			local ti = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			T:Create(frame, ti, {BackgroundColor3 = currentData.FrameBg}):Play()
			T:Create(stroke, ti, {Color = currentData.StrokeColor}):Play()
			T:Create(logo, ti, {TextColor3 = currentData.StrokeColor}):Play()
			T:Create(zenBtn, ti, {TextColor3 = currentData.StrokeColor}):Play()
			T:Create(zenStroke, ti, {Color = currentData.StrokeColor}):Play()
			
			if activeTabButton then
				T:Create(activeTabButton, ti, {TextColor3 = currentData.StrokeColor}):Play()
				T:Create(activeTabButton:FindFirstChildOfClass("UIStroke"), ti, {Color = currentData.StrokeColor}):Play()
			end
			
			for bName, bInstance in pairs(buttons) do
				local act = (bName == tName)
				T:Create(bInstance, ti, {BackgroundColor3 = act and Color3.fromRGB(25, 27, 38) or Color3.fromRGB(14, 15, 20), TextColor3 = act and currentData.StrokeColor or Color3.fromRGB(100, 105, 120)}):Play()
				T:Create(bInstance:FindFirstChildOfClass("UIStroke"), ti, {Color = act and currentData.StrokeColor or Color3.fromRGB(30, 32, 42)}):Play()
			end
			
			if _G.RegenParticles then _G.RegenParticles() end
		end)
	end
	
	table.insert(Config.elementsToHide, row)
	table.insert(Config.elementsToHide, label)
	
	task.spawn(function()
		task.wait(2.4)
		local ti = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		T:Create(row, ti, {BackgroundTransparency = 0.3}):Play()
		T:Create(rowStroke, ti, {Transparency = 0}):Play()
		T:Create(label, ti, {TextTransparency = 0}):Play()
		for _, bInstance in pairs(buttons) do
			T:Create(bInstance, ti, {BackgroundTransparency = 0}):Play()
			T:Create(bInstance:FindFirstChildOfClass("UIStroke"), ti, {Transparency = 0}):Play()
			T:Create(bInstance, ti, {TextTransparency = 0}):Play()
		end
	end)
end

createThemeSelector(140, tabs.Settings)



-- =======================================================
-- ЧАСТЬ 6 ИЗ 7 (v8.6): ДВИЖОК ОБОЕВ С ПОЛНЫМ УДАЛЕНИЕМ СТАТИЧНЫХ ЗВЁЗД
-- =======================================================
math.randomseed(os.time())
local movingParticles = {}
local particleContainer = Instance.new("Frame", frame)
particleContainer.Size = UDim2.new(1, 0, 1, 0)
particleContainer.BackgroundTransparency = 1
particleContainer.ZIndex = 1

_G.RegenParticles = function()
	for _, p in ipairs(movingParticles) do
		if p.instance and p.instance.Parent then p.instance:Destroy() end
	end
	movingParticles = {}
	
	local currentData = Config.themeSettings[Config.activeTheme]
	
	for i = 1, currentData.Amount do
		local element = Instance.new("Frame", particleContainer)
		local sizeVal = math.random(1, 3)
		local driftSeed = math.random(1, 100)
		
		if currentData.Type == "Star" then
			element.Size = UDim2.new(0, sizeVal, 0, sizeVal)
			element.Position = UDim2.new(math.random(), 0, math.random(), 0)
			if sizeVal == 3 then element.Size = UDim2.new(0, 2, 0, 2) end
			Instance.new("UICorner", element).CornerRadius = UDim.new(1, 0)
		elseif currentData.Type == "LavaCube" then
			element.Size = UDim2.new(0, sizeVal, 0, sizeVal)
			element.Position = UDim2.new(math.random(), 0, math.random(80, 100) / 100, 0)
		elseif currentData.Type == "StormLine" then
			element.Size = UDim2.new(0, sizeVal * 3, 0, 1)
			element.Position = UDim2.new(math.random(-20, 100) / 100, 0, math.random(-20, 100) / 100, 0)
		elseif currentData.Type == "Snow" then
			element.Size = UDim2.new(0, sizeVal + 1, 0, sizeVal + 1)
			element.Position = UDim2.new(math.random(), 0, math.random(-10, 90) / 100, 0)
			Instance.new("UICorner", element).CornerRadius = UDim.new(1, 0)
		end
		
		element.BackgroundColor3 = currentData.ParticleColor
		element.BackgroundTransparency = math.random(3, 7) / 10
		element.BorderSizePixel = 0
		element.ZIndex = 1
		
		-- ПАРАЛЛАКС: Большие частицы летят быстрее маленьких
		local sizeMultiplier = 0.4 + (sizeVal * 0.4) 
		local baseSpeed = math.random(40, 90) * sizeMultiplier
		
		table.insert(movingParticles, {
			instance = element, 
			speedX = (baseSpeed / 12000) * currentData.DirX,
			speedY = (baseSpeed / 12000) * currentData.DirY,
			type = currentData.Type,
			seed = driftSeed,
			baseSp = baseSpeed
		})
	end
end

local dragging, dragInput, dragStart, startPosition
local function updateDrag(input)
	local delta = input.Position - dragStart
	frame.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
end
frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if Config.isZenMode then return end
		dragging = true
		dragStart = input.Position
		startPosition = frame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
frame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
U.InputChanged:Connect(function(input)
	if input == dragInput and dragging then updateDrag(input) end
end)

task.spawn(function()
	local tiMeteor = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
	T:Create(meteorContainer, tiMeteor, {Position = UDim2.new(1, 15, 0, 85)}):Play()
	task.wait(1.6)
	local tiFast = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	T:Create(splashStroke, tiFast, {Transparency = 1}):Play()
	T:Create(splash, tiFast, {BackgroundTransparency = 1}):Play()
	task.wait(0.4)
	splash:Destroy()
	
	local tiMenu = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	T:Create(frame, tiMenu, {BackgroundTransparency = 0.05}):Play()
	T:Create(stroke, tiMenu, {Transparency = 0}):Play()
	T:Create(sidebar, tiMenu, {BackgroundTransparency = 0.3}):Play()
	T:Create(sidebarStroke, tiMenu, {Transparency = 0}):Play()
	T:Create(logo, tiMenu, {TextTransparency = 0}):Play()
	
	_G.RegenParticles()
end)

R.RenderStepped:Connect(function()
	local timeClock = os.clock()
	
	for _, data in ipairs(movingParticles) do
		local obj = data.instance
		if obj and obj.Parent then
			local nX = obj.Position.X.Scale + data.speedX
			local nY = obj.Position.Y.Scale + data.speedY
			
			if data.type == "Star" then
				if nX > 1.02 then nX = -0.02 nY = math.random(3, 97) / 100 end
			elseif data.type == "LavaCube" then
				if nY < -0.02 then nY = 1.02 nX = math.random(3, 97) / 100 end
				obj.BackgroundTransparency = math.clamp(0.1 + (1 - nY), 0, 1)
			elseif data.type == "StormLine" then
				if nX > 1.05 or nY > 1.05 then nX = math.random(-30, 70) / 100 nY = -0.05 end
			elseif data.type == "Snow" then
				local wave = math.sin(timeClock * 2 + data.seed) * 0.002
				nX = nX + wave
				
				if nY > 0.85 then
					obj.BackgroundTransparency = math.clamp(0.2 + ((nY - 0.85) / 0.15), 0, 1)
				end
				
				if nY > 1.02 or nX > 1.02 or nX < -0.02 then 
					nY = -0.02 
					nX = math.random() 
					obj.BackgroundTransparency = math.random(2, 6) / 10
				end
			end
			
			obj.Position = UDim2.new(nX, 0, nY, 0)
		end
	end
end)



-- =======================================================
-- ИСПРАВЛЕННАЯ ЧАСТЬ 7 ИЗ 7 (v8.6): ИСПРАВЛЕНИЕ ЛОГИКИ CTRL И ТОРНАДО
-- =======================================================

-- Поиск автоматической ближайшей цели
local function getClosestTarget(myRoot)
	local closestPlayer, shortestDistance = nil, 50
	for _, v in ipairs(P:GetPlayers()) do
		if v ~= Config.pl and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then
			local dist = (v.Character.HumanoidRootPart.Position - myRoot.Position).Magnitude
			if dist < shortestDistance then shortestDistance = dist closestPlayer = v.Character.HumanoidRootPart end
		end
	end
	return closestPlayer
end

local function clearTargetHighlight()
	if Config.currentTargetHighlight then Config.currentTargetHighlight:Destroy() Config.currentTargetHighlight = nil end
end

-- Функция FLY
function toggleFly()
	Config.isFly = not Config.isFly 
	updateToggleVisual(Config.bFly, Config.bFlyDot, Config.isFly)
	local char = Config.pl.Character or Config.pl.CharacterAdded:Wait()
	local r, hum = char:WaitForChild("HumanoidRootPart"), char:WaitForChild("Humanoid")
	if Config.isFly then
		hum.PlatformStand = true
		Config.antiG = Instance.new("BodyVelocity", r)
		Config.antiG.Velocity, Config.antiG.MaxForce = Vector3.zero, Vector3.new(math.huge, math.huge, math.huge)
		local curR = r.CFrame.Rotation
		Config.noclC = R.Stepped:Connect(function()
			local c = Config.pl.Character
			if c then
				for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
			end
		end)
		Config.flyC = R.RenderStepped:Connect(function(dt)
			local camCF, mDir = Config.cam.CFrame, Vector3.zero
			if U:IsKeyDown(Enum.KeyCode.W) then mDir = mDir + camCF.LookVector end
			if U:IsKeyDown(Enum.KeyCode.S) then mDir = mDir - camCF.LookVector end
			if U:IsKeyDown(Enum.KeyCode.A) then mDir = mDir + -camCF.RightVector end
			if U:IsKeyDown(Enum.KeyCode.D) then mDir = mDir + camCF.RightVector end
			if U:IsKeyDown(Enum.KeyCode.Space) then mDir = mDir + Vector3.new(0, 1, 0) end
			if U:IsKeyDown(Enum.KeyCode.LeftShift) then mDir = mDir - Vector3.new(0, 1, 0) end
			r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
			if mDir.Magnitude > 0 then
				local flat = Vector3.new(mDir.X, 0, mDir.Z)
				if flat.Magnitude > 0 then curR = CFrame.new(Vector3.zero, flat).Rotation end
				r.CFrame = CFrame.new(r.Position + (mDir.Unit * Config.flySp * dt)) * curR
			else
				r.CFrame = CFrame.new(r.Position) * curR
			end
		end)
	else
		if Config.flyC then Config.flyC:Disconnect() Config.flyC = nil end
		if Config.noclC then Config.noclC:Disconnect() Config.noclC = nil end
		if Config.antiG then Config.antiG:Destroy() Config.antiG = nil end
		if hum and hum.Parent then hum.PlatformStand = false end
		r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
	end
end

-- Функция Торнадо
function toggleTornado()
	Config.isTor = not Config.isTor 
	updateToggleVisual(Config.bTor, Config.bTorDot, Config.isTor)
	if Config.isTor then
		local overlapParams = OverlapParams.new()
		overlapParams.FilterType = Enum.RaycastFilterType.Exclude
		
		Config.torC = R.Heartbeat:Connect(function(dt)
			local r = Config.pl.Character and Config.pl.Character:FindFirstChild("HumanoidRootPart") if not r then return end
			Config.orbitAn = Config.orbitAn + (Config.TorSpeed * 5 * dt)
			Config.heldParts = {}
			
			overlapParams.FilterDescendantsInstances = {Config.pl.Character}
			
			local parts = workspace:GetPartBoundsInRadius(r.Position, 100, overlapParams)
			for _, p in ipairs(parts) do
				if #Config.heldParts >= 35 then break end
				if p:IsA("BasePart") and not p.Anchored and not p.Name:lower():find("plate") then
					local rootP = p.AssemblyRootPart 
					if rootP and not table.find(Config.heldParts, rootP) then 
						table.insert(Config.heldParts, rootP) 
						rootP.CanCollide = false
					end
				end
			end
			
			local targetEnemy = nil
			if Config.isAutoLock then
				targetEnemy = getClosestTarget(r)
				Config.customTarget = nil
			else
				if Config.customTarget and Config.customTarget.Parent and Config.customTarget.Parent:FindFirstChild("Humanoid") and Config.customTarget.Parent.Humanoid.Health > 0 then
					if (Config.customTarget.Position - r.Position).Magnitude < 150 then
						targetEnemy = Config.customTarget
					else
						Config.customTarget = nil
					end
				else
					Config.customTarget = nil
				end
			end
			
			if targetEnemy and targetEnemy.Parent then
				local enemyModel = targetEnemy.Parent
				if not Config.currentTargetHighlight or Config.currentTargetHighlight.Parent ~= enemyModel then
					clearTargetHighlight()
					local hl = Instance.new("Highlight")
					hl.Name, hl.FillTransparency, hl.FillColor = "SolaraTargetESP", 0.85, Color3.fromRGB(255, 0, 0)
					hl.OutlineColor, hl.OutlineTransparency, hl.DepthMode = Color3.fromRGB(255, 30, 30), 0.1, Enum.HighlightDepthMode.AlwaysOnTop
					hl.Parent = enemyModel
					Config.currentTargetHighlight = hl
				end
			else 
				clearTargetHighlight() 
			end
			
			for i, rp in ipairs(Config.heldParts) do
				if rp and rp.Parent then
					pcall(function()
						if rp.SetNetworkOwner then rp:SetNetworkOwner(Config.pl)
						elseif setunanchorednetworkowner then setunanchorednetworkowner(rp, Config.pl)
						elseif rp.setnetworkowner then rp:setnetworkowner(rp, Config.pl) end
						rp.CanCollide = false
					end)

					if targetEnemy then
						local targetPos = targetEnemy.Position + targetEnemy.AssemblyLinearVelocity * dt
						rp.AssemblyAngularVelocity = Vector3.new(500, 500, 500)
						local dir = (targetPos - rp.Position)
						rp.AssemblyLinearVelocity = dir.Unit * math.clamp(dir.Magnitude * 45, 90, 450)
					else
						local pAn = Config.orbitAn + (i * (math.pi * 2 / #Config.heldParts))
						local targetPos = r.Position + Vector3.new(math.cos(pAn) * Config.TorRadius, Config.TorHeight, math.sin(pAn) * Config.TorRadius)
						rp.AssemblyAngularVelocity = Vector3.new(0, 25, 0)
						local dir = (targetPos - rp.Position)
						rp.AssemblyLinearVelocity = dir.Unit * math.clamp(dir.Magnitude * 12, 40, 180)
					end
				end
			end
		end)
	else
		if Config.torC then Config.torC:Disconnect() Config.torC = nil end 
		Config.heldParts = {} 
		Config.customTarget = nil
		clearTargetHighlight()
	end
end

-- ЖЕСТКИЙ ФИКС ЛОГИКИ КНОПКИ CTRL ДЛЯ РУЧНОГО ЛОКА
U.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	if input.KeyCode == Enum.KeyCode.F then 
		toggleFly()
	elseif input.KeyCode == Enum.KeyCode.X then 
		toggleTornado()
	elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
		if not Config.isAutoLock then
			local isCtrlPressed = U:IsKeyDown(Enum.KeyCode.LeftControl) or U:IsKeyDown(Enum.KeyCode.RightControl)
			local allowLock = false
			
			-- ПРОВЕРКА СОСТОЯНИЯ ТУМБЛЕРА
			if Config.useCtrl then
				if isCtrlPressed then allowLock = true end -- Если тумблер включен, пускаем только с зажатым Ctrl
			else
				if not isCtrlPressed then allowLock = true end -- Если тумблер выключен, Ctrl полностью игнорируется (блок!), пускаем только обычный клик
			end
			
			if allowLock then
				local mousePos = U:GetMouseLocation()
				local ray = Config.cam:ViewportPointToRay(mousePos.X, mousePos.Y)
				local hitPart = workspace:FindPartOnRayWithIgnoreList(Ray.new(ray.Origin, ray.Direction * 500), {Config.pl.Character})
				
				if hitPart and hitPart.Parent then
					local hitModel = hitPart.Parent
					if hitModel:IsA("Accessory") then hitModel = hitModel.Parent end
					
					local hitPlayer = P:GetPlayerFromCharacter(hitModel)
					if hitPlayer and hitPlayer ~= Config.pl and hitModel:FindFirstChild("HumanoidRootPart") and hitModel:FindFirstChild("Humanoid") and hitModel.Humanoid.Health > 0 then
						Config.customTarget = hitModel.HumanoidRootPart
					end
				end
			end
		end
	end
end)
