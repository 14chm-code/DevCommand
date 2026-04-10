-- LOCAL DEV TOOL (POWER EDITION 😎)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

local function getChar()
	return player.Character or player.CharacterAdded:Wait()
end

local char = getChar()
local hum = char:WaitForChild("Humanoid")

-----------------------------------------------------------
-- GUI
-----------------------------------------------------------

local gui = Instance.new("ScreenGui")
gui.Parent = player:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.fromOffset(300, 450)
frame.Position = UDim2.fromScale(.3,.3)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.fromOffset(300,35)
title.Text = "LOCAL DEV TOOL"
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 20

local list = Instance.new("UIListLayout", frame)
list.Padding = UDim.new(0,6)

title.LayoutOrder = 0

local function Btn(txt)
	local b = Instance.new("TextButton", frame)
	b.Size = UDim2.fromOffset(260,30)
	b.Text = txt
	b.BackgroundColor3 = Color3.fromRGB(45,45,45)
	b.TextColor3 = Color3.fromRGB(255,255,255)
	b.Font = Enum.Font.Gotham
	b.TextSize = 16
	return b
end

-----------------------------------------------------------
-- SPEED (MAX 300 🔥)
-----------------------------------------------------------

local speed = 16
local speedBtn = Btn("Speed : 16")

speedBtn.MouseButton1Click:Connect(function()
	speed += 16
	if speed > 300 then speed = 16 end
	hum.WalkSpeed = speed
	speedBtn.Text = "Speed : "..speed
end)

-----------------------------------------------------------
-- JUMP (MAX 500 🔥)
-----------------------------------------------------------

local jump = 50
local jumpBtn = Btn("Jump : 50")

jumpBtn.MouseButton1Click:Connect(function()
	jump += 50
	if jump > 500 then jump = 50 end
	hum.JumpPower = jump
	jumpBtn.Text = "Jump : "..jump
end)

-----------------------------------------------------------
-- GRAVITY (25까지 🔥)
-----------------------------------------------------------

local g = 196
local gBtn = Btn("Gravity : 196")

gBtn.MouseButton1Click:Connect(function()
	if g == 196 then
		g = 100
	elseif g == 100 then
		g = 50
	elseif g == 50 then
		g = 25
	else
		g = 196
	end
	
	workspace.Gravity = g
	gBtn.Text = "Gravity : "..g
end)

-----------------------------------------------------------
-- TP
-----------------------------------------------------------

local tp = Btn("TP To Mouse")

tp.MouseButton1Click:Connect(function()
	if mouse.Hit then
		char:MoveTo(mouse.Hit.Position + Vector3.new(0,3,0))
	end
end)

-----------------------------------------------------------
-- NOCLIP
-----------------------------------------------------------

local noclip=false
local noclipBtn = Btn("Noclip : OFF")

noclipBtn.MouseButton1Click:Connect(function()
	noclip = not noclip
	noclipBtn.Text = "Noclip : "..(noclip and "ON" or "OFF")
end)

RS.Stepped:Connect(function()
	if noclip and char then
		for _,v in pairs(char:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end
end)

-----------------------------------------------------------
-- FLY
-----------------------------------------------------------

local flying=false
local flyBtn = Btn("Fly : OFF")

flyBtn.MouseButton1Click:Connect(function()
	flying = not flying
	flyBtn.Text = "Fly : "..(flying and "ON" or "OFF")
end)

RS.RenderStepped:Connect(function()
	if flying and char then
		char:TranslateBy(workspace.CurrentCamera.CFrame.LookVector * 1.5)
	end
end)

-----------------------------------------------------------
-- ESP
-----------------------------------------------------------

local espOn=false
local espBtn = Btn("ESP : OFF")
local folder = Instance.new("Folder", gui)

local function addESP(c)
	local h = Instance.new("Highlight", folder)
	h.Adornee = c
	h.FillTransparency = 1
	h.OutlineColor = Color3.fromRGB(0,255,0)
end

local function clear()
	folder:ClearAllChildren()
end

espBtn.MouseButton1Click:Connect(function()
	espOn = not espOn
	espBtn.Text = "ESP : "..(espOn and "ON" or "OFF")
	clear()

	if espOn then
		for _,p in pairs(Players:GetPlayers()) do
			if p ~= player and p.Character then
				addESP(p.Character)
			end
		end
	end
end)

-----------------------------------------------------------
-- FREECAM
-----------------------------------------------------------

local free = false
local cam = workspace.CurrentCamera
local freeBtn = Btn("Freecam : OFF")

freeBtn.MouseButton1Click:Connect(function()
	free = not free
	freeBtn.Text = "Freecam : "..(free and "ON" or "OFF")
end)

RS.RenderStepped:Connect(function()
	if free then
		cam.CFrame *= CFrame.new(0,0,-0.5)
	end
end)

-----------------------------------------------------------
-- RESET
-----------------------------------------------------------

local reset = Btn("Reset")
reset.MouseButton1Click:Connect(function()
	hum.Health = 0
end)

-----------------------------------------------------------
-- UI TOGGLE (G + Insert)
-----------------------------------------------------------

UIS.InputBegan:Connect(function(input,gp)
	if gp then return end

	if input.KeyCode == Enum.KeyCode.Insert
	or input.KeyCode == Enum.KeyCode.G then

		gui.Enabled = not gui.Enabled
	end
end)

-----------------------------------------------------------
-- 죽으면 GUI 삭제 💀
-----------------------------------------------------------

hum.Died:Connect(function()
	if gui then
		gui:Destroy()
	end
end)

player.CharacterAdded:Connect(function(c)
	char = c
	hum = char:WaitForChild("Humanoid")

	hum.Died:Connect(function()
		if gui then
			gui:Destroy()
		end
	end)
end)

