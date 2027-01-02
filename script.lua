-- ЧАСТЬ 1/16
-- MM2 Hub (объединённый: валюты + панелька)
-- Класть в начало main.lua (Способ A) или в parts/01.lua (Способ B)

repeat task.wait() until game:IsLoaded()

local TS  = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local HS  = game:GetService("HttpService")
local RS  = game:GetService("RunService")
local CG  = game:GetService("CoreGui")
local LP  = game:GetService("Players").LocalPlayer
local PG  = LP:WaitForChild("PlayerGui")

local env = getgenv and getgenv() or _G

-- ===== Скрипт 1 (валюты) заворачивается в P0, чтобы ArmAuto перезапускал всё =====
env.P0 = [=[
local TS = game:GetService("TweenService")
local LP = game:GetService("Players").LocalPlayer
local PG = LP:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui")
gui.Name = "TradeWinSplash"
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
if not pcall(function() gui.Parent = game:GetService("CoreGui") end) then gui.Parent = PG end

local pick = Instance.new("Frame", gui)
pick.Size = UDim2.new(1, 0, 1, 0)
pick.BackgroundColor3 = Color3.fromRGB(6, 8, 12)
pick.BorderSizePixel = 0

local pGrad = Instance.new("UIGradient", pick)
pGrad.Color = ColorSequence.new(Color3.fromRGB(14, 20, 32), Color3.fromRGB(4, 5, 8))
pGrad.Rotation = 90

local hdr = Instance.new("TextLabel", pick)
hdr.Size = UDim2.new(1, 0, 0, 44)
hdr.Position = UDim2.new(0, 0, 0.11, 0)
hdr.BackgroundTransparency = 1
hdr.Text = "CHOOSE YOUR DEVICE"
hdr.Font = Enum.Font.GothamBlack
hdr.TextSize = 30
hdr.TextColor3 = Color3.new(1, 1, 1)

local subH = Instance.new("TextLabel", pick)
subH.Size = UDim2.new(1, 0, 0, 22)
subH.Position = UDim2.new(0, 0, 0.18, 0)
subH.BackgroundTransparency = 1
subH.Text = "TRADEWIN // SELECT INTERFACE MODE"
subH.Font = Enum.Font.GothamBold
subH.TextSize = 13
subH.TextColor3 = Color3.fromRGB(130, 145, 165)

local w1 = Instance.new("TextLabel", pick)
w1.Size = UDim2.new(1, 0, 0, 22)
w1.Position = UDim2.new(0, 0, 0.85, 0)
w1.BackgroundTransparency = 1
w1.Text = "Warning: Choosing the wrong device will mess up your menu"
w1.Font = Enum.Font.GothamBold
w1.TextSize = 14
w1.TextColor3 = Color3.fromRGB(235, 65, 65)

local w2 = Instance.new("TextLabel", pick)
w2.Size = UDim2.new(1, 0, 0, 18)
w2.Position = UDim2.new(0, 0, 0.89, 0)
w2.BackgroundTransparency = 1
w2.Text = "Rejoin if you select the wrong device"
w2.Font = Enum.Font.Gotham
w2.TextSize = 12
w2.TextColor3 = Color3.fromRGB(165, 55, 55)

local sel = nil
local function makeCard(name, xPos, c1, c2, brd, tagTxt)
	local b = Instance.new("TextButton", pick)
	b.Size = UDim2.new(0, 215, 0, 275)
	b.Position = UDim2.new(0.5, xPos, 0.5, -135)
	b.BackgroundColor3 = Color3.new(1, 1, 1)
	b.Text = ""
	b.AutoButtonColor = false
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 18)
	local g = Instance.new("UIGradient", b)
	g.Color = ColorSequence.new(c1, c2)
	g.Rotation = 135
	local st = Instance.new("UIStroke", b)
	st.Color = brd
	st.Thickness = 3
	local tag = Instance.new("TextLabel", b)
	tag.Size = UDim2.new(0, 140, 0, 24)
	tag.Position = UDim2.new(0.5, -70, 0, 14)
	tag.BackgroundColor3 = Color3.new(0, 0, 0)
	tag.BackgroundTransparency = 0.55
	tag.Text = tagTxt
	tag.Font = Enum.Font.GothamBlack
	tag.TextSize = 11
	tag.TextColor3 = Color3.new(1, 1, 1)
	Instance.new("UICorner", tag).CornerRadius = UDim.new(1, 0)
	local lbl = Instance.new("TextLabel", b)
	lbl.Size = UDim2.new(1, 0, 0, 46)
	lbl.Position = UDim2.new(0, 0, 1, -56)
	lbl.BackgroundTransparency = 1
	lbl.Text = name
	lbl.Font = Enum.Font.GothamBlack
	lbl.TextSize = 34
	lbl.TextColor3 = Color3.new(1, 1, 1)
	local lSt = Instance.new("UIStroke", lbl)
	lSt.Color = Color3.new(0, 0, 0)
	lSt.Thickness = 2.5
	b.MouseButton1Click:Connect(function() sel = name end)
	return b
end -- ЧАСТЬ 2/16

local cTab = makeCard("Tablet", -228, Color3.fromRGB(35, 185, 95), Color3.fromRGB(12, 85, 45), Color3.fromRGB(120, 255, 165), "WIDE SCREEN")
local cPhn = makeCard("Phone", 13, Color3.fromRGB(35, 145, 235), Color3.fromRGB(12, 65, 125), Color3.fromRGB(120, 210, 255), "COMPACT UI")

local iTab = Instance.new("Frame", cTab)
iTab.AnchorPoint = Vector2.new(0.5, 0.5)
iTab.Size = UDim2.new(0, 144, 0, 102)
iTab.Position = UDim2.new(0.5, 0, 0.48, 0)
iTab.BackgroundColor3 = Color3.fromRGB(24, 28, 32)
Instance.new("UICorner", iTab).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", iTab).Color = Color3.fromRGB(210, 235, 220)

local tSc = Instance.new("Frame", iTab)
tSc.Size = UDim2.new(0.84, 0, 0.84, 0)
tSc.Position = UDim2.new(0.06, 0, 0.08, 0)
tSc.BackgroundColor3 = Color3.fromRGB(75, 240, 145)
Instance.new("UICorner", tSc).CornerRadius = UDim.new(0, 7)

local tGlare = Instance.new("Frame", tSc)
tGlare.Size = UDim2.new(0.45, 0, 0.14, 0)
tGlare.Position = UDim2.new(0.08, 0, 0.1, 0)
tGlare.BackgroundColor3 = Color3.new(1, 1, 1)
tGlare.BackgroundTransparency = 0.65
Instance.new("UICorner", tGlare).CornerRadius = UDim.new(1, 0)

local tBtn = Instance.new("Frame", iTab)
tBtn.AnchorPoint = Vector2.new(0.5, 0.5)
tBtn.Size = UDim2.new(0, 8, 0, 8)
tBtn.Position = UDim2.new(0.95, 0, 0.5, 0)
tBtn.BackgroundColor3 = Color3.fromRGB(180, 200, 190)
Instance.new("UICorner", tBtn).CornerRadius = UDim.new(1, 0)

local iPhn = Instance.new("Frame", cPhn)
iPhn.AnchorPoint = Vector2.new(0.5, 0.5)
iPhn.Size = UDim2.new(0, 74, 0, 130)
iPhn.Position = UDim2.new(0.5, 0, 0.48, 0)
iPhn.BackgroundColor3 = Color3.fromRGB(22, 26, 32)
Instance.new("UICorner", iPhn).CornerRadius = UDim.new(0, 14)
Instance.new("UIStroke", iPhn).Color = Color3.fromRGB(205, 225, 245)

local pSc = Instance.new("Frame", iPhn)
pSc.Size = UDim2.new(0.84, 0, 0.88, 0)
pSc.Position = UDim2.new(0.08, 0, 0.06, 0)
pSc.BackgroundColor3 = Color3.fromRGB(75, 195, 255)
Instance.new("UICorner", pSc).CornerRadius = UDim.new(0, 9)

local pNotch = Instance.new("Frame", pSc)
pNotch.AnchorPoint = Vector2.new(0.5, 0)
pNotch.Size = UDim2.new(0.42, 0, 0, 6)
pNotch.Position = UDim2.new(0.5, 0, 0.03, 0)
pNotch.BackgroundColor3 = Color3.fromRGB(20, 24, 28)
Instance.new("UICorner", pNotch).CornerRadius = UDim.new(1, 0)

TS:Create(iTab, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Position = UDim2.new(0.5, 0, 0.45, 0)}):Play()
TS:Create(iPhn, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Position = UDim2.new(0.5, 0, 0.45, 0)}):Play()

repeat task.wait(0.05) until sel
pick:Destroy()

local isTab = (sel == "Tablet")
local c1 = isTab and Color3.fromRGB(25, 145, 75) or Color3.fromRGB(25, 115, 195)
local c2 = isTab and Color3.fromRGB(10, 65, 35) or Color3.fromRGB(10, 45, 95)
local acc = isTab and Color3.fromRGB(115, 255, 165) or Color3.fromRGB(105, 220, 255)
local devSub = isTab and "25.12.2026 // TABLET EDITION" or "25.12.2026 // PHONE EDITION"

local bg = Instance.new("Frame", gui)
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.new(1, 1, 1)
bg.BackgroundTransparency = 0.14
bg.BorderSizePixel = 0
local bgG = Instance.new("UIGradient", bg)
bgG.Color = ColorSequence.new(c1, c2)
bgG.Rotation = 135
Instance.new("UIStroke", bg).Color = Color3.new(1, 1, 1)
bg.UIStroke.Thickness = 3

for i = 1, 7 do
	local orb = Instance.new("Frame", bg)
	orb.Size = UDim2.new(0, 70 + i * 18, 0, 70 + i * 18)
	orb.Position = UDim2.new(math.random(10, 85)/100, 0, math.random(10, 80)/100, 0)
	orb.BackgroundColor3 = acc
	orb.BackgroundTransparency = 0.78
	orb.BorderSizePixel = 0
	Instance.new("UICorner", orb).CornerRadius = UDim.new(1, 0)
	TS:Create(orb, TweenInfo.new(2 + i * 0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Position = UDim2.new(math.random(10, 85)/100, 0, math.random(10, 80)/100, 0), BackgroundTransparency = 0.9}):Play()
end -- ЧАСТЬ 3/16

local corner = Instance.new("TextLabel", bg)
corner.Size = UDim2.new(0, 240, 0, 42)
corner.Position = UDim2.new(0, 22, 1, -56)
corner.BackgroundTransparency = 1
corner.Text = "TRADEWIN"
corner.Font = Enum.Font.GothamBlack
corner.TextSize = 28
corner.TextXAlignment = Enum.TextXAlignment.Left
corner.TextColor3 = Color3.new(1, 1, 1)
local cSt = Instance.new("UIStroke", corner)
cSt.Color = c2
cSt.Thickness = 3
cSt.LineJoinMode = Enum.LineJoinMode.Miter

local title = Instance.new("TextLabel", bg)
title.Size = UDim2.new(0, 580, 0, 150)
title.Position = UDim2.new(0.5, -290, 0.5, -75)
title.BackgroundTransparency = 1
title.Text = sel
title.Font = Enum.Font.GothamBlack
title.TextSize = 115
title.TextColor3 = Color3.new(1, 1, 1)
local st1 = Instance.new("UIStroke", title)
st1.Color = c2
st1.Thickness = 6
st1.LineJoinMode = Enum.LineJoinMode.Miter

local tab = Instance.new("Frame", bg)
tab.AnchorPoint = Vector2.new(0.5, 0.5)
tab.Size = UDim2.new(0, 120, 0, 76)
tab.Position = UDim2.new(0.5, -310, 0.5, 0)
tab.BackgroundColor3 = Color3.new(1, 1, 1)
tab.BackgroundTransparency = 0.04
Instance.new("UICorner", tab).CornerRadius = UDim.new(0, 18)
local tG = Instance.new("UIGradient", tab)
tG.Color = ColorSequence.new(c1, c2)
tG.Rotation = 45
local tSt = Instance.new("UIStroke", tab)
tSt.Color = Color3.new(1, 1, 1)
tSt.Thickness = 4

local b1 = Instance.new("Frame", tab)
b1.Size = UDim2.new(0.11, 0, 0, 4)
b1.Position = UDim2.new(0.16, 0, 0, -6)
b1.BackgroundColor3 = Color3.new(1, 1, 1)
b1.BorderSizePixel = 0
Instance.new("UICorner", b1).CornerRadius = UDim.new(1, 0)
local b2 = b1:Clone()
b2.Position = UDim2.new(0.31, 0, 0, -6)
b2.Parent = tab

local cam = Instance.new("Frame", tab)
cam.AnchorPoint = Vector2.new(0.5, 0.5)
cam.Size = UDim2.new(0.016, 0, 0.03, 0)
cam.Position = UDim2.new(0.025, 0, 0.5, 0)
cam.BackgroundColor3 = Color3.new(1, 1, 1)
cam.BorderSizePixel = 0
Instance.new("UIAspectRatioConstraint", cam)
Instance.new("UICorner", cam).CornerRadius = UDim.new(1, 0)

local scr = Instance.new("Frame", tab)
scr.Size = UDim2.new(0.84, 0, 0.9, 0)
scr.Position = UDim2.new(0.05, 0, 0.05, 0)
scr.BackgroundColor3 = Color3.new(1, 1, 1)
scr.BackgroundTransparency = 0.04
Instance.new("UICorner", scr).CornerRadius = UDim.new(0, 12)
local sG = Instance.new("UIGradient", scr)
sG.Color = ColorSequence.new(c1, c2)
sG.Rotation = 135
local s = Instance.new("UIStroke", scr)
s.Color = Color3.new(1, 1, 1)
s.Thickness = 3

local home = Instance.new("Frame", tab)
home.AnchorPoint = Vector2.new(0.5, 0.5)
home.Size = UDim2.new(0.055, 0, 0.11, 0)
home.Position = UDim2.new(0.945, 0, 0.5, 0)
home.BackgroundTransparency = 1
Instance.new("UICorner", home).CornerRadius = UDim.new(0, 6)
local h = Instance.new("UIStroke", home)
h.Color = Color3.new(1, 1, 1)
h.Thickness = 3

local mm2 = Instance.new("TextLabel", scr)
mm2.Size = UDim2.new(0.86, 0, 0.58, 0)
mm2.Position = UDim2.new(0.07, 0, 0.16, 0)
mm2.BackgroundTransparency = 1
mm2.Text = "MM2"
mm2.Font = Enum.Font.GothamBlack
mm2.TextScaled = true
mm2.TextColor3 = Color3.new(1, 1, 1)
local m = Instance.new("UIStroke", mm2)
m.Color = c2
m.Thickness = 5
m.LineJoinMode = Enum.LineJoinMode.Miter

local line = Instance.new("Frame", scr)
line.AnchorPoint = Vector2.new(0.5, 0)
line.Size = UDim2.new(0.32, 0, 0, 3)
line.Position = UDim2.new(0.5, 0, 0.82, 0)
line.BackgroundColor3 = acc
line.BorderSizePixel = 0

local dt = Instance.new("TextLabel", scr)
dt.Size = UDim2.new(0.8, 0, 0.09, 0)
dt.Position = UDim2.new(0.1, 0, 0.85, 0)
dt.BackgroundTransparency = 1
dt.Text = devSub
dt.Font = Enum.Font.GothamBlack
dt.TextScaled = true
dt.TextColor3 = Color3.new(1, 1, 1) -- ЧАСТЬ 4/16

local skip = false
local xBtn = Instance.new("TextButton", gui)
xBtn.Size = UDim2.new(0, 42, 0, 42)
xBtn.Position = UDim2.new(1, -56, 0, 14)
xBtn.BackgroundColor3 = Color3.fromRGB(225, 45, 55)
xBtn.Text = "✕"
xBtn.Font = Enum.Font.GothamBlack
xBtn.TextSize = 24
xBtn.TextColor3 = Color3.new(1, 1, 1)
xBtn.ZIndex = 100
Instance.new("UICorner", xBtn).CornerRadius = UDim.new(0, 10)
local xSt = Instance.new("UIStroke", xBtn)
xSt.Color = Color3.new(1, 1, 1)
xSt.Thickness = 2
xBtn.MouseButton1Click:Connect(function() skip = true if gui and gui.Parent then gui:Destroy() end end)

local trail = true
task.spawn(function()
	while trail and not skip do
		local g = Instance.new("Frame", bg)
		g.AnchorPoint = Vector2.new(0.5, 0.5)
		g.Size = tab.Size
		g.Position = tab.Position
		g.Rotation = tab.Rotation
		g.BackgroundColor3 = acc
		g.BackgroundTransparency = 0.65
		Instance.new("UICorner", g).CornerRadius = UDim.new(0, 18)
		TS:Create(g, TweenInfo.new(0.35), {BackgroundTransparency = 1, Size = UDim2.new(0, 80, 0, 50)}):Play()
		game.Debris:AddItem(g, 0.36)
		task.wait(0.07)
	end
end)

local function waitS(t) local e = 0 while e < t and not skip do e += task.wait(0.05) end end
if not skip then TS:Create(tab, TweenInfo.new(1.4, Enum.EasingStyle.Sine), {Position = UDim2.new(0.5, 160, 0.5, 0), Rotation = 360}):Play() waitS(1.4) end
if not skip then TS:Create(tab, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {Position = UDim2.new(0.5, 250, 0.5, -80), Rotation = 460}):Play() waitS(0.6) end
trail = false
if not skip then
	TS:Create(title, TweenInfo.new(0.4), {TextTransparency = 1}):Play()
	TS:Create(st1, TweenInfo.new(0.4), {Transparency = 1}):Play()
	TS:Create(tab, TweenInfo.new(1.1, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(1, 0, 1, 0), Rotation = 720}):Play()
	waitS(1.1)
end
if not skip then TS:Create(mm2, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 3, true), {Size = UDim2.new(0.92, 0, 0.64, 0), Position = UDim2.new(0.04, 0, 0.13, 0)}):Play() waitS(2.0) end
if not skip and gui and gui.Parent then
	for _, v in ipairs(gui:GetDescendants()) do
		if v:IsA("Frame") then TS:Create(v, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
		elseif v:IsA("TextLabel") or v:IsA("TextButton") then TS:Create(v, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
		elseif v:IsA("UIStroke") then TS:Create(v, TweenInfo.new(0.5), {Transparency = 1}):Play() end
	end
	waitS(0.55)
end
if gui and gui.Parent then gui:Destroy() end

local R, I, S = "RECEDING", "RISING", "STABLE"
_G.V = {
	["Nik's Scythe"]={"Priceless",10,10,S},["Gingerscope"]={16500,5,4,R},["Traveler's Axe"]={6700,5,5,R},["Traveler's Gun"]={4300,5,5,R},
	["Evergun"]={3400,5,4,S},["Evergreen"]={2800,5,4,S},["Constellation"]={2500,5,4,S},["Celestial"]={1925,5,4,S},
	["Turkey"]={1950,5,4,S},["Alienbeam"]={1875,5,4,S},["Raygun"]={1850,5,3,S},["Vampire's Gun"]={1625,5,4,S},
	["Darkshot"]={1450,5,4,S},["Darksword"]={1425,5,4,S},["Vampire's Axe"]={1200,5,4,S},["Blossom"]={1160,5,4,S},
	["Sakura"]={1150,5,4,S},["Snowcannon"]={900,5,3,S},["Bauble"]={875,5,4,S},["Sunrise"]={800,5,4,S},
	["Sunset"]={650,5,3,S},["Emberbow"]={525,5,3,R},["Emberscythe"]={525,5,3,R},["Soul"]={480,5,3,S}
} -- ЧАСТЬ 5/16

local G1 = {
	["Spirit"]={470,5,3,S},["Rainbow Gun"]={405,4,3,S},["Flora"]={400,4,3,S},["Rainbow"]={400,4,3,S},
	["Xenoknife"]={400,4,3,S},["Xenoshot"]={400,4,3,S},["Bloom"]={395,4,3,S},["Heartwand"]={340,4,3,S},
	["Heart Wand"]={340,4,3,S},["Harvester"]={340,3,2,S},["Blizzard"]={250,3,3,S},["Snowstorm"]={250,3,3,S},
	["Icepiercer"]={250,3,2,S},["Flowerwood Gun"]={240,3,3,S},["Flowerwood"]={235,3,3,S},["Ocean"]={235,3,3,S},
	["Waves"]={230,3,3,S},["Corrupt"]={230,3,4,S},["Snow Dagger"]={200,3,3,S},["Treat"]={200,3,3,S},
	["Sweet"]={195,3,3,S},["Bat"]={165,3,2,S},["Borealis"]={130,2,3,S},["Candy"]={130,2,2,S},
	["Candies"]={130,2,2,S},["Embercycle"]={125,2,3,R},["Australis"]={125,2,3,S},["Icecream"]={125,2,3,S},
	["Watergun"]={125,2,3,S},["Immortal"]={120,2,3,R},["Mortal"]={120,2,3,R},["Pearlshine"]={80,1,3,S},
	["Pearl"]={75,1,3,S},["Beachy"]={65,1,2,S},["Heartblade"]={65,1,2,S},["Ornament"]={65,1,2,S},
	["Sands"]={65,1,2,S},["Icebreaker"]={65,1,2,S},["Batwing"]={40,1,2,S},["Red Luger"]={35,1,2,S},
	["Elderwood Scythe"]={35,1,2,S},["Swirly Axe"]={35,1,2,S},["Darkbringer"]={32,1,2,S},["Elderwood Revolver"]={32,1,2,S},
	["Iceblaster"]={32,1,2,S},["Lightbringer"]={32,1,2,S},["Phantom"]={32,1,2,S},["Spectre"]={32,1,2,S},
	["Candleflame"]={30,1,2,S},["Elderwood Blade"]={30,1,2,S},["Makeshift"]={30,1,2,S},["Sugar"]={30,1,2,S},
	["Hallowscythe"]={30,1,2,S},["Green Luger"]={23,1,2,S},["Amerilaser"]={22,1,2,S},["Laser"]={22,1,2,S},
	["Hallowgun"]={20,1,2,S},["Luger"]={20,1,2,S},["Nightblade"]={20,1,2,S},["Shark"]={20,1,2,S},
	["Icebeam"]={18,1,2,S},["Plasmabeam"]={18,1,2,S},["Swirly Gun"]={18,1,2,S},["BattleAxe II"]={17,1,2,S},
	["Blaster"]={17,1,2,S},["Ginger Luger"]={17,1,2,S},["Pixel"]={17,1,2,S},["Logchopper"]={17,1,2,S},
	["Gemstone"]={15,1,2,S},["Iceflake"]={15,1,2,S},["Old Glory"]={15,1,2,S},["Plasmablade"]={15,1,2,S},
	["Slasher"]={15,1,2,S},["Vampire's Edge"]={15,1,2,S},["Deathshard"]={13,1,2,S},["Eternalcane"]={13,1,2,S},
	["Gingerblade"]={13,1,2,S},["Jinglegun"]={13,1,2,S},["Lugercane"]={13,1,2,S},["Minty"]={13,1,2,S},
	["Nebula"]={13,1,2,S},["Virtual"]={13,1,2,S},["Icewing"]={13,1,2,S},["BattleAxe"]={12,1,2,S},
	["Cookiecane"]={12,1,2,S},["Gingermint"]={12,1,2,S},["Swirly Blade"]={12,1,2,S},["Chill"]={10,1,2,S},
	["Clockwork"]={10,1,2,S},["Fang"]={10,1,2,S},["Frostsaber"]={10,1,2,S},["Heat"]={10,1,2,S},
	["Spider"]={10,1,2,S},["Tides"]={10,1,2,S},["Bioblade"]={8,1,2,S},["Eternal III"]={8,1,2,S},
	["Eternal IV"]={8,1,2,S},["Hallow's Blade"]={8,1,2,S},["Hallow's Edge"]={8,1,2,S},["Saw"]={8,1,2,S},
	["Blood"]={8,1,2,S},["Ghost"]={8,1,2,S},["America"]={7,1,2,S},["Boneblade"]={7,1,2,S}
}
for k, v in pairs(G1) do _G.V[k] = v end -- ЧАСТЬ 6/16

local T2 = {
	["Eternal"]={7,1,2,S},["Eternal II"]={7,1,2,S},["Frostbite"]={7,1,2,S},["Ghostblade"]={7,1,2,S},
	["Ice Dragon"]={7,1,2,S},["Ice Shard"]={7,1,2,S},["Prismatic"]={7,1,2,S},["Pumpking"]={7,1,2,S},
	["Handsaw"]={7,1,2,S},["Xmas"]={7,1,2,S},["Prince"]={6,1,2,S},["Shadow"]={6,1,2,S},
	["Eggblade"]={5,1,2,S},["Flames"]={5,1,2,S},["Snowflake"]={5,1,2,S},["Winter's Edge"]={5,1,2,S},
	["Phaser"]={5,1,2,S},["Peppermint"]={4,1,2,S},["Cowboy"]={4,1,2,S},["Golden"]={4,1,2,S},
	["Cookieblade"]={3,1,2,S},["Blue Seer"]={3,1,1,S},["Purple Seer"]={3,1,1,S},["Red Seer"]={3,1,1,S},
	["Seer"]={3,1,1,S},["Splitter"]={3,1,2,S},["Orange Seer"]={2,1,1,S},["Yellow Seer"]={2,1,1,S}
}
for k, v in pairs(T2) do _G.V[k] = v end

local C = {
	["Chroma Traveler's Gun"]={135000,8,10,S},["Chroma Evergun"]={52000,7,8,S},["Chroma Evergreen"]={43000,7,7,S},
	["Chroma Bauble"]={31000,7,7,S},["Chroma Constellation"]={27500,6,6,S},["Chroma Vampire's Gun"]={24000,6,6,S},
	["Chroma Alienbeam"]={19500,6,6,S},["Chroma Raygun"]={12500,5,5,S},["Chroma Sunrise"]={9000,5,5,S},
	["Chroma Snowcannon"]={7750,5,5,S},["Chroma Emberscythe"]={7000,6,5,S},["Chroma Sunset"]={6400,5,5,S},
	["Chroma Swirly Gun"]={5750,6,6,S},["Chroma Gingerspray"]={5500,6,6,S},["Chroma Blizzard"]={5500,5,5,S},
	["Chroma Shade"]={5250,6,5,S},["Chroma Emberbow"]={4250,5,5,S},["Chroma Snowstorm"]={4250,5,5,S},
	["Chroma Heart"]={3500,5,4,S},["Chroma Heartwand"]={3500,5,4,S},["Chroma Heart Wand"]={3500,5,4,S},
	["Chroma Cookiegun"]={3000,6,5,S},["Chroma Snow Dagger"]={2350,5,4,S},["Chroma Watergun"]={2150,5,4,S},
	["Chroma Lollipop"]={2000,5,5,S},["Chroma Ornament"]={1875,5,4,S},["Chroma Heal"]={1775,5,4,S},
	["Chroma Dye"]={1775,5,4,S},["Chroma Sweet"]={1725,5,4,S},["Chroma Icecream"]={1400,5,4,S},
	["Chroma Embersickle"]={1300,5,4,S},["Chroma Immortal"]={1275,5,4,S},["Chroma Deathly"]={1250,5,4,S},
	["Chroma Frosting"]={1100,5,5,S},["Chroma Icing"]={1100,5,5,S},["Chroma Sands"]={850,5,4,S},
	["Chroma Beach"]={800,5,4,S},["Chroma Beachy"]={800,5,4,S},["Chroma Darkbringer"]={65,1,2,S},
	["Chroma Lightbringer"]={60,1,2,S},["Chroma Luger"]={50,1,2,S},["Chroma Candleflame"]={40,1,2,S},
	["Chroma Laser"]={40,1,2,S},["Chroma Elderwood Blade"]={37,1,2,S},["Chroma Swirly Blade"]={35,1,2,S},
	["Chroma Deathshard"]={33,1,2,S},["Chroma Cookiecane"]={32,1,2,S},["Chroma Fang"]={32,1,2,S},
	["Chroma Gemstone"]={32,1,2,S},["Chroma Shark"]={32,1,2,S},["Chroma Slasher"]={30,1,2,S},
	["Chroma Heat"]={28,1,2,S},["Chroma Seer"]={27,1,2,S},["Chroma Tides"]={27,1,2,S},
	["Chroma Gingerblade"]={25,1,2,S},["Chroma Saw"]={23,1,2,S},["Chroma Boneblade"]={22,1,2,S}
}
for k, v in pairs(C) do _G.V[k] = v end -- ЧАСТЬ 7/16

local RU = {
	["Проникатель льда"]="Icepiercer",["Жнец"]="Harvester",["Сахар"]="Sugar",["Конфета"]="Candy",["Конфеты"]="Candy",
	["Летучее крыло"]="Batwing",["Летучий крыло"]="Batwing",["Летучии крыло"]="Batwing",["Ледяное крыло"]="Icewing",
	["Ледяные крылья"]="Icewing",["Ледоруб"]="Icebreaker",["Ледокол"]="Icebreaker",["Сердцеед"]="Heartblade",
	["Тёмный вестник"]="Darkbringer",["Тёмный Приносящий"]="Darkbringer",["Светлый вестник"]="Lightbringer",
	["Светлый Приносящий"]="Lightbringer",["Люгер"]="Luger",["Красный люгер"]="Red Luger",["Зелёный люгер"]="Green Luger",
	["Коса старейшины"]="Elderwood Scythe",["Коса из Старого Дерева"]="Elderwood Scythe",["Револьвер старейшины"]="Elderwood Revolver",
	["Клинок старейшины"]="Elderwood Blade",["Лазер"]="Laser",["Акула"]="Shark",["Ночной клинок"]="Nightblade",
	["Пламя"]="Flames",["Тепло"]="Heat",["Прилив"]="Tides",["Клык"]="Fang",["Пила"]="Saw",["Призрак"]="Ghost",
	["Кровь"]="Blood",["Коса Ника"]="Nik's Scythe",["Искажённый"]="Corrupt",["Коррумпированный"]="Corrupt",
	["Песок"]="Sands",["Затененный"]="Shadow",["Затенённый"]="Shadow",["Смертный"]="Mortal",
	["Безделушка"]="Bauble",["Созвездие"]="Constellation",["Вечнозеленые"]="Evergreen",["Леденец"]="Lollipop",
	["Мороженое"]="Icecream",["Снежный кинжал"]="Snow Dagger",["Восход"]="Sunrise",["Закат"]="Sunset"
}

_G.RunId = (_G.RunId or 0) + 1
local myRun = _G.RunId
local G = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
for _, v in ipairs(G:GetDescendants()) do
	if v.Name == "ValTag" or v.Name == "TrTag" or v.Name == "ValStroke" or v.Name == "SRBox" then v:Destroy() end
end
if G:FindFirstChild("MM2ValUI") then G.MM2ValUI:Destroy() end

local ui = Instance.new("ScreenGui", G)
ui.Name = "MM2ValUI" ui.IgnoreGuiInset = true ui.ResetOnSpawn = false ui.DisplayOrder = 999

local ck = Instance.new("TextLabel", ui)
ck.Size = UDim2.new(0, 44, 0, 44) ck.Position = UDim2.new(0, 14, 0, 55) ck.BackgroundColor3 = Color3.fromRGB(25, 115, 245)
ck.Text = "✓" ck.Font = Enum.Font.FredokaOne ck.TextSize = 30 ck.TextColor3 = Color3.new(1, 1, 1) ck.Active = true ck.Draggable = true
Instance.new("UICorner", ck).CornerRadius = UDim.new(0, 8)
local cks = Instance.new("UIStroke", ck) cks.Color = Color3.fromRGB(10, 45, 110) cks.Thickness = 2

local bar = Instance.new("Frame", ui)
bar.AnchorPoint = Vector2.new(0.5, 0)
bar.Size = UDim2.new(0.42, 0, 0.11, 0)
bar.Position = UDim2.new(0.5, 0, 0.015, 0)
bar.BackgroundColor3 = Color3.new(1, 1, 1) bar.BackgroundTransparency = 0.05 bar.Visible = false bar.Active = true bar.Draggable = true
local bLim = Instance.new("UISizeConstraint", bar) bLim.MinSize = Vector2.new(310, 60) bLim.MaxSize = Vector2.new(440, 82)
Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 14)
local bGr = Instance.new("UIGradient", bar) bGr.Rotation = 90
local bs = Instance.new("UIStroke", bar) bs.Thickness = 2.5 -- ЧАСТЬ 8/16

local function mkBox(x, w, c1, c2)
	local f = Instance.new("Frame", bar)
	f.Size = UDim2.new(w, -8, 0.45, 0) f.Position = UDim2.new(x, 4, 0.48, 0) f.BackgroundColor3 = Color3.fromRGB(35, 38, 48) f.BackgroundTransparency = 0.15
	Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
	local l = Instance.new("TextLabel", f)
	l.Size = UDim2.new(1, -6, 1, -2) l.Position = UDim2.new(0, 3, 0, 1) l.BackgroundTransparency = 1 l.Font = Enum.Font.FredokaOne l.TextScaled = true l.Text = "0" l.TextColor3 = Color3.new(1, 1, 1)
	local s = Instance.new("UIStroke", l) s.Color = Color3.fromRGB(15, 15, 25) s.Thickness = 1.6
	if c1 then local g = Instance.new("UIGradient", l) g.Rotation = 90 g.Color = ColorSequence.new(c1, c2 or c1) end
	return l
end

local stL = Instance.new("TextLabel", bar)
stL.Size = UDim2.new(1, -16, 0.38, 0) stL.Position = UDim2.new(0, 8, 0.05, 0) stL.BackgroundTransparency = 1 stL.Font = Enum.Font.FredokaOne stL.TextScaled = true stL.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UIStroke", stL).Thickness = 1.8

local myL = mkBox(0, 0.34, Color3.fromRGB(130, 255, 170), Color3.fromRGB(40, 210, 95))
local dfL = mkBox(0.34, 0.32)
local thL = mkBox(0.66, 0.34, Color3.fromRGB(255, 150, 180), Color3.fromRGB(235, 65, 105))

local function fmt(n) local s = tostring(n) while true do local k s, k = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2") if k == 0 then break end end return s end
local function vis(o)
	while o and o ~= G do
		if o:IsA("GuiObject") and not o.Visible then return false end
		if o:IsA("ScreenGui") and not o.Enabled then return false end
		o = o.Parent
	end
	return o == G
end
local function qty(s) for _, c in ipairs(s:GetDescendants()) do if c:IsA("TextLabel") and c.Name ~= "ValTag" and c.Name ~= "TrTag" and c.Visible then local n = c.Text:gsub("%s+", ""):match("^[xX×](%d+)$") if n and tonumber(n) > 1 then return tonumber(n) end end end return 1 end

if _G.MM2Conns then for _, c in ipairs(_G.MM2Conns) do pcall(function() c:Disconnect() end) end end
_G.MM2Conns = {}
local function addC(s, f) local c = s:Connect(f) table.insert(_G.MM2Conns, c) return c end

local BAN = {["Цветок"] = 1, ["Закат"] = 1}
local function badCol(c)
	local r, g, b = c.R * 255, c.G * 255, c.B * 255
	return not (b > 120 and r > 180) and ((math.abs(r - g) < 22 and math.abs(g - b) < 22 and r > 95 and r < 215) or (g > r + 35 and g > b + 20) or (b > r + 35 and g > r + 10) or (r > g + 55 and r > b + 55 and g < 115 and b < 95))
end
local function isChroma(c, l)
	if l.Text:lower():find("chroma") or l.Text:lower():find("цветн") then return true end
	for _, x in ipairs(c:GetDescendants()) do
		if x.Name ~= "ValTag" and x.Name ~= "TrTag" and x.Name ~= "SRBox" then
			if x.Name:lower():find("chroma") and (not x:IsA("GuiObject") or x.Visible) then return true end
		end
	end
	return false
end
local function isLow(o, ch)
	if ch then return false end
	local t = o.Text:gsub("^%s*(.-)%s*$", "%1")
	if BAN[t] or badCol(o.TextColor3) then return true end
	local p = o.Parent
	return p and p:IsA("GuiObject") and p.BackgroundTransparency < 0.5 and badCol(p.BackgroundColor3)
end -- ЧАСТЬ 9/16

local function mkSR(p, y, lt, v)
	local lb = Instance.new("TextLabel", p)
	lb.Size = isTab and UDim2.new(0.38, 0, 0.44, 0) or UDim2.new(0, 18, 0, 26)
	lb.Position = isTab and UDim2.new(0, 0, y, 0) or UDim2.new(1, -49, 0, y + 1)
	lb.BackgroundTransparency = 1 lb.Font = Enum.Font.FredokaOne lb.TextScaled = true lb.Text = lt lb.TextColor3 = Color3.new(1, 1, 1) lb.ZIndex = 11
	Instance.new("UIStroke", lb).Thickness = isTab and 1.6 or 1.8
	local f = Instance.new("Frame", p) f.Name = lt .. "F"
	if isTab then
		f.AnchorPoint = Vector2.new(1, 0)
		f.Size = UDim2.new(0.56, 0, 0.46, 0) f.Position = UDim2.new(0.98, 0, y, 0)
		Instance.new("UIAspectRatioConstraint", f)
	else
		f.Size = UDim2.new(0, 28, 0, 28) f.Position = UDim2.new(1, -29, 0, y)
	end
	f.BackgroundTransparency = 1 f.ZIndex = 11
	Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
	local st = Instance.new("UIStroke", f) st.Color = Color3.new(1, 1, 1) st.Thickness = isTab and 1.6 or 1.8
	local c = Instance.new("TextLabel", f) c.Name = "Tx" c.Size = UDim2.new(1, -2, 1, -2) c.Position = UDim2.new(0, 1, 0, 1) c.BackgroundTransparency = 1 c.Font = Enum.Font.FredokaOne c.TextScaled = true c.Text = tostring(v) c.TextColor3 = Color3.new(1, 1, 1) c.ZIndex = 12
	local ts = Instance.new("UIStroke", c) ts.Color = Color3.fromRGB(15, 15, 25) ts.Thickness = isTab and 1.8 or 2
end

local cards, qBar, trGui = {}, false, nil
local function clrCard(c) cards[c] = nil if c then for _, n in ipairs({"ValTag", "TrTag", "ValStroke", "SRBox"}) do local x = c:FindFirstChild(n) if x then x:Destroy() end end end end

local function updBar()
	if _G.RunId ~= myRun then return end
	local act, myS, thS, myP, thP = false, 0, 0, false, false
	for c, inf in pairs(cards) do
		local o = inf.lbl
		if not c.Parent or not o.Parent or not vis(o) or isLow(o, inf.ch) then clrCard(c)
		elseif inf.offer then
			act = true
			local v = inf.val
			if type(v) == "number" then if inf.offer == "YourOffer" then myS += v * inf.q else thS += v * inf.q end
			else if inf.offer == "YourOffer" then myP = true else thP = true end end
		end
	end
	if not act and trGui and trGui.Parent and trGui.Enabled then
		for _, f in ipairs(trGui:GetDescendants()) do if (f.Name == "YourOffer" or f.Name == "TheirOffer") and vis(f) then act = true break end end
	end
	bar.Visible = act
	if act then
		myL.Text = myP and "Priceless" or fmt(myS) thL.Text = thP and "Priceless" or fmt(thS)
		local df = thS - myS
		if myP or thP then stL.Text = "★ PRICELESS ★" dfL.Text = "" stL.TextColor3 = Color3.fromRGB(255, 225, 75) bs.Color = Color3.fromRGB(255, 215, 65) bGr.Color = ColorSequence.new(Color3.fromRGB(65, 50, 15), Color3.fromRGB(35, 25, 10))
		elseif df > 0 then stL.Text = df >= 300 and "🔥 BIG WIN 🔥" or "✨ SMALL WIN ✨" dfL.Text = "+" .. fmt(df) stL.TextColor3 = Color3.fromRGB(90, 255, 125) bs.Color = Color3.fromRGB(75, 245, 115) bGr.Color = ColorSequence.new(Color3.fromRGB(20, 65, 38), Color3.fromRGB(12, 35, 22))
		elseif df < 0 then stL.Text = df <= -300 and "💀 BIG LOSE 💀" or "⚠ SMALL LOSE ⚠" dfL.Text = "-" .. fmt(math.abs(df)) stL.TextColor3 = Color3.fromRGB(255, 95, 115) bs.Color = Color3.fromRGB(245, 75, 95) bGr.Color = ColorSequence.new(Color3.fromRGB(70, 22, 32), Color3.fromRGB(38, 12, 18))
		else stL.Text = "⚖ FAIR TRADE ⚖" dfL.Text = "0" stL.TextColor3 = Color3.fromRGB(130, 210, 255) bs.Color = Color3.fromRGB(105, 185, 255) bGr.Color = ColorSequence.new(Color3.fromRGB(25, 42, 75), Color3.fromRGB(15, 24, 45)) end
		dfL.TextColor3 = stL.TextColor3
	end
end
local function reqBar() if not qBar then qBar = true task.defer(function() qBar = false pcall(updBar) end) end end
task.spawn(function() while _G.RunId == myRun and task.wait(0.4) do if bar.Visible then pcall(updBar) end end end) -- ЧАСТЬ 10/16

local function getCard(o, g)
	local offer, pr = nil, o.Parent
	while pr and pr ~= g do
		if pr.Name == "YourOffer" or pr.Name == "TheirOffer" then offer = pr.Name break end
		pr = pr.Parent
	end
	local minS = isTab and 45 or 52
	local maxS = isTab and 700 or 450
	local c = o.Parent
	while c and c ~= g do
		if c:IsA("GuiObject") and c.AbsoluteSize.X >= minS and c.AbsoluteSize.Y >= minS and c.AbsoluteSize.X <= maxS and c.AbsoluteSize.Y <= maxS then break end
		c = c.Parent
	end
	if offer and c and c.Parent and c.Parent:IsA("GuiObject") and c.Parent.AbsoluteSize.Y > c.AbsoluteSize.Y and c.Parent.AbsoluteSize.Y <= maxS then c = c.Parent end
	return (c and c ~= g) and c or nil, offer
end

local function hasHdr(c)
	for _, x in ipairs(c:GetDescendants()) do
		if x:IsA("TextLabel") and x.Visible and (x.Text:find("OFFER") or x.Text:find("ПРЕДЛОЖ")) then return true end
	end
	return false
end

local function chkLbl(o, g)
	if _G.RunId ~= myRun or not o.Parent or o.Name == "ValTag" or o.Name == "TrTag" or o.Name == "Tx" or o.Name == "Ic" then return end
	local c, offer = getCard(o, g)
	if not c then return end
	if o.Text:gsub("%s+", ""):match("^[xX×]%d+$") then if cards[c] then chkLbl(cards[c].lbl, g) end return end
	local t = o.Text:gsub("^%s*(.-)%s*$", "%1")
	local clean = t:gsub("^[Cc]hroma%s+", ""):gsub("^Цветность%s+", "")
	local base = RU[clean] or clean
	local ch = isChroma(c, o)
	if not (_G.V[base] or _G.V["Chroma " .. base]) or not vis(o) or isLow(o, ch) then if cards[c] and cards[c].lbl == o then clrCard(c) reqBar() end return end
	local d = (ch and _G.V["Chroma " .. base]) or _G.V[base]
	if t == "Laser" and not ch and o.TextColor3.R > 0.75 and o.TextColor3.G > 0.65 and o.TextColor3.B < 0.4 then d = {8, 1, 2, S} end
	if not d then return end
	local v, sVal, rVal, trVal = unpack(d)
	local q = qty(c)
	cards[c] = {lbl = o, offer = offer, val = v, q = q, ch = ch}
	local l = c:FindFirstChild("ValTag") or Instance.new("TextLabel", c)
	l.Name = "ValTag" l.ZIndex = 10 l.BackgroundTransparency = 1 l.Font = Enum.Font.FredokaOne l.TextScaled = true l.TextXAlignment = Enum.TextXAlignment.Left l.TextColor3 = Color3.new(1, 1, 1)
	if not l:FindFirstChild("UIStroke") then local st = Instance.new("UIStroke", l) st.Color = Color3.fromRGB(15, 15, 25) st.Thickness = isTab and 2 or 2.2 end
	l.Text = type(v) == "number" and fmt(v * q) or tostring(v)

	if isTab then
		local cw, ch_sz = c.AbsoluteSize.X, c.AbsoluteSize.Y
		local top = (offer and hasHdr(c)) and math.clamp(ch_sz * 0.17, 24, 34) or 0
		local boxH = math.max(ch_sz - top, 40)
		local srW = math.clamp(cw * 0.46, 32, 50)
		local srH = math.clamp(boxH * 0.42, 34, 56)
		l.Size = offer and UDim2.new(1, -(srW + 8), 0, math.clamp(boxH * 0.2, 15, 24)) or UDim2.new(0.7, 0, 0, 28)
		l.Position = UDim2.new(0, 4, 0, offer and (top + 4) or 4)
		if offer then
			local sr = c:FindFirstChild("SRBox")
			if not sr then sr = Instance.new("Frame", c) sr.Name = "SRBox" sr.BackgroundTransparency = 1 sr.ZIndex = 11 mkSR(sr, 0, "S", sVal or 1) mkSR(sr, 0.52, "R", rVal or 1) end
			sr.Size = UDim2.new(0, srW, 0, srH) sr.Position = UDim2.new(1, -(srW + 3), 0, top + 4)
			sr.SF.Tx.Text = tostring(sVal or 1) sr.RF.Tx.Text = tostring(rVal or 1)
			local vs = c:FindFirstChild("ValStroke") or Instance.new("Frame", c)
			vs.Name = "ValStroke" vs.Size = UDim2.new(1, 0, 1, -top) vs.Position = UDim2.new(0, 0, 0, top) vs.BackgroundTransparency = 1 vs.ZIndex = 9
			if not vs:FindFirstChild("UIStroke") then local st2 = Instance.new("UIStroke", vs) st2.Color = Color3.new(1, 1, 1) st2.Thickness = 2 end
			local tr = c:FindFirstChild("TrTag") or Instance.new("Frame", c)
			if not tr:FindFirstChild("Tx") then
				tr.Name = "TrTag" tr.BackgroundColor3 = Color3.fromRGB(32, 36, 48) tr.BackgroundTransparency = 0.14 tr.ZIndex = 10 Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
				local ts = Instance.new("UIStroke", tr) ts.Color = Color3.fromRGB(220, 225, 245) ts.Thickness = 1.2
				local ic = Instance.new("TextLabel", tr) ic.Name = "Ic" ic.Size = UDim2.new(0.18, 0, 0.8, 0) ic.Position = UDim2.new(0.05, 0, 0.1, 0) ic.BackgroundTransparency = 1 ic.Font = Enum.Font.GothamBlack ic.TextScaled = true ic.TextColor3 = Color3.new(1, 1, 1) ic.ZIndex = 11 Instance.new("UIStroke", ic).Thickness = 1.3
				local tx = Instance.new("TextLabel", tr) tx.Name = "Tx" tx.BackgroundTransparency = 1 tx.Font = Enum.Font.FredokaOne tx.TextScaled = true tx.TextColor3 = Color3.new(1, 1, 1) tx.ZIndex = 11
			end
			local trH = math.clamp(boxH * 0.13, 13, 17)
			local nmH = math.clamp(boxH * 0.17, 16, 22)
			tr.Size = UDim2.new(1, -8, 0, trH) tr.Position = UDim2.new(0, 4, 1, -(nmH + trH + 3))
			local st = trVal or S tr.Tx.Text = st
			if st == S then tr.Ic.Visible = false tr.Tx.Size = UDim2.new(0.9, 0, 0.85, 0) tr.Tx.Position = UDim2.new(0.05, 0, 0.07, 0)
			else tr.Ic.Visible = true tr.Ic.Text = st == R and "▼" or "▲" tr.Tx.Size = UDim2.new(0.7, 0, 0.85, 0) tr.Tx.Position = UDim2.new(0.25, 0, 0.07, 0) end
		end
	else
		l.Size = UDim2.new(0.7, 0, 0, offer and 22 or 30) l.Position = UDim2.new(0, 6, 0, offer and 34 or 4)
		if offer then
			local sr = c:FindFirstChild("SRBox")
			if not sr then sr = Instance.new("Frame", c) sr.Name = "SRBox" sr.BackgroundTransparency = 1 sr.ZIndex = 11 mkSR(sr, 0, "S", sVal or 1) mkSR(sr, 30, "R", rVal or 1) end
			sr.Size = UDim2.new(0, 52, 0, 58) sr.Position = UDim2.new(1, -55, 1, -99)
			sr.SF.Tx.Text = tostring(sVal or 1) sr.RF.Tx.Text = tostring(rVal or 1)
			local vs = c:FindFirstChild("ValStroke") or Instance.new("Frame", c) vs.Name = "ValStroke" vs.Size = UDim2.new(1, 0, 1, -30) vs.Position = UDim2.new(0, 0, 0, 30) vs.BackgroundTransparency = 1 vs.ZIndex = 9
			if not vs:FindFirstChild("UIStroke") then local st2 = Instance.new("UIStroke", vs) st2.Color = Color3.new(1, 1, 1) st2.Thickness = 2 end
			local tr = c:FindFirstChild("TrTag") or Instance.new("Frame", c)
			if not tr:FindFirstChild("Tx") then
				tr.Name = "TrTag" tr.BackgroundColor3 = Color3.fromRGB(32, 36, 48) tr.BackgroundTransparency = 0.14 tr.ZIndex = 10 Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
				local ts = Instance.new("UIStroke", tr) ts.Color = Color3.fromRGB(220, 225, 245) ts.Thickness = 1.3
				local ic = Instance.new("TextLabel", tr) ic.Name = "Ic" ic.Size = UDim2.new(0, 14, 0, 14) ic.Position = UDim2.new(0, 5, 0.5, -7) ic.BackgroundTransparency = 1 ic.Font = Enum.Font.GothamBlack ic.TextScaled = true ic.TextColor3 = Color3.new(1, 1, 1) ic.ZIndex = 11 Instance.new("UIStroke", ic).Thickness = 1.4
				local tx = Instance.new("TextLabel", tr) tx.Name = "Tx" tx.BackgroundTransparency = 1 tx.Font = Enum.Font.FredokaOne tx.TextScaled = true tx.TextColor3 = Color3.new(1, 1, 1) tx.ZIndex = 11
			end
			tr.Size = UDim2.new(1, -10, 0, 16) tr.Position = UDim2.new(0, 5, 1, -38)
			local st = trVal or S tr.Tx.Text = st
			if st == S then tr.Ic.Visible = false tr.Tx.Size = UDim2.new(1, -8, 1, -2) tr.Tx.Position = UDim2.new(0, 4, 0, 1)
			else tr.Ic.Visible = true tr.Ic.Text = st == R and "▼" or "▲" tr.Tx.Size = UDim2.new(1, -22, 1, -2) tr.Tx.Position = UDim2.new(0, 18, 0, 1) end
		end
	end
	reqBar()
end

local IGN, scanQ = {MM2ValUI = 1, TradeWinSplash = 1, Chat = 1, BubbleChat = 1, Freecam = 1, TopBar = 1}, {}
local function reScan(g)
	if scanQ[g] then return end
	scanQ[g] = true
	task.defer(function()
		scanQ[g] = nil
		if _G.RunId == myRun then for _, d in ipairs(g:GetDescendants()) do if d:IsA("TextLabel") then chkLbl(d, g) end end end
	end)
end
local function bind(d, g)
	if d:IsA("TextLabel") then addC(d:GetPropertyChangedSignal("Text"), function() chkLbl(d, g) end) addC(d:GetPropertyChangedSignal("Visible"), function() chkLbl(d, g) reqBar() end) chkLbl(d, g)
	elseif d:IsA("GuiObject") then addC(d:GetPropertyChangedSignal("Visible"), function() if d.Visible then reScan(g) reqBar() end end)
	elseif d:IsA("UIGradient") then task.defer(function() local c = getCard(d, g) if c and cards[c] then chkLbl(cards[c].lbl, g) end end) end
end
local function hookGui(g)
	if not g:IsA("ScreenGui") or IGN[g.Name] then return end
	if g.Name:find("Trade") then trGui = g end
	addC(g:GetPropertyChangedSignal("Enabled"), function() if g.Enabled then reScan(g) end reqBar() end)
	for _, d in ipairs(g:GetDescendants()) do bind(d, g) end
	addC(g.DescendantAdded, function(d) if _G.RunId == myRun then bind(d, g) end end)
end
for _, g in ipairs(G:GetChildren()) do hookGui(g) end
addC(G.ChildAdded, function(g) if _G.RunId == myRun then hookGui(g) end end)
reqBar()
]=]-- ЧАСТЬ 11/16

local env = getgenv and getgenv() or _G
env.P1 = [=[
repeat task.wait() until game:IsLoaded()
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local HS = game:GetService("HttpService")
local RS = game:GetService("RunService")
local CG = game:GetService("CoreGui")

if CG:FindFirstChild("MM2ProHub") then CG.MM2ProHub:Destroy() end
local env = getgenv and getgenv() or _G

local cfgName = "MM2Hub_Save.json"
local saved = {}
if isfile and isfile(cfgName) then pcall(function() saved = HS:JSONDecode(readfile(cfgName)) end) end

env.AutoRun = (saved.AutoRun ~= nil) and saved.AutoRun or true
env.ShowStats = (saved.ShowStats ~= nil) and saved.ShowStats or true
env.IsRainbow = saved.IsRainbow or false
env.BgIdx = saved.BgIdx or 1
env.FontIdx = saved.FontIdx or 1
env.ValColor = saved.Col and Color3.new(saved.Col[1], saved.Col[2], saved.Col[3]) or Color3.fromRGB(255, 210, 50)
env.Fonts = {Enum.Font.FredokaOne, Enum.Font.GothamBlack, Enum.Font.Bangers, Enum.Font.Arcade, Enum.Font.LuckiestGuy}
env.ValFont = env.Fonts[env.FontIdx] or Enum.Font.FredokaOne

env.SaveCfg = function()
	if not writefile then return end
	local c = env.ValColor
	pcall(function()
		writefile(cfgName, HS:JSONEncode({
			AutoRun = env.AutoRun, ShowStats = env.ShowStats, IsRainbow = env.IsRainbow,
			BgIdx = env.BgIdx, FontIdx = env.FontIdx, Col = {c.R, c.G, c.B}
		}))
	end)
end

local qot = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
env.ArmAuto = function()
	if not qot or not env.AutoRun or not env.FullPayload then return end
	pcall(qot, env.FullPayload)
end
]=] -- ЧАСТЬ 12/16

local env = getgenv and getgenv() or _G
env.P2 = [=[
local glowObjs, activeSw, chromaBg = {}, {}, {}
local chromaMM2 = {
	Color3.fromRGB(235, 35, 75), Color3.fromRGB(165, 45, 255),
	Color3.fromRGB(35, 135, 255), Color3.fromRGB(25, 215, 145),
	Color3.fromRGB(245, 185, 35), Color3.fromRGB(225, 45, 175)
}

env.AddChromaGlow = function(frame, thick, onlySingle)
	local s1 = Instance.new("UIStroke", frame) s1.Thickness = thick or 1.8 s1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local s2
	if not onlySingle then
		s2 = Instance.new("UIStroke", frame) s2.Thickness = (thick or 1.8) + 3.5 s2.Transparency = 0.72 s2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	end
	table.insert(glowObjs, {s1, s2})
end

RS.RenderStepped:Connect(function()
	local t = tick() * 0.85
	local idx = math.floor(t) % #chromaMM2 + 1
	local nxt = (idx % #chromaMM2) + 1
	local col = chromaMM2[idx]:Lerp(chromaMM2[nxt], t % 1)
	env.CurGlow = col
	for i = #glowObjs, 1, -1 do
		local g = glowObjs[i]
		if g[1].Parent then
			g[1].Color = col
			if g[2] then g[2].Color = col end
		else table.remove(glowObjs, i) end
	end
	for i = #activeSw, 1, -1 do
		local sw = activeSw[i]
		if sw[1].Parent then if sw[2]() then sw[1].BackgroundColor3 = col end else table.remove(activeSw, i) end
	end
	for i = #chromaBg, 1, -1 do
		if chromaBg[i].Parent then chromaBg[i].BackgroundColor3 = col else table.remove(chromaBg, i) end
	end
end)

local hGui = Instance.new("ScreenGui", CG) hGui.Name = "MM2ProHub" hGui.ResetOnSpawn = false hGui.IgnoreGuiInset = true hGui.DisplayOrder = 9999
local dim = Instance.new("Frame", hGui) dim.Size = UDim2.new(1, 0, 1, 0) dim.BackgroundColor3 = Color3.fromRGB(2, 2, 4) dim.BackgroundTransparency = 1 dim.Visible = false dim.ZIndex = 1

local pill = Instance.new("Frame", hGui) pill.AnchorPoint = Vector2.new(0.5, 0.5) pill.Size = UDim2.new(0, 142, 0, 36) pill.Position = UDim2.new(0.5, 0, 0.12, 0) pill.BackgroundColor3 = Color3.fromRGB(14, 13, 18) pill.Visible = false pill.Active = true pill.ZIndex = 5 Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
env.AddChromaGlow(pill, 1.8)
]=] -- ЧАСТЬ 13/16

local env = getgenv and getgenv() or _G
env.P3 = [=[
local dragZone = Instance.new("TextButton", pill) dragZone.Size = UDim2.new(0, 36, 1, 0) dragZone.BackgroundColor3 = Color3.fromRGB(24, 22, 30) dragZone.Text = "" dragZone.AutoButtonColor = false dragZone.ZIndex = 6 Instance.new("UICorner", dragZone).CornerRadius = UDim.new(1, 0)

local ic = Instance.new("Frame", dragZone) ic.AnchorPoint = Vector2.new(0.5, 0.5) ic.Size = UDim2.new(0, 16, 0, 16) ic.Position = UDim2.new(0.5, 0, 0.5, 0) ic.BackgroundTransparency = 1 ic.ZIndex = 7
local cWhite = Color3.fromRGB(225, 225, 240)
local barH = Instance.new("Frame", ic) barH.AnchorPoint = Vector2.new(0.5, 0.5) barH.Size = UDim2.new(0, 12, 0, 2) barH.Position = UDim2.new(0.5, 0, 0.5, 0) barH.BackgroundColor3 = cWhite barH.BorderSizePixel = 0 barH.ZIndex = 7
local barV = Instance.new("Frame", ic) barV.AnchorPoint = Vector2.new(0.5, 0.5) barV.Size = UDim2.new(0, 2, 0, 12) barV.Position = UDim2.new(0.5, 0, 0.5, 0) barV.BackgroundColor3 = cWhite barV.BorderSizePixel = 0 barV.ZIndex = 7
for _, p in ipairs({{0,-6,4,2},{0,-5,2,2},{0,6,4,2},{0,5,2,2},{-6,0,2,4},{-5,0,2,2},{6,0,2,4},{5,0,2,2}}) do
	local tip = Instance.new("Frame", ic) tip.AnchorPoint = Vector2.new(0.5, 0.5) tip.Position = UDim2.new(0.5, p[1], 0.5, p[2]) tip.Size = UDim2.new(0, p[3], 0, p[4]) tip.BackgroundColor3 = cWhite tip.BorderSizePixel = 0 tip.ZIndex = 8
end

local pOpen = Instance.new("TextButton", pill) pOpen.Size = UDim2.new(1, -38, 1, 0) pOpen.Position = UDim2.new(0, 36, 0, 0) pOpen.BackgroundTransparency = 1 pOpen.Text = "MM2 Hub" pOpen.TextColor3 = Color3.new(1, 1, 1) pOpen.Font = Enum.Font.GothamBold pOpen.TextSize = 12 pOpen.ZIndex = 6

local dragging, dragStart, startPos
dragZone.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragging, dragStart, startPos = true, i.Position, pill.Position end end)
UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then local d = i.Position - dragStart pill.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)

local startCard = Instance.new("Frame", hGui) startCard.AnchorPoint = Vector2.new(0.5, 0.5) startCard.Size = UDim2.new(0, 270, 0, 128) startCard.Position = UDim2.new(0.5, 0, 0.5, 0) startCard.BackgroundColor3 = Color3.fromRGB(13, 12, 16) startCard.ZIndex = 10 Instance.new("UICorner", startCard).CornerRadius = UDim.new(0, 14)
env.AddChromaGlow(startCard, 2)
local stTitle = Instance.new("TextLabel", startCard) stTitle.Size = UDim2.new(1, 0, 0, 24) stTitle.Position = UDim2.new(0, 0, 0, 14) stTitle.BackgroundTransparency = 1 stTitle.Text = "MM2 PRO HUB" stTitle.TextColor3 = Color3.new(1, 1, 1) stTitle.Font = Enum.Font.GothamBlack stTitle.TextSize = 17 stTitle.ZIndex = 11
local stSub = Instance.new("TextLabel", startCard) stSub.Size = UDim2.new(1, 0, 0, 18) stSub.Position = UDim2.new(0, 0, 0, 40) stSub.BackgroundTransparency = 1 stSub.Text = "Скрипт загружен" stSub.TextColor3 = Color3.fromRGB(180, 180, 195) stSub.Font = Enum.Font.Gotham stSub.TextSize = 11 stSub.ZIndex = 11
local startBtn = Instance.new("TextButton", startCard) startBtn.Size = UDim2.new(0, 185, 0, 34) startBtn.Position = UDim2.new(0.5, -92, 1, -46) startBtn.BackgroundColor3 = Color3.fromRGB(235, 35, 75) startBtn.Text = "START  ➔" startBtn.TextColor3 = Color3.new(1, 1, 1) startBtn.Font = Enum.Font.GothamBlack startBtn.TextSize = 13 startBtn.ZIndex = 11 Instance.new("UICorner", startBtn).CornerRadius = UDim.new(1, 0)
table.insert(chromaBg, startBtn)
]=] -- ЧАСТЬ 14/16

local env = getgenv and getgenv() or _G
env.P4 = [=[
local win = Instance.new("Frame", hGui) win.AnchorPoint = Vector2.new(0.5, 0.5) win.Size = UDim2.new(0, 470, 0, 295) win.Position = UDim2.new(0.5, 0, 0.5, 0) win.BackgroundColor3 = Color3.fromRGB(10, 9, 13) win.Visible = false win.Active = true win.Draggable = true win.ClipsDescendants = true win.ZIndex = 3 Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)
env.AddChromaGlow(win, 2.2)
local bgPic = Instance.new("ImageLabel", win) bgPic.Size = UDim2.new(1, 0, 1, 0) bgPic.BackgroundTransparency = 1 bgPic.ScaleType = Enum.ScaleType.Crop bgPic.ImageTransparency = 0.16 bgPic.ZIndex = 3 Instance.new("UICorner", bgPic).CornerRadius = UDim.new(0, 12)

local function setHubOpen(state)
	win.Visible = state pill.Visible = not state
	if state then dim.Visible = true TS:Create(dim, TweenInfo.new(0.22), {BackgroundTransparency = 0.15}):Play()
	else TS:Create(dim, TweenInfo.new(0.18), {BackgroundTransparency = 1}):Play() task.delay(0.18, function() if not win.Visible then dim.Visible = false end end) end
end
startBtn.MouseButton1Click:Connect(function() startCard:Destroy() setHubOpen(true) end)
pOpen.MouseButton1Click:Connect(function() setHubOpen(true) end)

local side = Instance.new("Frame", win) side.Size = UDim2.new(0, 132, 1, 0) side.BackgroundColor3 = Color3.fromRGB(8, 8, 11) side.BackgroundTransparency = 0.34 side.BorderSizePixel = 0 side.ZIndex = 4
local logo = Instance.new("TextLabel", side) logo.Size = UDim2.new(1, -16, 0, 22) logo.Position = UDim2.new(0, 12, 0, 12) logo.BackgroundTransparency = 1 logo.Text = "MM2 Hub" logo.TextColor3 = Color3.new(1, 1, 1) logo.Font = Enum.Font.GothamBlack logo.TextSize = 15 logo.TextXAlignment = Enum.TextXAlignment.Left logo.ZIndex = 5
local sBox = Instance.new("TextBox", side) sBox.Size = UDim2.new(1, -16, 0, 26) sBox.Position = UDim2.new(0, 8, 0, 42) sBox.BackgroundColor3 = Color3.fromRGB(14, 13, 18) sBox.BackgroundTransparency = 0.25 sBox.PlaceholderText = "Search..." sBox.Text = "" sBox.TextColor3 = Color3.new(1, 1, 1) sBox.Font = Enum.Font.Gotham sBox.TextSize = 11 sBox.ZIndex = 5 Instance.new("UICorner", sBox).CornerRadius = UDim.new(0, 8)
local top = Instance.new("Frame", win) top.Size = UDim2.new(1, -132, 0, 34) top.Position = UDim2.new(0, 132, 0, 0) top.BackgroundTransparency = 1 top.ZIndex = 5
local xBtn = Instance.new("TextButton", top) xBtn.Size = UDim2.new(0, 26, 0, 26) xBtn.Position = UDim2.new(1, -32, 0, 5) xBtn.BackgroundColor3 = Color3.fromRGB(16, 15, 20) xBtn.BackgroundTransparency = 0.25 xBtn.Text = "X" xBtn.TextColor3 = Color3.new(1, 1, 1) xBtn.Font = Enum.Font.GothamBold xBtn.TextSize = 13 xBtn.ZIndex = 6 Instance.new("UICorner", xBtn).CornerRadius = UDim.new(1, 0)
xBtn.MouseButton1Click:Connect(function() setHubOpen(false) end)

local body = Instance.new("Frame", win) body.Size = UDim2.new(1, -144, 1, -40) body.Position = UDim2.new(0, 138, 0, 36) body.BackgroundTransparency = 1 body.ZIndex = 4
local pMain = Instance.new("ScrollingFrame", body) pMain.Size = UDim2.new(1, 0, 1, 0) pMain.BackgroundTransparency = 1 pMain.ScrollBarThickness = 2 pMain.ZIndex = 5 Instance.new("UIListLayout", pMain).Padding = UDim.new(0, 6)
local pCol = Instance.new("ScrollingFrame", body) pCol.Size = UDim2.new(1, 0, 1, 0) pCol.BackgroundTransparency = 1 pCol.ScrollBarThickness = 2 pCol.CanvasSize = UDim2.new(0, 0, 0, 440) pCol.Visible = false pCol.ZIndex = 5

local function makeTab(y, txt, target)
	local b = Instance.new("TextButton", side) b.Size = UDim2.new(1, -16, 0, 28) b.Position = UDim2.new(0, 8, 0, y) b.BackgroundColor3 = Color3.fromRGB(14, 13, 18) b.BackgroundTransparency = 0.25 b.Text = "  " .. txt b.TextColor3 = Color3.new(1, 1, 1) b.Font = Enum.Font.GothamBold b.TextSize = 12 b.TextXAlignment = Enum.TextXAlignment.Left b.ZIndex = 5 Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
	b.MouseButton1Click:Connect(function() pMain.Visible, pCol.Visible = false, false target.Visible = true end)
end
makeTab(78, "Functions", pMain) makeTab(112, "Visuals", pCol)
]=] -- ЧАСТЬ 15/16

local env = getgenv and getgenv() or _G
env.P5 = [=[
local rows = {}
local function addToggle(txt, state, cb)
	local r = Instance.new("Frame", pMain) r.Size = UDim2.new(1, -6, 0, 36) r.BackgroundColor3 = Color3.fromRGB(12, 11, 16) r.BackgroundTransparency = 0.28 r.ZIndex = 5 Instance.new("UICorner", r).CornerRadius = UDim.new(0, 9)
	local l = Instance.new("TextLabel", r) l.Size = UDim2.new(1, -55, 1, 0) l.Position = UDim2.new(0, 12, 0, 0) l.BackgroundTransparency = 1 l.Text = txt l.TextColor3 = Color3.new(1, 1, 1) l.Font = Enum.Font.GothamBold l.TextSize = 12 l.TextXAlignment = Enum.TextXAlignment.Left l.ZIndex = 6
	local sw = Instance.new("TextButton", r) sw.Size = UDim2.new(0, 38, 0, 20) sw.Position = UDim2.new(1, -46, 0.5, -10) sw.BackgroundColor3 = state and (env.CurGlow or Color3.fromRGB(235, 35, 75)) or Color3.fromRGB(38, 35, 44) sw.Text = "" sw.ZIndex = 6 Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
	local d = Instance.new("Frame", sw) d.Size = UDim2.new(0, 16, 0, 16) d.Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8) d.BackgroundColor3 = Color3.new(1, 1, 1) d.ZIndex = 7 Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
	table.insert(activeSw, {sw, function() return state end})
	sw.MouseButton1Click:Connect(function()
		state = not state
		TS:Create(d, TweenInfo.new(0.18, Enum.EasingStyle.Back), {Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)}):Play()
		if not state then TS:Create(sw, TweenInfo.new(0.18), {BackgroundColor3 = Color3.fromRGB(38, 35, 44)}):Play() end
		cb(state) env.SaveCfg()
	end)
	rows[txt:lower()] = r
end
addToggle("Автозапуск", env.AutoRun, function(s) env.AutoRun = s if s then env.ArmAuto() end end)
addToggle("Показывать спрос и редкость", env.ShowStats, function(s) env.ShowStats = s end)
sBox:GetPropertyChangedSignal("Text"):Connect(function() local q = sBox.Text:lower() for k, r in pairs(rows) do r.Visible = (q == "" or k:find(q, 1, true) ~= nil) end end)

local openPickBtn = Instance.new("TextButton", pCol) openPickBtn.Size = UDim2.new(1, -6, 0, 44) openPickBtn.Position = UDim2.new(0, 0, 0, 2) openPickBtn.ZIndex = 5 openPickBtn.BackgroundColor3 = Color3.fromRGB(12, 11, 16) openPickBtn.BackgroundTransparency = 0.25 openPickBtn.AutoButtonColor = false openPickBtn.Text = "" Instance.new("UICorner", openPickBtn).CornerRadius = UDim.new(0, 10)
env.AddChromaGlow(openPickBtn, 1.5, true)
local previewDot = Instance.new("Frame", openPickBtn) previewDot.Size = UDim2.new(0, 18, 0, 18) previewDot.Position = UDim2.new(0, 12, 0.5, -9) previewDot.ZIndex = 6 previewDot.BackgroundColor3 = env.ValColor Instance.new("UICorner", previewDot).CornerRadius = UDim.new(0, 5)
local opLbl = Instance.new("TextLabel", openPickBtn) opLbl.Size = UDim2.new(1, -48, 1, 0) opLbl.Position = UDim2.new(0, 38, 0, 0) opLbl.BackgroundTransparency = 1 opLbl.ZIndex = 6 opLbl.Text = "Цвет и шрифт валют" opLbl.TextColor3 = Color3.new(1, 1, 1) opLbl.Font = Enum.Font.GothamBold opLbl.TextSize = 13 opLbl.TextXAlignment = Enum.TextXAlignment.Left

local bgDropBtn = Instance.new("TextButton", pCol) bgDropBtn.Size = UDim2.new(1, -6, 0, 44) bgDropBtn.Position = UDim2.new(0, 0, 0, 54) bgDropBtn.ZIndex = 5 bgDropBtn.BackgroundColor3 = Color3.fromRGB(12, 11, 16) bgDropBtn.BackgroundTransparency = 0.25 bgDropBtn.AutoButtonColor = false bgDropBtn.Text = "" Instance.new("UICorner", bgDropBtn).CornerRadius = UDim.new(0, 10)
env.AddChromaGlow(bgDropBtn, 1.5, true)
local bgLbl = Instance.new("TextLabel", bgDropBtn) bgLbl.Size = UDim2.new(1, -40, 1, 0) bgLbl.Position = UDim2.new(0, 14, 0, 0) bgLbl.BackgroundTransparency = 1 bgLbl.ZIndex = 6 bgLbl.Text = "Фон панели" bgLbl.TextColor3 = Color3.new(1, 1, 1) bgLbl.Font = Enum.Font.GothamBold bgLbl.TextSize = 13 bgLbl.TextXAlignment = Enum.TextXAlignment.Left
local bgArrow = Instance.new("TextLabel", bgDropBtn) bgArrow.Size = UDim2.new(0, 26, 1, 0) bgArrow.Position = UDim2.new(1, -30, 0, 0) bgArrow.BackgroundTransparency = 1 bgArrow.ZIndex = 6 bgArrow.Text = "▼" bgArrow.TextColor3 = Color3.new(1, 1, 1) bgArrow.Font = Enum.Font.GothamBold bgArrow.TextSize = 12

local bgDrawer = Instance.new("Frame", pCol) bgDrawer.Size = UDim2.new(1, -6, 0, 0) bgDrawer.Position = UDim2.new(0, 0, 0, 104) bgDrawer.BackgroundTransparency = 1 bgDrawer.ClipsDescendants = true bgDrawer.ZIndex = 5
local bgOpen = false
bgDropBtn.MouseButton1Click:Connect(function() bgOpen = not bgOpen bgArrow.Text = bgOpen and "▲" or "▼" TS:Create(bgDrawer, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {Size = UDim2.new(1, -6, 0, bgOpen and 325 or 0)}):Play() end)

local myBgs = {{"134144681926616",Color3.fromRGB(235,35,75)},{"7474147412",Color3.fromRGB(165,45,255)},{"14998575222",Color3.fromRGB(35,135,255)},{"8592618664",Color3.fromRGB(225,45,175)},{"15771263443",Color3.fromRGB(25,215,145)},{"6311243693",Color3.fromRGB(245,185,35)},{"9242918215",Color3.fromRGB(145,45,235)},{"9428510450",Color3.fromRGB(215,40,65)},{"12974490626",Color3.fromRGB(35,175,215)},{"121762653431992",Color3.fromRGB(235,115,35)},{"88760131764203",Color3.fromRGB(175,55,235)},{"7427648722",Color3.fromRGB(215,35,55)}}
local cStrokes = {}
local function applyBgTheme(idx) local item = myBgs[idx] or myBgs[1] env.BgIdx, env.Accent = idx, item[2] bgPic.Image = "rbxthumb://type=Asset&id=" .. item[1] .. "&w=420&h=420" end
applyBgTheme(env.BgIdx)

for i, item in ipairs(myBgs) do
	local col, row = (i - 1) % 3, math.floor((i - 1) / 3)
	local card = Instance.new("TextButton", bgDrawer) card.Size = UDim2.new(0, 98, 0, 74) card.Position = UDim2.new(0, col * 104, 0, row * 80) card.BackgroundColor3 = Color3.fromRGB(16, 15, 20) card.AutoButtonColor = false card.Text = "" card.ZIndex = 6 Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)
	local im = Instance.new("ImageLabel", card) im.Size = UDim2.new(1, 0, 1, 0) im.BackgroundTransparency = 1 im.Image = "rbxthumb://type=Asset&id=" .. item[1] .. "&w=420&h=420" im.ScaleType = Enum.ScaleType.Crop im.ZIndex = 7 Instance.new("UICorner", im).CornerRadius = UDim.new(0, 9)
	local st = Instance.new("UIStroke", card) st.Color = (i == env.BgIdx) and Color3.new(1, 1, 1) or item[2] st.Thickness = (i == env.BgIdx) and 2.2 or 1.2 st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	table.insert(cStrokes, {st, item[2]})
	card.MouseButton1Click:Connect(function() applyBgTheme(i) env.SaveCfg() for _, s in ipairs(cStrokes) do s[1].Color = s[2] s[1].Thickness = 1.2 end st.Color = Color3.new(1, 1, 1) st.Thickness = 2.2 end)
end
]=] -- ЧАСТЬ 16/16

local env = getgenv and getgenv() or _G
env.P6 = [=[
openPickBtn.MouseButton1Click:Connect(function()
	if CG:FindFirstChild("ColorPickerUI") then CG.ColorPickerUI:Destroy() return end
	local sg = Instance.new("ScreenGui", CG) sg.Name = "ColorPickerUI" sg.ResetOnSpawn = false sg.IgnoreGuiInset = true sg.DisplayOrder = 99999
	local box = Instance.new("Frame", sg) box.AnchorPoint = Vector2.new(0.5, 0.5) box.Size = UDim2.new(0, 355, 0, 260) box.Position = UDim2.new(0.5, 0, 0.5, 0) box.BackgroundColor3 = Color3.fromRGB(13, 12, 16) box.Active = true box.Draggable = true Instance.new("UICorner", box).CornerRadius = UDim.new(0, 12)
	env.AddChromaGlow(box, 1.8)
	local fBtn = Instance.new("TextButton", box) fBtn.Size = UDim2.new(0, 235, 0, 28) fBtn.Position = UDim2.new(0, 10, 0, 8) fBtn.BackgroundColor3 = Color3.fromRGB(20, 18, 24) fBtn.AutoButtonColor = false fBtn.Text = "1,450  (Сменить шрифт)" fBtn.TextColor3 = Color3.new(1, 1, 1) fBtn.Font = env.ValFont fBtn.TextSize = 14 Instance.new("UICorner", fBtn).CornerRadius = UDim.new(0, 8)
	local closeP = Instance.new("TextButton", box) closeP.Size = UDim2.new(0, 28, 0, 28) closeP.Position = UDim2.new(1, -38, 0, 8) closeP.BackgroundColor3 = Color3.fromRGB(235, 35, 75) closeP.Text = "X" closeP.TextColor3 = Color3.new(1, 1, 1) closeP.Font = Enum.Font.GothamBlack closeP.TextSize = 14 Instance.new("UICorner", closeP).CornerRadius = UDim.new(1, 0)
	table.insert(chromaBg, closeP)
	closeP.MouseButton1Click:Connect(function() sg:Destroy() end)
	local pal = {{Color3.fromRGB(255,210,50),false},{Color3.new(1,1,1),false},{Color3.fromRGB(18,20,26),false},{Color3.fromRGB(240,55,65),false},{Color3.fromRGB(170,75,255),false},{Color3.fromRGB(55,160,255),false},{Color3.fromRGB(55,235,115),false},{Color3.fromRGB(255,95,185),false},{Color3.fromRGB(45,240,235),false},{Color3.fromRGB(255,140,35),false},{Color3.fromRGB(175,255,50),false},{Color3.new(1,1,1),true}}
	local nums, lbls, strokes, rbLbl = {"1,450","6,350","17,250","3,450","800","28,500","4,300","900","32,500","2,600"}, {}, {}, nil
	fBtn.MouseButton1Click:Connect(function() env.FontIdx = (env.FontIdx % #env.Fonts) + 1 env.ValFont = env.Fonts[env.FontIdx] fBtn.Font = env.ValFont for _, v in ipairs(lbls) do v.Font = env.ValFont end env.SaveCfg() end)
	for i, info in ipairs(pal) do
		local c = Instance.new("TextButton", box) c.Size = UDim2.new(0, 80, 0, 66) c.Position = UDim2.new(0, 10 + ((i-1)%4)*85, 0, 44 + math.floor((i-1)/4)*70) c.BackgroundColor3 = Color3.fromRGB(18, 17, 23) c.AutoButtonColor = false c.Text = "" Instance.new("UICorner", c).CornerRadius = UDim.new(0, 8)
		local isCur = (info[2] and env.IsRainbow) or (not info[2] and not env.IsRainbow and info[1] == env.ValColor)
		local st = Instance.new("UIStroke", c) st.Color = isCur and Color3.new(1, 1, 1) or Color3.fromRGB(60, 30, 40) st.Thickness = isCur and 2.2 or 1.2 st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		table.insert(strokes, st)
		local v = Instance.new("TextLabel", c) v.Size = UDim2.new(1, -8, 0, 24) v.Position = UDim2.new(0, 6, 0, 4) v.BackgroundTransparency = 1 v.Font = env.ValFont v.TextSize = 17 v.TextXAlignment = Enum.TextXAlignment.Left v.TextColor3 = info[1] v.Text = nums[math.random(1, #nums)]
		local vSt = Instance.new("UIStroke", v) vSt.Color = (i == 3) and Color3.new(1,1,1) or Color3.new(0,0,0) vSt.Thickness = 2
		table.insert(lbls, v) if info[2] then rbLbl = v end
		c.MouseButton1Click:Connect(function() env.ValColor, env.IsRainbow, env.ValFont = info[1], info[2], env.Fonts[env.FontIdx] previewDot.BackgroundColor3 = info[1] v.Text = nums[math.random(1, #nums)] env.SaveCfg() for _, s in ipairs(strokes) do s.Color = Color3.fromRGB(60, 30, 40) s.Thickness = 1.2 end st.Color = Color3.new(1, 1, 1) st.Thickness = 2.2 end)
	end
	RS.RenderStepped:Connect(function() if not sg.Parent then return end if rbLbl then rbLbl.TextColor3 = Color3.fromHSV((tick() * 0.35) % 1, 0.85, 1) end if env.IsRainbow then previewDot.BackgroundColor3 = Color3.fromHSV((tick() * 0.35) % 1, 0.85, 1) end end)
end)

game:GetService("Players").LocalPlayer.OnTeleport:Connect(function() env.ArmAuto() end)
]=]

local full = env.P0 .. env.P1 .. env.P2 .. env.P3 .. env.P4 .. env.P5 .. env.P6
env.FullPayload = 'local env = getgenv and getgenv() or _G\nenv.FullPayload = [==[' .. full .. ']==]\nloadstring(env.FullPayload)()'
loadstring(env.FullPayload)()
env.ArmAuto()
