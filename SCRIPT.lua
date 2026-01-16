-- 🚀 NEGAS HUB V2 | DAVID SCRIPT | WLS 3 | MOBILE FIXED | FULL FINAL

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- ===== CHARACTER SAFE =====
local Character, Humanoid, HRP

local function loadChar(char)
    Character = char
    Humanoid = char:WaitForChild("Humanoid")
    HRP = char:WaitForChild("HumanoidRootPart")
end

if player.Character then
    loadChar(player.Character)
end

player.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    loadChar(char)
end)

-- ===== SPAWNS =====
local Spawns = {
    {Name="GYM 1 REBIRTH", Pos=Vector3.new(2028.05,758.8,-229.6)},
    {Name="GYM 3 REBIRTH", Pos=Vector3.new(-782.74,7.83,3279.99)},
    {Name="GYM PRIV", Pos=Vector3.new(281.86,59.55,-1682.07)},
    {Name="GYM 10 REBIRTH", Pos=Vector3.new(-176.51,1390.6,-5147.25)}
}

-- ===== GUI =====
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "NEGAS_HUB_V2"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false

-- ===== BUBBLE =====
local bubble = Instance.new("TextButton", gui)
bubble.Size = UDim2.new(0,55,0,55)
bubble.Position = UDim2.new(0.05,0,0.5,-30)
bubble.Text = "V2"
bubble.Font = Enum.Font.GothamBold
bubble.TextSize = 16
bubble.TextColor3 = Color3.new(1,1,1)
bubble.BackgroundColor3 = Color3.fromRGB(70,130,255)
bubble.BorderSizePixel = 0
Instance.new("UICorner", bubble).CornerRadius = UDim.new(1,0)

-- ===== MENU =====
local menu = Instance.new("Frame", gui)
menu.Size = UDim2.new(0,230,0,380)
menu.Position = UDim2.new(0.2,0,0.2,0)
menu.Visible = false
menu.BackgroundTransparency = 1

-- ===== TOP =====
local top = Instance.new("Frame", menu)
top.Size = UDim2.new(1,0,0,40)
top.BackgroundColor3 = Color3.new(0,0,0)
top.BackgroundTransparency = 0.35
top.Active = true
Instance.new("UICorner", top)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,-10,1,0)
title.Position = UDim2.new(0,10,0,0)
title.Text = "NEGAS HUB V2 WLS 3"
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.TextXAlignment = Enum.TextXAlignment.Left

-- ===== SCROLL =====
local scroll = Instance.new("ScrollingFrame", menu)
scroll.Position = UDim2.new(0,8,0,48)
scroll.Size = UDim2.new(1,-16,1,-56)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.ScrollBarThickness = 5
scroll.BackgroundTransparency = 1
scroll.Active = true

local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0,6)

-- ===== SPEED =====
local speedBox = Instance.new("TextBox", scroll)
speedBox.Size = UDim2.new(1,0,0,32)
speedBox.PlaceholderText = "SPEED"
speedBox.Text = ""
speedBox.Font = Enum.Font.GothamBold
speedBox.TextSize = 14
speedBox.TextColor3 = Color3.new(1,1,1)
speedBox.BackgroundColor3 = Color3.new(0,0,0)
speedBox.BackgroundTransparency = 0.5
speedBox.BorderSizePixel = 0
Instance.new("UICorner", speedBox)

local speedBtn = Instance.new("TextButton", scroll)
speedBtn.Size = UDim2.new(1,0,0,32)
speedBtn.Text = "SET SPEED"
speedBtn.Font = Enum.Font.GothamBold
speedBtn.TextSize = 14
speedBtn.TextColor3 = Color3.new(1,1,1)
speedBtn.BackgroundColor3 = Color3.fromRGB(60,120,255)
speedBtn.BorderSizePixel = 0
Instance.new("UICorner", speedBtn)

speedBtn.MouseButton1Click:Connect(function()
    local v = tonumber(speedBox.Text)
    if v and Humanoid then
        Humanoid.WalkSpeed = math.clamp(v,0,500)
    end
end)

-- ===== AUTOFARM =====
local autoFarm = false
local autoBtn = Instance.new("TextButton", scroll)
autoBtn.Size = UDim2.new(1,0,0,34)
autoBtn.Text = "AUTOFARM: OFF"
autoBtn.Font = Enum.Font.GothamBold
autoBtn.TextSize = 14
autoBtn.TextColor3 = Color3.new(1,1,1)
autoBtn.BackgroundColor3 = Color3.new(0,0,0)
autoBtn.BackgroundTransparency = 0.5
autoBtn.BorderSizePixel = 0
Instance.new("UICorner", autoBtn)

autoBtn.MouseButton1Click:Connect(function()
    autoFarm = not autoFarm
    autoBtn.Text = "AUTOFARM: "..(autoFarm and "ON" or "OFF")
end)

task.spawn(function()
    while true do
        task.wait(0.08)
        if autoFarm and Character then
            local tool = Character:FindFirstChildOfClass("Tool")
            if tool then
                pcall(function()
                    tool:Activate()
                end)
            end
        end
    end
end)

-- ===== INFINITE JUMPS =====
local infJump = false
local jumpBtn = Instance.new("TextButton", scroll)
jumpBtn.Size = UDim2.new(1,0,0,34)
jumpBtn.Text = "INFINITE JUMPS: OFF"
jumpBtn.Font = Enum.Font.GothamBold
jumpBtn.TextSize = 14
jumpBtn.TextColor3 = Color3.new(1,1,1)
jumpBtn.BackgroundColor3 = Color3.new(0,0,0)
jumpBtn.BackgroundTransparency = 0.5
jumpBtn.BorderSizePixel = 0
Instance.new("UICorner", jumpBtn)

jumpBtn.MouseButton1Click:Connect(function()
    infJump = not infJump
    jumpBtn.Text = "INFINITE JUMPS: "..(infJump and "ON" or "OFF")
end)

UIS.JumpRequest:Connect(function()
    if infJump and Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- ===== NOCLIP =====
local noclip = false
local noclipBtn = Instance.new("TextButton", scroll)
noclipBtn.Size = UDim2.new(1,0,0,34)
noclipBtn.Text = "NOCLIP: OFF"
noclipBtn.Font = Enum.Font.GothamBold
noclipBtn.TextSize = 14
noclipBtn.TextColor3 = Color3.new(1,1,1)
noclipBtn.BackgroundColor3 = Color3.new(0,0,0)
noclipBtn.BackgroundTransparency = 0.5
noclipBtn.BorderSizePixel = 0
Instance.new("UICorner", noclipBtn)

noclipBtn.MouseButton1Click:Connect(function()
    noclip = not noclip
    noclipBtn.Text = "NOCLIP: "..(noclip and "ON" or "OFF")
end)

RunService.Stepped:Connect(function()
    if noclip and Character then
        for _,v in ipairs(Character:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end
end)

-- ===== SPAWNS =====
for _,sp in ipairs(Spawns) do
    local b = Instance.new("TextButton", scroll)
    b.Size = UDim2.new(1,0,0,34)
    b.Text = sp.Name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = Color3.new(0,0,0)
    b.BackgroundTransparency = 0.5
    b.BorderSizePixel = 0
    Instance.new("UICorner", b)

    b.MouseButton1Click:Connect(function()
        if HRP then
            HRP.CFrame = CFrame.new(sp.Pos + Vector3.new(0,3,0))
            menu.Visible = false
        end
    end)
end

-- ===== KILL ALL =====
local killAll = false

local killBtn = Instance.new("TextButton", scroll)
killBtn.Size = UDim2.new(1,0,0,34)
killBtn.Text = "KILL ALL: OFF"
killBtn.Font = Enum.Font.GothamBold
killBtn.TextSize = 14
killBtn.TextColor3 = Color3.new(1,1,1)
killBtn.BackgroundColor3 = Color3.new(0,0,0)
killBtn.BackgroundTransparency = 0.5
killBtn.BorderSizePixel = 0
Instance.new("UICorner", killBtn)

killBtn.MouseButton1Click:Connect(function()
    killAll = not killAll
    killBtn.Text = "KILL ALL: "..(killAll and "ON" or "OFF")
end)

-- ===== LOCK POSITION =====
local lockPos = false
local lockedCFrame

local lockBtn = Instance.new("TextButton", scroll)
lockBtn.Size = UDim2.new(1,0,0,34)
lockBtn.Text = "LOCK POSITION: OFF"
lockBtn.Font = Enum.Font.GothamBold
lockBtn.TextSize = 14
lockBtn.TextColor3 = Color3.new(1,1,1)
lockBtn.BackgroundColor3 = Color3.new(0,0,0)
lockBtn.BackgroundTransparency = 0.5
lockBtn.BorderSizePixel = 0
Instance.new("UICorner", lockBtn)

lockBtn.MouseButton1Click:Connect(function()
    lockPos = not lockPos
    if lockPos and HRP then
        lockedCFrame = HRP.CFrame
    end
    lockBtn.Text = "LOCK POSITION: "..(lockPos and "ON" or "OFF")
end)

-- ===== MAIN LOOP =====
RunService.Heartbeat:Connect(function()
    if HRP then
        if lockPos and lockedCFrame then
            HRP.CFrame = lockedCFrame
            HRP.AssemblyLinearVelocity = Vector3.zero
            HRP.AssemblyAngularVelocity = Vector3.zero
        end

        if killAll then
            for _,plr in ipairs(Players:GetPlayers()) do
                if plr ~= player and plr.Character then
                    local ehrp = plr.Character:FindFirstChild("HumanoidRootPart")
                    local hum = plr.Character:FindFirstChild("Humanoid")
                    if ehrp and hum and hum.Health > 0 then
                        local offset = HRP.CFrame.LookVector * 3
                        ehrp.CFrame = CFrame.new(HRP.Position + offset, HRP.Position)
                        ehrp.AssemblyLinearVelocity = Vector3.zero
                        ehrp.AssemblyAngularVelocity = Vector3.zero
                    end
                end
            end
        end
    end
end)

-- ===== DRAG =====
local function makeDrag(handle,obj,click)
    local drag,startPos,startInput
    handle.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
            drag=true
            startPos=obj.Position
            startInput=i.Position
            i.Changed:Connect(function()
                if i.UserInputState==Enum.UserInputState.End then
                    drag=false
                    if click then click() end
                end
            end)
        end
    end)
    handle.InputChanged:Connect(function(i)
        if drag and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then
            local d=i.Position-startInput
            obj.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
        end
    end)
end

makeDrag(bubble,bubble,function() menu.Visible = not menu.Visible end)
makeDrag(top,menu)
makeDrag(title,menu)