-- LOCAL DEV TOOL ULTIMATE EDITION 😎
-- LocalScript ONLY

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

-----------------------------------------------------------
-- GUI
-----------------------------------------------------------

local gui = Instance.new("ScreenGui", player.PlayerGui)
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
list.HorizontalAlignment = Enum.HorizontalAlignment.Center
list.VerticalAlignment = Enum.VerticalAlignment.Top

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
-- SPEED
-----------------------------------------------------------

local speed = 16
local speedBtn = Btn("Speed : 16")

speedBtn.MouseButton1Click:Connect(function()
	speed += 8
	if speed > 80 then speed = 16 end
	hum.WalkSpeed = speed
	speedBtn.Text = "Speed : "..speed
end)

-----------------------------------------------------------
-- JUMP
-----------------------------------------------------------

local jump = 50
local jumpBtn = Btn("Jump : 50")

jumpBtn.MouseButton1Click:Connect(function()
	jump += 25
	if jump > 200 then jump = 50 end
	hum.JumpPower = jump
	jumpBtn.Text = "Jump : "..jump
end)

-----------------------------------------------------------
-- GRAVITY
-----------------------------------------------------------

local g = 196
local gBtn = Btn("Gravity : 196")

gBtn.MouseButton1Click:Connect(function()
	if g == 196 then g = 100 elseif g == 100 then g = 50 else g = 196 end
	workspace.Gravity = g
	gBtn.Text = "Gravity : "..g
end)

-----------------------------------------------------------
-- TP TO MOUSE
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
	if noclip then
		for _,v in pairs(char:GetDescendants()) do
			if v:IsA("BasePart") then v.CanCollide=false end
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
	if flying then
		char:TranslateBy(workspace.CurrentCamera.CFrame.LookVector*1.2)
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
			if p.Character then addESP(p.Character) end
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
-- UI TOGGLE
-----------------------------------------------------------

UIS.InputBegan:Connect(function(input,gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.Insert then
		gui.Enabled = not gui.Enabled
	end
end)

-----------------------------------------------------------
-- CLONE SYSTEM ❤️ 핵심
-----------------------------------------------------------

local clones = {}
local activeClone = nil
local controlling = false

local cloneBtn = Btn("Create Clone")
local controlBtn = Btn("Control Clone : OFF")
local deleteBtn = Btn("Delete Clones")

cloneBtn.MouseButton1Click:Connect(function()

	local c = char:Clone()
	c.Parent = workspace
	c:MoveTo(char.PrimaryPart.Position + Vector3.new(0,3,0))

	for _,h in pairs(c:GetDescendants()) do
		if h:IsA("BasePart") then
			h.CanCollide = true
			h.Massless = false
		end
	end
	
	table.insert(clones,c)
	activeClone = c
end)

controlBtn.MouseButton1Click:Connect(function()
	if not activeClone then return end
	
	controlling = not controlling
	controlBtn.Text = "Control Clone : "..(controlling and "ON" or "OFF")
	
	if controlling then
		cam.CameraSubject = activeClone:WaitForChild("Humanoid")
	else
		cam.CameraSubject = hum
	end
end)

deleteBtn.MouseButton1Click:Connect(function()
	for _,c in pairs(clones) do
		c:Destroy()
	end
	clones = {}
	activeClone=nil
	controlling=false
	controlBtn.Text="Control Clone : OFF"
end)

-----------------------------------------------------------
-- CLONE MOVEMENT
-----------------------------------------------------------

local moveInput = {
	W=false,S=false,A=false,D=false,Space=false,Shift=false
}

UIS.InputBegan:Connect(function(input,gp)
	if gp then return end
	if not controlling or not activeClone then return end
	
	if input.KeyCode==Enum.KeyCode.W then moveInput.W=true end
	if input.KeyCode==Enum.KeyCode.S then moveInput.S=true end
	if input.KeyCode==Enum.KeyCode.A then moveInput.A=true end
	if input.KeyCode==Enum.KeyCode.D then moveInput.D=true end
	if input.KeyCode==Enum.KeyCode.Space then moveInput.Space=true end
end)

UIS.InputEnded:Connect(function(input)
	if input.KeyCode==Enum.KeyCode.W then moveInput.W=false end
	if input.KeyCode==Enum.KeyCode.S then moveInput.S=false end
	if input.KeyCode==Enum.KeyCode.A then moveInput.A=false end
	if input.KeyCode==Enum.KeyCode.D then moveInput.D=false end
	if input.KeyCode==Enum.KeyCode.Space then moveInput.Space=false end
end)

RS.RenderStepped:Connect(function()
	if controlling and activeClone then
		
		local h = activeClone:FindFirstChild("Humanoid")
		if not h then return end
		
		local dir = Vector3.new(
			(moveInput.D and 1 or 0) - (moveInput.A and 1 or 0),
			0,
			(moveInput.S and 1 or 0) - (moveInput.W and 1 or 0)
		)
		
		h:Move(dir)
		
		if moveInput.Space then
			h.Jump = true
		end
	end
end)
