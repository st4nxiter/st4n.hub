local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ESPEnabled = false
local ESPTable = {}

local function createESP(player)
	if player == LocalPlayer then return end
	if not player.Character then return end
	if ESPTable[player] then return end

	local highlight = Instance.new("Highlight")
	highlight.Name = "ESP_Highlight"
	highlight.Adornee = player.Character
	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0

	-- cor do time
	if player.Team and player.Team.TeamColor then
		highlight.FillColor = player.Team.TeamColor.Color
		highlight.OutlineColor = player.Team.TeamColor.Color
	else
		highlight.FillColor = Color3.new(1,1,1)
		highlight.OutlineColor = Color3.new(1,1,1)
	end

	highlight.Parent = player.Character
	ESPTable[player] = highlight
end

local function removeESP(player)
	if ESPTable[player] then
		ESPTable[player]:Destroy()
		ESPTable[player] = nil
	end
end

-- atualiza ESP quando respawnar
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		if ESPEnabled then
			task.wait(1)
			createESP(player)
		end
	end)
end)

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "st4n HUB",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Carregando st4n HUB...",
   LoadingSubtitle = "by st.4n",
   ShowText = "st4n HUB", -- for mobile users to unhide rayfield, change if you'd like
   Theme = "DarkBlue", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false, -- Prevents Rayfield from warning when the script has a version mismatch with the interface

   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "st4n HUB"
   },

   Discord = {
      Enabled = true, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "NMcRzWyG6h", -- The Discord invite code, do not include discord.gg/. E.g. discord.gg/ ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the discord every time they load it up
   },

   KeySystem = false, -- Set this to true to use our key system
   KeySettings = {
      Title = "Untitled",
      Subtitle = "Key System",
      Note = "No method of obtaining the key is provided", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"Hello"} -- List of keys that will be accepted by the system, can be RAW file links (pastebin, github etc) or simple strings ("hello","key22")
   }
})

local Tab = Window:CreateTab("st4nHub", 15507570161) -- Title, Image

Rayfield:Notify({
   Title = "st4n HUB funcionando",
   Content = "by st.4n",
   Duration = 6.5,
   Image = 4483362458,
})

local Toggle = Tab:CreateToggle({
	Name = "ESP",
	CurrentValue = false,
	Flag = "ESP_Team",
	Callback = function(Value)
		ESPEnabled = Value

		if Value then
			for _, player in pairs(Players:GetPlayers()) do
				createESP(player)
			end
		else
			for player, _ in pairs(ESPTable) do
				removeESP(player)
			end
		end
	end,
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local HEAD_TRANSPARENCY = 0.7
local DefaultHeadSize = Vector3.new(2, 1, 1) -- padrão R6/R15 funciona ok

local CurrentHeadSize = 2

local function applyBigHead(player)
	if player == LocalPlayer then return end
	if not player.Character then return end

	local head = player.Character:FindFirstChild("Head")
	if not head then return end

	head.Size = Vector3.new(CurrentHeadSize, CurrentHeadSize, CurrentHeadSize)
	head.Transparency = HEAD_TRANSPARENCY
	head.CanCollide = false
	head.Massless = true
end

local function resetHead(player)
	if not player.Character then return end
	local head = player.Character:FindFirstChild("Head")
	if not head then return end

	head.Size = DefaultHeadSize
	head.Transparency = 0
	head.CanCollide = true
end

-- reaplica quando respawnar
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		task.wait(1)
		applyBigHead(player)
	end)
end)

-- slider
local Slider = Tab:CreateSlider({
	Name = "Tamanho da Cabeça",
	Range = {2, 10},
	Increment = 1,
	Suffix = "Size",
	CurrentValue = 2,
	Flag = "BigHeadSlider",
	Callback = function(Value)
		CurrentHeadSize = Value

		for _, player in pairs(Players:GetPlayers()) do
			applyBigHead(player)
		end
	end,
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local HitboxSize = 1
local Transparency = 0.7

local function applyHitbox(player)
	if player == LocalPlayer then return end
	if not player.Character then return end

	for _, part in pairs(player.Character:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			part.Size = part.Size * HitboxSize
			part.Transparency = Transparency
			part.CanCollide = false
			part.Massless = true
		end
	end
end

-- reaplica no respawn
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		task.wait(1)
		applyHitbox(player)
	end)
end)

-- SLIDER
local Slider = Tab:CreateSlider({
	Name = "Hitbox",
	Range = {1, 3},
	Increment = 0.1,
	Suffix = "x",
	CurrentValue = 1,
	Flag = "BodyHitbox",
	Callback = function(Value)
		HitboxSize = Value

		for _, player in pairs(Players:GetPlayers()) do
			applyHitbox(player)
		end
	end,
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local SHRINK_MULT = 0.6 -- quanto vai diminuir (0.5 ~ 0.7 é safe)

local function shrinkMyHitbox()
	local char = LocalPlayer.Character
	if not char then return end

	for _, part in pairs(char:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			part.Size = part.Size * SHRINK_MULT
			part.CanCollide = false
			part.Massless = true
		end
	end
end

-- reaplica se respawnar
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1)
	shrinkMyHitbox()
end)

-- BOTÃO
local Button = Tab:CreateButton({
	Name = "Diminuir Hitbox",
	Callback = function()
		shrinkMyHitbox()
	end,
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local CurrentSpeed = 16 -- padrão do roblox

local function applySpeed()
	local char = LocalPlayer.Character
	if not char then return end

	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = CurrentSpeed
	end
end

-- reaplica quando respawnar
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1)
	applySpeed()
end)

-- SLIDER
local Slider = Tab:CreateSlider({
	Name = "WalkSpeed",
	Range = {8, 50},
	Increment = 1,
	Suffix = "Speed",
	CurrentValue = 16,
	Flag = "WalkSpeedSlider",
	Callback = function(Value)
		CurrentSpeed = Value
		applySpeed()
	end,
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local SHRINK_SIZE = Vector3.new(1.2, 1.2, 1.2) -- tamanho da cabeça (padrão ~2,1,1)

local function shrinkMyHead()
	local char = LocalPlayer.Character
	if not char then return end

	local head = char:FindFirstChild("Head")
	if not head then return end

	head.Size = SHRINK_SIZE
	head.CanCollide = false
	head.Massless = true
end

-- reaplica no respawn
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1)
	shrinkMyHead()
end)

-- BOTÃO
local Button = Tab:CreateButton({
	Name = "Cabeça Pequena (SOMENTE A SUA)",
	Callback = function()
		shrinkMyHead()
	end,
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local flying = false
local bv, bg, flyConn

local SPEED = 60 -- velocidade do fly (40–70 é suave)

local control = {
	F = 0, B = 0,
	L = 0, R = 0,
	U = 0, D = 0
}

-- INPUT
UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.W then control.F = 1 end
	if input.KeyCode == Enum.KeyCode.S then control.B = -1 end
	if input.KeyCode == Enum.KeyCode.A then control.L = -1 end
	if input.KeyCode == Enum.KeyCode.D then control.R = 1 end
	if input.KeyCode == Enum.KeyCode.Space then control.U = 1 end
	if input.KeyCode == Enum.KeyCode.LeftControl then control.D = -1 end
end)

UIS.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.W then control.F = 0 end
	if input.KeyCode == Enum.KeyCode.S then control.B = 0 end
	if input.KeyCode == Enum.KeyCode.A then control.L = 0 end
	if input.KeyCode == Enum.KeyCode.D then control.R = 0 end
	if input.KeyCode == Enum.KeyCode.Space then control.U = 0 end
	if input.KeyCode == Enum.KeyCode.LeftControl then control.D = 0 end
end)

local function startFly()
	if flying then return end
	flying = true

	local char = LocalPlayer.Character
	if not char then return end

	local hrp = char:WaitForChild("HumanoidRootPart")

	bv = Instance.new("BodyVelocity")
	bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
	bv.Velocity = Vector3.zero
	bv.Parent = hrp

	bg = Instance.new("BodyGyro")
	bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
	bg.CFrame = hrp.CFrame
	bg.Parent = hrp

	flyConn = RunService.RenderStepped:Connect(function()
		if not flying then return end

		bg.CFrame = Camera.CFrame

		local moveDir =
			(Camera.CFrame.LookVector * (control.F + control.B)) +
			(Camera.CFrame.RightVector * (control.R + control.L)) +
			(Vector3.new(0, 1, 0) * (control.U + control.D))

		if moveDir.Magnitude > 0 then
			bv.Velocity = moveDir.Unit * SPEED
		else
			bv.Velocity = Vector3.zero
		end
	end)
end

local function stopFly()
	flying = false

	if flyConn then
		flyConn:Disconnect()
		flyConn = nil
	end
	if bv then bv:Destroy() bv = nil end
	if bg then bg:Destroy() bg = nil end
end

-- TOGGLE
local Toggle = Tab:CreateToggle({
	Name = "Fly (WASD)",
	CurrentValue = false,
	Flag = "FlyToggle",
	Callback = function(Value)
		if Value then
			startFly()
		else
			stopFly()
		end
	end,
})



local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local antiRagdollOn = false
local conn

local function enableAntiRagdoll()
	if antiRagdollOn then return end
	antiRagdollOn = true

	conn = RunService.Heartbeat:Connect(function()
		local char = LocalPlayer.Character
		if not char then return end

		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then return end

		local state = hum:GetState()

		-- se cair / ragdollar / ficar no chão
		if state == Enum.HumanoidStateType.Ragdoll
		or state == Enum.HumanoidStateType.FallingDown
		or state == Enum.HumanoidStateType.Physics then

			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
			hum.PlatformStand = false
		end
	end)
end

-- reaplica ao respawn
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.5)
	if antiRagdollOn then
		enableAntiRagdoll()
	end
end)

-- BOTÃO
local Button = Tab:CreateButton({
	Name = "Anti-Ragdoll",
	Callback = function()
		enableAntiRagdoll()
	end,
})



local Keybind = Tab:CreateKeybind({
   Name = "st4n UI",
   CurrentKeybind = "K",
   HoldToInteract = false,
   Flag = "Keybind1", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
   Callback = function(Keybind)
   -- The function that takes place when the keybind is pressed
   -- The variable (Keybind) is a boolean for whether the keybind is being held or not (HoldToInteract needs to be true)
   end,
})