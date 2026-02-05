local p = game.Players.LocalPlayer
local sg = Instance.new("ScreenGui", p:WaitForChild("PlayerGui"))
sg.Name = "DB_V9_PRO"

local function create(cl, pr, sz, ps, bg)
    local i = Instance.new(cl, pr)
    i.Size, i.Position = sz, ps
    if bg then i.BackgroundColor3 = bg end
    if not cl:find("Label") then Instance.new("UICorner", i) end
    return i
end

local log = create("Frame", sg, UDim2.new(0,400,0,260), UDim2.new(0.5,-200,0.5,-130), Color3.fromRGB(15,15,15))
local menu = create("Frame", sg, UDim2.new(0,400,0,260), UDim2.new(0.5,-200,0.5,-130), Color3.fromRGB(15,15,15))
menu.Visible = false

for _, f in pairs({log, menu}) do
    local s = Instance.new("UIStroke", f) s.Thickness = 3
    task.spawn(function() while task.wait() do s.Color = Color3.fromHSV(tick()%5/5,1,1) end end)
    create("Frame", f, UDim2.new(0,90,1,0), UDim2.new(0,0,0,0), Color3.fromRGB(10,10,10))
end

local cK = create("Frame", log, UDim2.new(1,-90,1,0), UDim2.new(0,90,0,0), nil); cK.BackgroundTransparency = 1
local tin = create("TextBox", cK, UDim2.new(0,180,0,35), UDim2.new(0.5,-90,0.4,0), Color3.new(0.2,0.2,0.2))
tin.PlaceholderText, tin.Text, tin.TextColor3 = "DIGITE A KEY...", "", Color3.new(1,1,1)
local bok = create("TextButton", cK, UDim2.new(0,100,0,30), UDim2.new(0.5,-50,0.6,0), Color3.new(0,0.5,0))
bok.Text, bok.TextColor3 = "ENTRAR", Color3.new(1,1,1)

local iv = create("TextBox", menu, UDim2.new(0,50,0,30), UDim2.new(0,105,0,55), Color3.new(0.2,0.2,0.2))
iv.Text, iv.TextColor3 = "16", Color3.new(1,1,1)
local pil = create("TextButton", menu, UDim2.new(0,55,0,28), UDim2.new(0,165,0,56), Color3.new(1,0,0))
pil.Text = ""
local circ = create("Frame", pil, UDim2.new(0,24,0,24), UDim2.new(0,2,0.5,-12), Color3.new(1,1,1))

local va = false
pil.MouseButton1Click:Connect(function()
    va = not va
    pil.BackgroundColor3 = va and Color3.new(0,1,0) or Color3.new(1,0,0)
    circ:TweenPosition(va and UDim2.new(1,-26,0.5,-12) or UDim2.new(0,2,0.5,-12), "Out", "Quad", 0.2)
    task.spawn(function() while va do p.Character.Humanoid.WalkSpeed = tonumber(iv.Text) or 16 task.wait(0.1) end p.Character.Humanoid.WalkSpeed = 16 end)
end)

local tg = create("TextButton", sg, UDim2.new(0,45,0,45), UDim2.new(0,10,0.5,-22), Color3.new(0,0,0))
tg.Text, tg.TextColor3, tg.Visible = "DB", Color3.new(1,1,1), false
tg.MouseButton1Click:Connect(function() menu.Visible = not menu.Visible end)

bok.MouseButton1Click:Connect(function()
    if tin.Text == "Dark123" then log:Destroy() tg.Visible, menu.Visible = true, true
    else tin.Text = "" tin.PlaceholderText = "ERRO!" end
end)
