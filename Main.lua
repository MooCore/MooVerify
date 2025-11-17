local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local BASE_DOMAIN = "http://carminestoat.onpella.app"
local GENERATE_URL = BASE_DOMAIN .. "/generate?user="
local VALIDATE_URL = BASE_DOMAIN .. "/api/validate"
local CHECK_USER_URL = BASE_DOMAIN .. "/api/check_user"
local REMOTE_SCRIPT_URL = "https://raw.githubusercontent.com/MooCore/BeNpcOrDie/refs/heads/main/Main.lua"

local TARGET_GAME_ID = 11276071411

if game.PlaceId ~= TARGET_GAME_ID then
    return
end

local GUI_W = 350
local GUI_H = 250

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MooVerifyKeyGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainContainer = Instance.new("Frame")
mainContainer.Size = UDim2.new(0, GUI_W, 0, GUI_H)
mainContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
mainContainer.AnchorPoint = Vector2.new(0.5, 0.5)
mainContainer.BackgroundColor3 = Color3.fromRGB(26, 34, 56)
mainContainer.BorderSizePixel = 0
mainContainer.ClipsDescendants = true
mainContainer.Parent = screenGui

local containerCorner = Instance.new("UICorner")
containerCorner.CornerRadius = UDim.new(0, 16)
containerCorner.Parent = mainContainer

local containerStroke = Instance.new("UIStroke")
containerStroke.Color = Color3.fromRGB(51, 65, 85)
containerStroke.Thickness = 2
containerStroke.Parent = mainContainer

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 40)
header.Position = UDim2.new(0, 0, 0, 0)
header.BackgroundColor3 = Color3.fromRGB(26, 34, 56)
header.BorderSizePixel = 0
header.Parent = mainContainer

local headerAccent = Instance.new("Frame")
headerAccent.Size = UDim2.new(1, 0, 0, 4)
headerAccent.Position = UDim2.new(0, 0, 0, 0)
headerAccent.BackgroundColor3 = Color3.fromRGB(255, 122, 77)
headerAccent.BorderSizePixel = 0
headerAccent.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "MooVerify"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.fromRGB(241, 245, 249)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0.5, -15)
closeBtn.AnchorPoint = Vector2.new(0.5, 0.5)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "×"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 20
closeBtn.TextColor3 = Color3.fromRGB(148, 163, 184)
closeBtn.Parent = header

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -30, 1, -50)
content.Position = UDim2.new(0, 15, 0, 45)
content.BackgroundTransparency = 1
content.Parent = mainContainer

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, 0, 0, 30)
statusLabel.Position = UDim2.new(0, 0, 0, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Checking user status..."
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 12
statusLabel.TextColor3 = Color3.fromRGB(203, 213, 225)
statusLabel.TextWrapped = true
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = content

local usernameLabel = Instance.new("TextLabel")
usernameLabel.Size = UDim2.new(1, 0, 0, 18)
usernameLabel.Position = UDim2.new(0, 0, 0, 35)
usernameLabel.BackgroundTransparency = 1
usernameLabel.Text = "User: " .. player.Name
usernameLabel.Font = Enum.Font.GothamSemibold
usernameLabel.TextSize = 13
usernameLabel.TextColor3 = Color3.fromRGB(241, 245, 249)
usernameLabel.TextXAlignment = Enum.TextXAlignment.Left
usernameLabel.Parent = content

local keyLabel = Instance.new("TextLabel")
keyLabel.Size = UDim2.new(1, 0, 0, 18)
keyLabel.Position = UDim2.new(0, 0, 0, 60)
keyLabel.BackgroundTransparency = 1
keyLabel.Text = "Enter your key:"
keyLabel.Font = Enum.Font.Gotham
keyLabel.TextSize = 12
keyLabel.TextColor3 = Color3.fromRGB(203, 213, 225)
keyLabel.TextXAlignment = Enum.TextXAlignment.Left
keyLabel.Parent = content

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, 0, 0, 35)
keyBox.Position = UDim2.new(0, 0, 0, 80)
keyBox.PlaceholderText = "Paste key from website"
keyBox.ClearTextOnFocus = false
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 12
keyBox.TextColor3 = Color3.fromRGB(241, 245, 249)
keyBox.PlaceholderColor3 = Color3.fromRGB(100, 116, 139)
keyBox.BackgroundColor3 = Color3.fromRGB(30, 41, 59)
keyBox.Parent = content

local keyBoxCorner = Instance.new("UICorner")
keyBoxCorner.CornerRadius = UDim.new(0, 8)
keyBoxCorner.Parent = keyBox

local keyBoxStroke = Instance.new("UIStroke")
keyBoxStroke.Color = Color3.fromRGB(51, 65, 85)
keyBoxStroke.Thickness = 1
keyBoxStroke.Parent = keyBox

local validateBtn = Instance.new("TextButton")
validateBtn.Size = UDim2.new(1, 0, 0, 35)
validateBtn.Position = UDim2.new(0, 0, 0, 125)
validateBtn.Text = "Validate & Load Script"
validateBtn.Font = Enum.Font.GothamBold
validateBtn.TextSize = 13
validateBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
validateBtn.BackgroundColor3 = Color3.fromRGB(255, 122, 77)
validateBtn.Parent = content

local validateCorner = Instance.new("UICorner")
validateCorner.CornerRadius = UDim.new(0, 8)
validateCorner.Parent = validateBtn

local userGenerateUrl = GENERATE_URL .. player.Name
local copyUrlBtn = Instance.new("TextButton")
copyUrlBtn.Size = UDim2.new(1, 0, 0, 30)
copyUrlBtn.Position = UDim2.new(0, 0, 0, 170)
copyUrlBtn.Text = "Copy Website URL"
copyUrlBtn.Font = Enum.Font.Gotham
copyUrlBtn.TextSize = 12
copyUrlBtn.TextColor3 = Color3.fromRGB(203, 213, 225)
copyUrlBtn.BackgroundColor3 = Color3.fromRGB(51, 65, 85)
copyUrlBtn.Parent = content

local copyUrlCorner = Instance.new("UICorner")
copyUrlCorner.CornerRadius = UDim.new(0, 6)
copyUrlCorner.Parent = copyUrlBtn

local dragging = false
local dragInput
local dragStart
local startPos

local function updateDrag(input)
	local delta = input.Position - dragStart
	mainContainer.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = mainContainer.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

header.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		updateDrag(input)
	end
end)

local function animateButton(button)
	local originalSize = button.Size
	local tweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	
	local tween = TweenService:Create(button, tweenInfo, {
		Size = UDim2.new(originalSize.X.Scale * 0.98, originalSize.X.Offset * 0.98, originalSize.Y.Scale * 0.95, originalSize.Y.Offset * 0.95)
	})
	tween:Play()
	
	task.wait(0.1)
	
	local tween2 = TweenService:Create(button, tweenInfo, {
		Size = originalSize
	})
	tween2:Play()
end

local function setStatus(text, color)
	statusLabel.Text = text
	if color then
		statusLabel.TextColor3 = color
	else
		statusLabel.TextColor3 = Color3.fromRGB(203, 213, 225)
	end
end

local function shorten(text, length)
	if not text then return "" end
	if #text > length then
		return text:sub(1, length - 3) .. "..."
	end
	return text
end

local function trySetClipboard(text)
	local success, error = pcall(function()
		setclipboard(text)
	end)
	return success, error
end

local function safeLoadAndRun(code)
	local success, result = pcall(function()
		if type(loadstring) == "function" then
			return loadstring(code)
		else
			return load(code)
		end
	end)
	
	if not success or type(result) ~= "function" then
		return false, tostring(result)
	end
	
	local success2, error = pcall(result)
	if not success2 then
		return false, tostring(error)
	end
	
	return true
end

local function destroyGui()
	if screenGui then
		screenGui:Destroy()
	end
end

local function checkUserVerified()
	if not HttpService.HttpEnabled then
		setStatus("HttpService disabled. Enable it in Game Settings.", Color3.fromRGB(239, 68, 68))
		return false
	end
	
	setStatus("Checking user status...", Color3.fromRGB(96, 165, 250))
	
	local success, response = pcall(function()
		return HttpService:GetAsync(CHECK_USER_URL .. "?username=" .. player.Name)
	end)
	
	if not success then
		setStatus("Network error", Color3.fromRGB(239, 68, 68))
		return false
	end
	
	local decoded
	local decodeSuccess, result = pcall(function()
		return HttpService:JSONDecode(response)
	end)
	
	if decodeSuccess then
		decoded = result
	end
	
	if decoded and decoded.verified then
		setStatus("User verified! Loading...", Color3.fromRGB(16, 185, 129))
		
		local success2, scriptContent = pcall(function()
			return HttpService:GetAsync(REMOTE_SCRIPT_URL)
		end)
		
		if success2 then
			local loadSuccess, loadError = safeLoadAndRun(scriptContent)
			if loadSuccess then
				setStatus("Script loaded! ✅", Color3.fromRGB(16, 185, 129))
				task.wait(1)
				destroyGui()
				return true
			else
				setStatus("Load error", Color3.fromRGB(239, 68, 68))
			end
		else
			setStatus("Failed to download", Color3.fromRGB(239, 68, 68))
		end
	else
		setStatus("Enter key to verify", Color3.fromRGB(203, 213, 225))
	end
	
	return false
end

task.spawn(function()
	checkUserVerified()
end)

closeBtn.MouseButton1Click:Connect(function()
	screenGui.Enabled = false
end)

copyUrlBtn.MouseButton1Click:Connect(function()
	local success, error = trySetClipboard(userGenerateUrl)
	if success then
		setStatus("URL copied! ✅", Color3.fromRGB(16, 185, 129))
	else
		keyBox.Text = userGenerateUrl
		pcall(function()
			keyBox:CaptureFocus()
			keyBox.SelectionStart = 1
			keyBox.CursorPosition = #userGenerateUrl + 1
		end)
		setStatus("URL in box - copy manually", Color3.fromRGB(245, 158, 11))
	end
end)

validateBtn.MouseButton1Click:Connect(function()
	local key = keyBox.Text:gsub("^%s*(.-)%s*$", "%1")
	if key == "" then
		setStatus("Enter key first", Color3.fromRGB(239, 68, 68))
		return
	end
	
	task.spawn(function()
		if not HttpService.HttpEnabled then
			setStatus("HttpService disabled", Color3.fromRGB(239, 68, 68))
			return
		end
		
		setStatus("Validating...", Color3.fromRGB(96, 165, 250))
		
		local success, response = pcall(function()
			return HttpService:PostAsync(VALIDATE_URL, HttpService:JSONEncode({
				key = key,
				username = player.Name
			}), Enum.HttpContentType.ApplicationJson)
		end)
		
		if not success then
			setStatus("Network error", Color3.fromRGB(239, 68, 68))
			return
		end
		
		local decoded
		local decodeSuccess, result = pcall(function()
			return HttpService:JSONDecode(response)
		end)
		if decodeSuccess then
			decoded = result
		end
		
		if not decoded or not decoded.valid then
			local reason = (decoded and decoded.reason) and tostring(decoded.reason) or "Invalid key"
			setStatus("Invalid: " .. reason, Color3.fromRGB(239, 68, 68))
			return
		end
		
		setStatus("Valid! Downloading...", Color3.fromRGB(16, 185, 129))
		
		local success2, scriptContent = pcall(function()
			return HttpService:GetAsync(REMOTE_SCRIPT_URL)
		end)
		
		if not success2 then
			setStatus("Download failed", Color3.fromRGB(239, 68, 68))
			return
		end
		
		local loadSuccess, loadError = safeLoadAndRun(scriptContent)
		if loadSuccess then
			setStatus("Loaded! ✅", Color3.fromRGB(16, 185, 129))
			task.wait(1)
			destroyGui()
		else
			setStatus("Load error", Color3.fromRGB(239, 68, 68))
		end
	end)
end)

UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	
	if input.KeyCode == Enum.KeyCode.F9 then
		screenGui.Enabled = not screenGui.Enabled
		
		if screenGui.Enabled then
			task.spawn(checkUserVerified)
		end
	end
end)

setStatus("Press F9 to toggle. Get keys from website.", Color3.fromRGB(203, 213, 225))

print("MooVerify GUI loaded! Press F9 to open/close.")
