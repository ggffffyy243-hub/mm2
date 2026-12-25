local TS = game:GetService("TweenService")
local LP = game:GetService("Players").LocalPlayer
local PG = LP:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui")
gui.Name = "TradeWinSplash"
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
if not pcall(function() gui.Parent = game:GetService("CoreGui") end) then
	gui.Parent = PG
end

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
w2.TextColor3 = Color3.fromRGB(165, 55, 55) local sel = nil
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
end

local cTab = makeCard("Tablet", -228, Color3.fromRGB(35, 185, 95), Color3.fromRGB(12, 85, 45), Color3.fromRGB(120, 255, 165), "WIDE SCREEN")
local cPhn = makeCard("Phone", 13, Color3.fromRGB(35, 145, 235), Color3.fromRGB(12, 65, 125), Color3.fromRGB(120, 210, 255), "COMPACT UI") local iTab = Instance.new("Frame", cTab)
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
Instance.new("UICorner", pNotch).CornerRadius = UDim.new(1, 0) TS:Create(iTab, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Position = UDim2.new(0.5, 0, 0.45, 0)}):Play()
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
end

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
cSt.LineJoinMode = Enum.LineJoinMode.Miter local title = Instance.new("TextLabel", bg)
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
Instance.new("UICorner", cam).CornerRadius = UDim.new(1, 0) local scr = Instance.new("Frame", tab)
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
dt.TextColor3 = Color3.new(1, 1, 1)

local trail = true
task.spawn(function()
	while trail do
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

TS:Create(tab, TweenInfo.new(1.4, Enum.EasingStyle.Sine), {Position = UDim2.new(0.5, 160, 0.5, 0), Rotation = 360}):Play()
task.wait(1.4)
TS:Create(tab, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {Position = UDim2.new(0.5, 250, 0.5, -80), Rotation = 460}):Play()
task.wait(0.6)
trail = false
TS:Create(title, TweenInfo.new(0.4), {TextTransparency = 1}):Play()
TS:Create(st1, TweenInfo.new(0.4), {Transparency = 1}):Play()
TS:Create(tab, TweenInfo.new(1.1, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(1, 0, 1, 0), Rotation = 720}):Play()
task.wait(1.1)
TS:Create(mm2, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 3, true), {Size = UDim2.new(0.92, 0, 0.64, 0), Position = UDim2.new(0.04, 0, 0.13, 0)}):Play()
task.wait(2.0)
for _, v in ipairs(gui:GetDescendants()) do
	if v:IsA("Frame") then TS:Create(v, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
	elseif v:IsA("TextLabel") then TS:Create(v, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
	elseif v:IsA("UIStroke") then TS:Create(v, TweenInfo.new(0.5), {Transparency = 1}):Play() end
end
task.wait(0.55)
gui:Destroy() local R, I, S = "RECEDING", "RISING", "STABLE"
_G.V = {
	["Nik's Scythe"] = {"Priceless", 10, 10, S}, ["Gingerscope"] = {16500, 5, 4, R},
	["Traveler's Axe"] = {6700, 5, 5, R}, ["Traveler's Gun"] = {4300, 5, 5, R},
	["Evergun"] = {3400, 5, 4, S}, ["Evergreen"] = {2800, 5, 4, S},
	["Constellation"] = {2500, 5, 4, S}, ["Celestial"] = {1925, 5, 4, S},
	["Turkey"] = {1950, 5, 4, S}, ["Alienbeam"] = {1875, 5, 4, S},
	["Raygun"] = {1850, 5, 3, S}, ["Vampire's Gun"] = {1625, 5, 4, S},
	["Darkshot"] = {1450, 5, 4, S}, ["Darksword"] = {1425, 5, 4, S},
	["Vampire's Axe"] = {1200, 5, 4, S}, ["Blossom"] = {1160, 5, 4, S},
	["Sakura"] = {1150, 5, 4, S}, ["Snowcannon"] = {900, 5, 3, S},
	["Bauble"] = {875, 5, 4, S}, ["Sunrise"] = {800, 5, 4, S},
	["Sunset"] = {650, 5, 3, S}, ["Emberbow"] = {525, 5, 3, R},
	["Emberscythe"] = {525, 5, 3, R}, ["Soul"] = {480, 5, 3, S},
	["Spirit"] = {470, 5, 3, S}, ["Rainbow Gun"] = {405, 4, 3, S},
	["Flora"] = {400, 4, 3, S}, ["Rainbow"] = {400, 4, 3, S},
	["Xenoknife"] = {400, 4, 3, S}, ["Xenoshot"] = {400, 4, 3, S},
	["Bloom"] = {395, 4, 3, S}, ["Heartwand"] = {340, 4, 3, S},
	["Heart Wand"] = {340, 4, 3, S}, ["Harvester"] = {340, 3, 2, S},
	["Blizzard"] = {250, 3, 3, S}, ["Snowstorm"] = {250, 3, 3, S},
	["Icepiercer"] = {250, 3, 2, S}, ["Flowerwood Gun"] = {240, 3, 3, S},
	["Flowerwood"] = {235, 3, 3, S}, ["Ocean"] = {235, 3, 3, S},
	["Waves"] = {230, 3, 3, S}, ["Corrupt"] = {230, 3, 4, S},
	["Snow Dagger"] = {200, 3, 3, S}, ["Treat"] = {200, 3, 3, S},
	["Sweet"] = {195, 3, 3, S}, ["Bat"] = {165, 3, 2, S},
	["Borealis"] = {130, 2, 3, S}, ["Candy"] = {130, 2, 2, S},
	["Embercycle"] = {125, 2, 3, R}, ["Australis"] = {125, 2, 3, S},
	["Icecream"] = {125, 2, 3, S}, ["Watergun"] = {125, 2, 3, S},
	["Immortal"] = {120, 2, 3, R}, ["Mortal"] = {120, 2, 3, R},
	["Pearlshine"] = {80, 1, 3, S}, ["Pearl"] = {75, 1, 3, S},
	["Beachy"] = {65, 1, 2, S}, ["Heartblade"] = {65, 1, 2, S},
	["Ornament"] = {65, 1, 2, S}, ["Sands"] = {65, 1, 2, S},
	["Icebreaker"] = {65, 1, 2, S}
} local T = {
	["Batwing"] = {40, 1, 2, S}, ["Red Luger"] = {35, 1, 2, S}, ["Elderwood Scythe"] = {35, 1, 2, S},
	["Swirly Axe"] = {35, 1, 2, S}, ["Darkbringer"] = {32, 1, 2, S}, ["Elderwood Revolver"] = {32, 1, 2, S},
	["Iceblaster"] = {32, 1, 2, S}, ["Lightbringer"] = {32, 1, 2, S}, ["Phantom"] = {32, 1, 2, S},
	["Spectre"] = {32, 1, 2, S}, ["Candleflame"] = {30, 1, 2, S}, ["Elderwood Blade"] = {30, 1, 2, S},
	["Makeshift"] = {30, 1, 2, S}, ["Sugar"] = {30, 1, 2, S}, ["Hallowscythe"] = {30, 1, 2, S},
	["Green Luger"] = {23, 1, 2, S}, ["Amerilaser"] = {22, 1, 2, S}, ["Laser"] = {22, 1, 2, S},
	["Hallowgun"] = {20, 1, 2, S}, ["Luger"] = {20, 1, 2, S}, ["Nightblade"] = {20, 1, 2, S},
	["Shark"] = {20, 1, 2, S}, ["Icebeam"] = {18, 1, 2, S}, ["Plasmabeam"] = {18, 1, 2, S},
	["Swirly Gun"] = {18, 1, 2, S}, ["BattleAxe II"] = {17, 1, 2, S}, ["Blaster"] = {17, 1, 2, S},
	["Ginger Luger"] = {17, 1, 2, S}, ["Pixel"] = {17, 1, 2, S}, ["Logchopper"] = {17, 1, 2, S},
	["Gemstone"] = {15, 1, 2, S}, ["Iceflake"] = {15, 1, 2, S}, ["Old Glory"] = {15, 1, 2, S},
	["Plasmablade"] = {15, 1, 2, S}, ["Slasher"] = {15, 1, 2, S}, ["Vampire's Edge"] = {15, 1, 2, S},
	["Deathshard"] = {13, 1, 2, S}, ["Eternalcane"] = {13, 1, 2, S}, ["Gingerblade"] = {13, 1, 2, S},
	["Jinglegun"] = {13, 1, 2, S}, ["Lugercane"] = {13, 1, 2, S}, ["Minty"] = {13, 1, 2, S},
	["Nebula"] = {13, 1, 2, S}, ["Virtual"] = {13, 1, 2, S}, ["Icewing"] = {13, 1, 2, S},
	["BattleAxe"] = {12, 1, 2, S}, ["Cookiecane"] = {12, 1, 2, S}, ["Gingermint"] = {12, 1, 2, S},
	["Swirly Blade"] = {12, 1, 2, S}, ["Chill"] = {10, 1, 2, S}, ["Clockwork"] = {10, 1, 2, S},
	["Fang"] = {10, 1, 2, S}, ["Frostsaber"] = {10, 1, 2, S}, ["Heat"] = {10, 1, 2, S},
	["Spider"] = {10, 1, 2, S}, ["Tides"] = {10, 1, 2, S}, ["Bioblade"] = {8, 1, 2, S},
	["Eternal III"] = {8, 1, 2, S}, ["Eternal IV"] = {8, 1, 2, S}, ["Hallow's Blade"] = {8, 1, 2, S},
	["Hallow's Edge"] = {8, 1, 2, S}, ["Saw"] = {8, 1, 2, S}, ["Blood"] = {8, 1, 2, S},
	["Ghost"] = {8, 1, 2, S}, ["America"] = {7, 1, 2, S}, ["Boneblade"] = {7, 1, 2, S},
	["Eternal"] = {7, 1, 2, S}, ["Eternal II"] = {7, 1, 2, S}, ["Frostbite"] = {7, 1, 2, S},
	["Ghostblade"] = {7, 1, 2, S}, ["Ice Dragon"] = {7, 1, 2, S}, ["Ice Shard"] = {7, 1, 2, S},
	["Prismatic"] = {7, 1, 2, S}, ["Pumpking"] = {7, 1, 2, S}, ["Handsaw"] = {7, 1, 2, S},
	["Xmas"] = {7, 1, 2, S}, ["Prince"] = {6, 1, 2, S}, ["Shadow"] = {6, 1, 2, S},
	["Eggblade"] = {5, 1, 2, S}, ["Flames"] = {5, 1, 2, S}, ["Snowflake"] = {5, 1, 2, S},
	["Winter's Edge"] = {5, 1, 2, S}, ["Phaser"] = {5, 1, 2, S}, ["Peppermint"] = {4, 1, 2, S},
	["Cowboy"] = {4, 1, 2, S}, ["Golden"] = {4, 1, 2, S}, ["Cookieblade"] = {3, 1, 2, S},
	["Blue Seer"] = {3, 1, 1, S}, ["Purple Seer"] = {3, 1, 1, S}, ["Red Seer"] = {3, 1, 1, S},
	["Seer"] = {3, 1, 1, S}, ["Splitter"] = {3, 1, 2, S}, ["Orange Seer"] = {2, 1, 1, S},
	["Yellow Seer"] = {2, 1, 1, S}
}
for k, v in pairs(T) do _G.V[k] = v end local C = {
	["Chroma Traveler's Gun"] = {135000, 5, 9, R}, ["Chroma Evergun"] = {52000, 5, 8, R},
	["Chroma Evergreen"] = {43000, 5, 8, I}, ["Chroma Bauble"] = {30000, 5, 7, R},
	["Chroma Constellation"] = {27500, 5, 7, R}, ["Chroma Vampire's Gun"] = {24000, 5, 7, I},
	["Chroma Alienbeam"] = {19500, 5, 6, I}, ["Chroma Raygun"] = {12500, 5, 6, R},
	["Chroma Sunrise"] = {8600, 5, 6, I}, ["Chroma Snowcannon"] = {7750, 5, 6, R},
	["Chroma Emberscythe"] = {6250, 5, 5, R}, ["Chroma Sunset"] = {5750, 5, 5, I},
	["Chroma Blizzard"] = {5500, 5, 5, I}, ["Chroma Emberbow"] = {4750, 5, 5, R},
	["Chroma Snowstorm"] = {4250, 5, 5, I}, ["Chroma Heartwand"] = {3500, 5, 5, R},
	["Chroma Heart Wand"] = {3500, 5, 5, R}, ["Chroma Snow Dagger"] = {2350, 4, 4, R},
	["Chroma Watergun"] = {2300, 4, 4, R}, ["Chroma Ornament"] = {1875, 4, 4, I},
	["Chroma Dye"] = {1775, 4, 4, R}, ["Chroma Sweet"] = {1725, 4, 4, R},
	["Chroma Embercycle"] = {1450, 4, 4, R}, ["Chroma Icecream"] = {1400, 4, 4, R},
	["Chroma Immortal"] = {1175, 4, 4, I}, ["Chroma Mortal"] = {1150, 4, 4, I},
	["Chroma Sands"] = {850, 4, 4, R}, ["Chroma Beachy"] = {800, 4, 4, R},
	["Chroma Darkbringer"] = {65, 1, 2, R}, ["Chroma Lightbringer"] = {60, 1, 2, R},
	["Chroma Luger"] = {50, 1, 2, R}, ["Chroma Candleflame"] = {40, 1, 2, R},
	["Chroma Laser"] = {40, 1, 2, R}, ["Chroma Elderwood Blade"] = {37, 1, 2, R},
	["Chroma Swirly Gun"] = {35, 1, 2, R}, ["Chroma Deathshard"] = {33, 1, 2, R},
	["Chroma Cookiecane"] = {32, 1, 2, R}, ["Chroma Fang"] = {32, 1, 2, R},
	["Chroma Gemstone"] = {32, 1, 2, R}, ["Chroma Shark"] = {32, 1, 2, R},
	["Chroma Slasher"] = {30, 1, 2, R}, ["Chroma Heat"] = {28, 1, 2, R},
	["Chroma Seer"] = {27, 1, 2, R}, ["Chroma Tides"] = {27, 1, 2, R},
	["Chroma Gingerblade"] = {25, 1, 2, R}, ["Chroma Saw"] = {23, 1, 2, R},
	["Chroma Boneblade"] = {22, 1, 2, R}
}
for k, v in pairs(C) do _G.V[k] = v end

local RU = {
	["Проникатель льда"] = "Icepiercer", ["Жнец"] = "Harvester", ["Сахар"] = "Sugar",
	["Конфета"] = "Candy", ["Конфеты"] = "Candy", ["Летучее крыло"] = "Batwing",
	["Летучий крыло"] = "Batwing", ["Летучии крыло"] = "Batwing", ["Ледяное крыло"] = "Icewing",
	["Ледяные крылья"] = "Icewing", ["Ледоруб"] = "Icebreaker", ["Ледокол"] = "Icebreaker",
	["Сердцеед"] = "Heartblade", ["Тёмный вестник"] = "Darkbringer", ["Тёмный Приносящий"] = "Darkbringer",
	["Светлый вестник"] = "Lightbringer", ["Светлый Приносящий"] = "Lightbringer", ["Люгер"] = "Luger",
	["Красный люгер"] = "Red Luger", ["Зелёный люгер"] = "Green Luger", ["Коса старейшины"] = "Elderwood Scythe",
	["Коса из Старого Дерева"] = "Elderwood Scythe", ["Револьвер старейшины"] = "Elderwood Revolver",
	["Клинок старейшины"] = "Elderwood Blade", ["Лазер"] = "Laser", ["Акула"] = "Shark",
	["Ночной клинок"] = "Nightblade", ["Пламя"] = "Flames", ["Тепло"] = "Heat", ["Прилив"] = "Tides",
	["Клык"] = "Fang", ["Пила"] = "Saw", ["Призрак"] = "Ghost", ["Кровь"] = "Blood",
	["Коса Ника"] = "Nik's Scythe", ["Искажённый"] = "Corrupt", ["Коррумпированный"] = "Corrupt",
	["Песок"] = "Sands", ["Затененный"] = "Shadow", ["Затенённый"] = "Shadow", ["Смертный"] = "Mortal"
} _G.RunId = (_G.RunId or 0) + 1
local myRun = _G.RunId
local G = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

for _, v in ipairs(G:GetDescendants()) do
	if v.Name == "ValTag" or v.Name == "TrTag" or v.Name == "ValStroke" or v.Name == "SRBox" then v:Destroy() end
end
if G:FindFirstChild("MM2ValUI") then G.MM2ValUI:Destroy() end

local ui = Instance.new("ScreenGui", G)
ui.Name = "MM2ValUI"
ui.IgnoreGuiInset = true
ui.ResetOnSpawn = false
ui.DisplayOrder = 999

local ck = Instance.new("TextLabel", ui)
ck.Size = UDim2.new(0, 44, 0, 44)
ck.Position = UDim2.new(0, 14, 0, 55)
ck.BackgroundColor3 = Color3.fromRGB(25, 115, 245)
ck.Text = "✓"
ck.Font = Enum.Font.FredokaOne
ck.TextSize = 30
ck.TextColor3 = Color3.new(1, 1, 1)
ck.Active = true
ck.Draggable = true
Instance.new("UICorner", ck).CornerRadius = UDim.new(0, 8)
local cks = Instance.new("UIStroke", ck)
cks.Color = Color3.fromRGB(10, 45, 110)
cks.Thickness = 2

local bar = Instance.new("Frame", ui)
bar.Size = isTab and UDim2.new(0, 420, 0, 78) or UDim2.new(0, 330, 0, 66)
bar.Position = isTab and UDim2.new(0.5, -210, 0, 12) or UDim2.new(0.5, -165, 0, 8)
bar.BackgroundColor3 = Color3.new(1, 1, 1)
bar.BackgroundTransparency = 0.05
bar.Visible = false
bar.Active = true
bar.Draggable = true
Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 14)
local bGr = Instance.new("UIGradient", bar)
bGr.Rotation = 90
local bs = Instance.new("UIStroke", bar)
bs.Thickness = 2.5

local function mkBox(x, w, c1, c2)
	local f = Instance.new("Frame", bar)
	f.Size = UDim2.new(w, -8, 0.45, 0)
	f.Position = UDim2.new(x, 4, 0.48, 0)
	f.BackgroundColor3 = Color3.fromRGB(35, 38, 48)
	f.BackgroundTransparency = 0.15
	Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
	local l = Instance.new("TextLabel", f)
	l.Size = UDim2.new(1, -6, 1, -2)
	l.Position = UDim2.new(0, 3, 0, 1)
	l.BackgroundTransparency = 1
	l.Font = Enum.Font.FredokaOne
	l.TextScaled = true
	l.Text = "0"
	l.TextColor3 = Color3.new(1, 1, 1)
	local s = Instance.new("UIStroke", l)
	s.Color = Color3.fromRGB(15, 15, 25)
	s.Thickness = 1.6
	if c1 then
		local g = Instance.new("UIGradient", l)
		g.Rotation = 90
		g.Color = ColorSequence.new(c1, c2 or c1)
	end
	return l
end

local stL = Instance.new("TextLabel", bar)
stL.Size = UDim2.new(1, -16, 0.38, 0)
stL.Position = UDim2.new(0, 8, 0.05, 0)
stL.BackgroundTransparency = 1
stL.Font = Enum.Font.FredokaOne
stL.TextScaled = true
stL.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UIStroke", stL).Thickness = 1.8

local myL = mkBox(0, 0.34, Color3.fromRGB(130, 255, 170), Color3.fromRGB(40, 210, 95))
local dfL = mkBox(0.34, 0.32)
local thL = mkBox(0.66, 0.34, Color3.fromRGB(255, 150, 180), Color3.fromRGB(235, 65, 105)) if _G.MM2Conns then
	for _, c in ipairs(_G.MM2Conns) do pcall(function() c:Disconnect() end) end
end
_G.MM2Conns = {}
local function addC(s, f) local c = s:Connect(f) table.insert(_G.MM2Conns, c) return c end
local function fmt(n) local s = tostring(n) while true do local k s, k = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2") if k == 0 then break end end return s end
local function vis(o) while o and o ~= G do if o:IsA("GuiObject") and not o.Visible then return false end o = o.Parent end return true end
local function qty(s) for _, c in ipairs(s:GetDescendants()) do if c:IsA("TextLabel") and c.Name ~= "ValTag" and c.Name ~= "TrTag" and c.Visible then local n = c.Text:gsub("%s+", ""):match("^[xX×](%d+)$") if n and tonumber(n) > 1 then return tonumber(n) end end end return 1 end
local BAN = {["Цветок"] = 1, ["Закат"] = 1}
local function badCol(c) local r, g, b = c.R * 255, c.G * 255, c.B * 255 return not (b > 120 and r > 180) and ((math.abs(r - g) < 22 and math.abs(g - b) < 22 and r > 95 and r < 215) or (g > r + 35 and g > b + 20) or (b > r + 35 and g > r + 10) or (r > g + 55 and r > b + 55 and g < 115 and b < 95)) end
local function isLow(o) local t = o.Text:gsub("^%s*(.-)%s*$", "%1") if isTab then return BAN[t] ~= nil end if BAN[t] or badCol(o.TextColor3) then return true end local p = o.Parent return p and p:IsA("GuiObject") and p.BackgroundTransparency < 0.5 and badCol(p.BackgroundColor3) end
local function isChroma(c, l) local g = l:FindFirstChildOfClass("UIGradient") or (l.Parent and l.Parent:FindFirstChildOfClass("UIGradient")) or c:FindFirstChildOfClass("UIGradient") if g and #g.Color.Keypoints >= 3 then return true end for _, x in ipairs(c:GetDescendants()) do if x:IsA("UIGradient") and #x.Color.Keypoints >= 3 then return true end end end

local function mkSR(p, y, lt, v)
	local lb = Instance.new("TextLabel", p)
	lb.Size = isTab and UDim2.new(0.36, 0, 0.46, 0) or UDim2.new(0, 18, 0, 26)
	lb.Position = isTab and UDim2.new(0.04, 0, y, 0) or UDim2.new(1, -49, 0, y + 1)
	lb.BackgroundTransparency = 1 lb.Font = Enum.Font.FredokaOne lb.TextScaled = true lb.Text = lt lb.TextColor3 = Color3.new(1, 1, 1) lb.ZIndex = 25
	Instance.new("UIStroke", lb).Thickness = 1.8
	local f = Instance.new("Frame", p)
	f.Name = lt .. "F"
	f.Size = isTab and UDim2.new(0.54, 0, 0.46, 0) or UDim2.new(0, 28, 0, 28)
	f.Position = isTab and UDim2.new(0.44, 0, y, 0) or UDim2.new(1, -29, 0, y)
	f.BackgroundTransparency = 1 f.ZIndex = 25
	Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
	local st = Instance.new("UIStroke", f) st.Color = Color3.new(1, 1, 1) st.Thickness = 1.8
	local c = Instance.new("TextLabel", f)
	c.Name = "Tx" c.Size = UDim2.new(1, -2, 1, -2) c.Position = UDim2.new(0, 1, 0, 1) c.BackgroundTransparency = 1 c.Font = Enum.Font.FredokaOne c.TextScaled = true c.Text = tostring(v) c.TextColor3 = Color3.new(1, 1, 1) c.ZIndex = 26
	Instance.new("UIStroke", c).Thickness = 2
end

local cards, qBar, trGui = {}, false, nil
local function clrCard(c) cards[c] = nil if c then for _, n in ipairs({"ValTag", "TrTag", "ValStroke", "SRBox"}) do local x = c:FindFirstChild(n) if x then x:Destroy() end end end end

local function updBar()
	if _G.RunId ~= myRun then return end
	local act, myS, thS, myP, thP = false, 0, 0, false, false
	if trGui and trGui.Parent and trGui.Enabled then
		for _, f in ipairs(trGui:GetDescendants()) do if (f.Name == "YourOffer" or f.Name == "TheirOffer") and vis(f) then act = true break end end
	end
	for c, inf in pairs(cards) do
		local o = inf.lbl
		if not c.Parent or not o.Parent or not vis(o) or isLow(o) then clrCard(c)
		elseif inf.offer then
			local v = inf.val
			if type(v) == "number" then if inf.offer == "YourOffer" then myS += v * inf.q else thS += v * inf.q end
			else if inf.offer == "YourOffer" then myP = true else thP = true end end
		end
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
local function reqBar() if not qBar then qBar = true task.defer(function() qBar = false pcall(updBar) end) end end local function getCard(o, g)
	local offer, pr = nil, o.Parent
	if g.Name:find("Trade") then
		while pr and pr ~= g do
			if pr.Name == "YourOffer" or pr.Name == "TheirOffer" then offer = pr.Name break end
			pr = pr.Parent
		end
	end
	local minY = isTab and 85 or 52
	local maxS = isTab and 700 or 450
	local c = o.Parent
	while c and c ~= g do
		if c:IsA("GuiObject") and c.AbsoluteSize.X >= 52 and c.AbsoluteSize.Y >= minY and c.AbsoluteSize.X <= maxS and c.AbsoluteSize.Y <= maxS then
			break
		end
		c = c.Parent
	end
	if offer and c and c.Parent and c.Parent:IsA("GuiObject") and c.Parent.AbsoluteSize.Y > c.AbsoluteSize.Y and c.Parent.AbsoluteSize.Y <= maxS then
		c = c.Parent
	end
	return (c and c ~= g) and c or nil, offer
end

local function chkLbl(o, g)
	if _G.RunId ~= myRun or not o.Parent or o.Name == "ValTag" or o.Name == "TrTag" or o.Name == "Tx" or o.Name == "Ic" then return end
	local c, offer = getCard(o, g)
	if not c then return end
	if o.Text:gsub("%s+", ""):match("^[xX×]%d+$") then if cards[c] then chkLbl(cards[c].lbl, g) end return end
	local t = o.Text:gsub("^%s*(.-)%s*$", "%1")
	local base = RU[t] or t
	if not (_G.V[base] or _G.V["Chroma " .. base]) or not vis(o) or isLow(o) then
		if cards[c] and cards[c].lbl == o then clrCard(c) reqBar() end
		return
	end
	local ch = isChroma(c, o)
	local d = (ch and _G.V["Chroma " .. base]) or _G.V[base]
	if t == "Laser" and not ch and o.TextColor3.R > 0.75 and o.TextColor3.G > 0.65 and o.TextColor3.B < 0.4 then d = {8, 1, 2, S} end
	if not d then return end
	local q, v = qty(c), select(1, unpack(d))
	cards[c] = {lbl = o, offer = offer, val = v, q = q}
	local l = c:FindFirstChild("ValTag") or Instance.new("TextLabel", c)
	l.Name = "ValTag" l.ZIndex = isTab and 20 or 10 l.BackgroundTransparency = 1 l.Font = Enum.Font.FredokaOne l.TextScaled = true l.TextXAlignment = Enum.TextXAlignment.Left
	if isTab then
		l.TextColor3 = Color3.fromRGB(255, 220, 75)
		l.Size = UDim2.new(0.62, 0, 0.16, 0)
		l.Position = UDim2.new(0.05, 0, offer and 0.22 or 0.04, 0)
	else
		l.TextColor3 = Color3.new(1, 1, 1)
		l.Size = UDim2.new(0.7, 0, 0, offer and 22 or 30)
		l.Position = UDim2.new(0, 6, 0, offer and 34 or 4)
	end
	if not l:FindFirstChild("UIStroke") then
		local st = Instance.new("UIStroke", l)
		st.Color = Color3.fromRGB(15, 15, 25)
		st.Thickness = 2.2
	end
	l.Text = type(v) == "number" and fmt(v * q) or tostring(v)
	if offer then
		local sr = c:FindFirstChild("SRBox")
		if not sr then
			sr = Instance.new("Frame", c)
			sr.Name = "SRBox" sr.BackgroundTransparency = 1 sr.ZIndex = isTab and 21 or 11
			mkSR(sr, 0, "S", select(2, unpack(d)) or 1)
			mkSR(sr, isTab and 0.52 or 30, "R", select(3, unpack(d)) or 1)
		end
		if isTab then
			sr.Size = UDim2.new(0.36, 0, 0.34, 0)
			sr.Position = UDim2.new(0.61, 0, 0.22, 0)
		else
			sr.Size = UDim2.new(0, 52, 0, 58)
			sr.Position = UDim2.new(1, -55, 1, -99)
		end
		sr.SF.Tx.Text = tostring(select(2, unpack(d)) or 1)
		sr.RF.Tx.Text = tostring(select(3, unpack(d)) or 1)
		if not isTab then
			local vs = c:FindFirstChild("ValStroke") or Instance.new("Frame", c)
			vs.Name = "ValStroke" vs.Size = UDim2.new(1, 0, 1, -30) vs.Position = UDim2.new(0, 0, 0, 30) vs.BackgroundTransparency = 1 vs.ZIndex = 9
			if not vs:FindFirstChild("UIStroke") then
				local st2 = Instance.new("UIStroke", vs)
				st2.Color = Color3.new(1, 1, 1)
				st2.Thickness = 2
			end
		end
		local tr = c:FindFirstChild("TrTag") or Instance.new("Frame", c)
		if not tr:FindFirstChild("Tx") then
			tr.Name = "TrTag" tr.BackgroundColor3 = Color3.fromRGB(32, 36, 48) tr.BackgroundTransparency = 0.14 tr.ZIndex = isTab and 20 or 10
			Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
			local ts = Instance.new("UIStroke", tr) ts.Color = Color3.fromRGB(220, 225, 245) ts.Thickness = 1.3
			local ic = Instance.new("TextLabel", tr) ic.Name = "Ic" ic.Size = UDim2.new(0, 14, 0, 14) ic.Position = UDim2.new(0, 5, 0.5, -7) ic.BackgroundTransparency = 1 ic.Font = Enum.Font.GothamBlack ic.TextScaled = true ic.TextColor3 = Color3.new(1, 1, 1) ic.ZIndex = isTab and 21 or 11
			Instance.new("UIStroke", ic).Thickness = 1.4
			local tx = Instance.new("TextLabel", tr) tx.Name = "Tx" tx.BackgroundTransparency = 1 tx.Font = Enum.Font.FredokaOne tx.TextScaled = true tx.TextColor3 = Color3.new(1, 1, 1) tx.ZIndex = isTab and 21 or 11
		end
		if isTab then
			tr.Size = UDim2.new(0.9, 0, 0.13, 0)
			tr.Position = UDim2.new(0.05, 0, 0.63, 0)
		else
			tr.Size = UDim2.new(1, -10, 0, 16)
			tr.Position = UDim2.new(0, 5, 1, -38)
		end
		local trend = select(4, unpack(d)) or S
		tr.Tx.Text = trend
		if trend == S then
			tr.Ic.Visible = false tr.Tx.Size = UDim2.new(1, -8, 1, -2) tr.Tx.Position = UDim2.new(0, 4, 0, 1)
		else
			tr.Ic.Visible = true tr.Ic.Text = trend == R and "▼" or "▲" tr.Tx.Size = UDim2.new(1, -22, 1, -2) tr.Tx.Position = UDim2.new(0, 18, 0, 1)
		end
	end
	reqBar()
end

local IGN = {MM2ValUI = 1, TradeWinSplash = 1, Chat = 1, BubbleChat = 1, Freecam = 1, TopBar = 1}
local function reScan(g) if _G.RunId == myRun then for _, d in ipairs(g:GetDescendants()) do if d:IsA("TextLabel") then chkLbl(d, g) end end end end
local function bind(d, g)
	if d:IsA("TextLabel") then
		addC(d:GetPropertyChangedSignal("Text"), function() chkLbl(d, g) end)
		addC(d:GetPropertyChangedSignal("Visible"), function() chkLbl(d, g) reqBar() end)
		chkLbl(d, g)
	elseif d:IsA("GuiObject") then
		addC(d:GetPropertyChangedSignal("Visible"), function() if d.Visible then reScan(g) reqBar() end end)
	elseif d:IsA("UIGradient") then
		task.defer(function() local c = getCard(d, g) if c and cards[c] then chkLbl(cards[c].lbl, g) end end)
	end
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
reqBar()5 and o.TextColor3.G > 0.65 and o.TextColor3.B < 0.4 then d = {8, 1, 2, S} end
	if not d then return end
	local q, v = qty(c), select(1, unpack(d))
	cards[c] = {lbl = o, offer = offer, val = v, q = q}
	local l = c:FindFirstChild("ValTag") or Instance.new("TextLabel", c)
	l.Name = "ValTag" l.ZIndex = isTab and 20 or 10 l.BackgroundTransparency = 1 l.Font = Enum.Font.FredokaOne l.TextScaled = true l.TextXAlignment = Enum.TextXAlignment.Left
	if isTab then
		l.TextColor3 = Color3.fromRGB(255, 220, 75)
		l.Size = UDim2.new(0.62, 0, 0.16, 0)
		l.Position = UDim2.new(0.05, 0, offer and 0.22 or 0.04, 0)
	else
		l.TextColor3 = Color3.new(1, 1, 1)
		l.Size = UDim2.new(0.7, 0, 0, offer and 22 or 30)
		l.Position = UDim2.new(0, 6, 0, offer and 34 or 4)
	end
	if not l:FindFirstChild("UIStroke") then
		local st = Instance.new("UIStroke", l)
		st.Color = Color3.fromRGB(15, 15, 25)
		st.Thickness = 2.2
	end
	l.Text = type(v) == "number" and fmt(v * q) or tostring(v)
	if offer then
		local sr = c:FindFirstChild("SRBox")
		if not sr then
			sr = Instance.new("Frame", c)
			sr.Name = "SRBox" sr.BackgroundTransparency = 1 sr.ZIndex = isTab and 21 or 11
			mkSR(sr, 0, "S", select(2, unpack(d)) or 1)
			mkSR(sr, isTab and 0.52 or 30, "R", select(3, unpack(d)) or 1)
		end
		if isTab then
			sr.Size = UDim2.new(0.36, 0, 0.34, 0)
			sr.Position = UDim2.new(0.61, 0, 0.22, 0)
		else
			sr.Size = UDim2.new(0, 52, 0, 58)
			sr.Position = UDim2.new(1, -55, 1, -99)
		end
		sr.SF.Tx.Text = tostring(select(2, unpack(d)) or 1)
		sr.RF.Tx.Text = tostring(select(3, unpack(d)) or 1)
		if not isTab then
			local vs = c:FindFirstChild("ValStroke") or Instance.new("Frame", c)
			vs.Name = "ValStroke" vs.Size = UDim2.new(1, 0, 1, -30) vs.Position = UDim2.new(0, 0, 0, 30) vs.BackgroundTransparency = 1 vs.ZIndex = 9
			if not vs:FindFirstChild("UIStroke") then
				local st2 = Instance.new("UIStroke", vs)
				st2.Color = Color3.new(1, 1, 1)
				st2.Thickness = 2
			end
		end
		local tr = c:FindFirstChild("TrTag") or Instance.new("Frame", c)
		if not tr:FindFirstChild("Tx") then
			tr.Name = "TrTag" tr.BackgroundColor3 = Color3.fromRGB(32, 36, 48) tr.BackgroundTransparency = 0.14 tr.ZIndex = isTab and 20 or 10
			Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
			local ts = Instance.new("UIStroke", tr) ts.Color = Color3.fromRGB(220, 225, 245) ts.Thickness = 1.3
			local ic = Instance.new("TextLabel", tr) ic.Name = "Ic" ic.Size = UDim2.new(0, 14, 0, 14) ic.Position = UDim2.new(0, 5, 0.5, -7) ic.BackgroundTransparency = 1 ic.Font = Enum.Font.GothamBlack ic.TextScaled = true ic.TextColor3 = Color3.new(1, 1, 1) ic.ZIndex = isTab and 21 or 11
			Instance.new("UIStroke", ic).Thickness = 1.4
			local tx = Instance.new("TextLabel", tr) tx.Name = "Tx" tx.BackgroundTransparency = 1 tx.Font = Enum.Font.FredokaOne tx.TextScaled = true tx.TextColor3 = Color3.new(1, 1, 1) tx.ZIndex = isTab and 21 or 11
		end
		if isTab then
			tr.Size = UDim2.new(0.9, 0, 0.13, 0)
			tr.Position = UDim2.new(0.05, 0, 0.63, 0)
		else
			tr.Size = UDim2.new(1, -10, 0, 16)
			tr.Position = UDim2.new(0, 5, 1, -38)
		end
		local trend = select(4, unpack(d)) or S
		tr.Tx.Text = trend
		if trend == S then
			tr.Ic.Visible = false tr.Tx.Size = UDim2.new(1, -8, 1, -2) tr.Tx.Position = UDim2.new(0, 4, 0, 1)
		else
			tr.Ic.Visible = true tr.Ic.Text = trend == R and "▼" or "▲" tr.Tx.Size = UDim2.new(1, -22, 1, -2) tr.Tx.Position = UDim2.new(0, 18, 0, 1)
		end
	end
	reqBar()
end

local IGN = {MM2ValUI = 1, TradeWinSplash = 1, Chat = 1, BubbleChat = 1, Freecam = 1, TopBar = 1}
local function reScan(g) if _G.RunId == myRun then for _, d in ipairs(g:GetDescendants()) do if d:IsA("TextLabel") then chkLbl(d, g) end end end end
local function bind(d, g)
	if d:IsA("TextLabel") then
		addC(d:GetPropertyChangedSignal("Text"), function() chkLbl(d, g) end)
		addC(d:GetPropertyChangedSignal("Visible"), function() chkLbl(d, g) reqBar() end)
		chkLbl(d, g)
	elseif d:IsA("GuiObject") then
		addC(d:GetPropertyChangedSignal("Visible"), function() if d.Visible then reScan(g) reqBar() end end)
	elseif d:IsA("UIGradient") then
		task.defer(function() local c = getCard(d, g) if c and cards[c] then chkLbl(cards[c].lbl, g) end end)
	end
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
reqBar() if _G.MM2Conns then
	for _, c in ipairs(_G.MM2Conns) do pcall(function() c:Disconnect() end) end
end
_G.MM2Conns = {}
local function addC(s, f) local c = s:Connect(f) table.insert(_G.MM2Conns, c) return c end
local function fmt(n) local s = tostring(n) while true do local k s, k = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2") if k == 0 then break end end return s end
local function vis(o) while o and o ~= G do if o:IsA("GuiObject") and not o.Visible then return false end o = o.Parent end return true end
local function qty(s) for _, c in ipairs(s:GetDescendants()) do if c:IsA("TextLabel") and c.Name ~= "ValTag" and c.Name ~= "TrTag" and c.Visible then local n = c.Text:gsub("%s+", ""):match("^[xX×](%d+)$") if n and tonumber(n) > 1 then return tonumber(n) end end end return 1 end
local BAN = {["Цветок"] = 1, ["Закат"] = 1}
local function badCol(c) local r, g, b = c.R * 255, c.G * 255, c.B * 255 return not (b > 120 and r > 180) and ((math.abs(r - g) < 22 and math.abs(g - b) < 22 and r > 95 and r < 215) or (g > r + 35 and g > b + 20) or (b > r + 35 and g > r + 10) or (r > g + 55 and r > b + 55 and g < 115 and b < 95)) end
local function isLow(o) local t = o.Text:gsub("^%s*(.-)%s*$", "%1") if isTab then return BAN[t] ~= nil end if BAN[t] or badCol(o.TextColor3) then return true end local p = o.Parent return p and p:IsA("GuiObject") and p.BackgroundTransparency < 0.5 and badCol(p.BackgroundColor3) end
local function isChroma(c, l) local g = l:FindFirstChildOfClass("UIGradient") or (l.Parent and l.Parent:FindFirstChildOfClass("UIGradient")) or c:FindFirstChildOfClass("UIGradient") if g and #g.Color.Keypoints >= 3 then return true end for _, x in ipairs(c:GetDescendants()) do if x:IsA("UIGradient") and #x.Color.Keypoints >= 3 then return true end end end

local function mkSR(p, y, lt, v)
	local lb = Instance.new("TextLabel", p)
	lb.Size = isTab and UDim2.new(0.36, 0, 0.46, 0) or UDim2.new(0, 18, 0, 26)
	lb.Position = isTab and UDim2.new(0.04, 0, y, 0) or UDim2.new(1, -49, 0, y + 1)
	lb.BackgroundTransparency = 1 lb.Font = Enum.Font.FredokaOne lb.TextScaled = true lb.Text = lt lb.TextColor3 = Color3.new(1, 1, 1) lb.ZIndex = 25
	Instance.new("UIStroke", lb).Thickness = 1.8
	local f = Instance.new("Frame", p)
	f.Name = lt .. "F"
	f.Size = isTab and UDim2.new(0.54, 0, 0.46, 0) or UDim2.new(0, 28, 0, 28)
	f.Position = isTab and UDim2.new(0.44, 0, y, 0) or UDim2.new(1, -29, 0, y)
	f.BackgroundTransparency = 1 f.ZIndex = 25
	Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
	local st = Instance.new("UIStroke", f) st.Color = Color3.new(1, 1, 1) st.Thickness = 1.8
	local c = Instance.new("TextLabel", f)
	c.Name = "Tx" c.Size = UDim2.new(1, -2, 1, -2) c.Position = UDim2.new(0, 1, 0, 1) c.BackgroundTransparency = 1 c.Font = Enum.Font.FredokaOne c.TextScaled = true c.Text = tostring(v) c.TextColor3 = Color3.new(1, 1, 1) c.ZIndex = 26
	Instance.new("UIStroke", c).Thickness = 2
end

local cards, qBar, trGui = {}, false, nil
local function clrCard(c) cards[c] = nil if c then for _, n in ipairs({"ValTag", "TrTag", "ValStroke", "SRBox"}) do local x = c:FindFirstChild(n) if x then x:Destroy() end end end end
local function updBar()
	if _G.RunId ~= myRun then return end
	local act, myS, thS, myP, thP = false, 0, 0, false, false
	if trGui and trGui.Parent and trGui.Enabled then for _, f in ipairs(trGui:GetDescendants()) do if (f.Name == "YourOffer" or f.Name == "TheirOffer") and vis(f) then act = true break end end end
	for c, inf in pairs(cards) do
		local o = inf.lbl
		if not c.Parent or not o.Parent or not vis(o) or isLow(o) then clrCard(c)
		elseif inf.offer then local v = inf.val if type(v) == "number" then if inf.offer == "YourOffer" then myS += v * inf.q else thS += v * inf.q end else if inf.offer == "YourOffer" then myP = true else thP = true end end end
	end
	bar.Visible = act
	if act then
		myL.Text = myP and "Priceless" or fmt(myS) thL.Text = thP and "Priceless" or fmt(thS) local df = thS - myS
		if myP or thP then stL.Text = "★ PRICELESS ★" dfL.Text = "" stL.TextColor3 = Color3.fromRGB(255, 225, 75) bs.Color = Color3.fromRGB(255, 215, 65) bGr.Color = ColorSequence.new(Color3.fromRGB(65, 50, 15), Color3.fromRGB(35, 25, 10))
		elseif df > 0 then stL.Text = df >= 300 and "🔥 BIG WIN 🔥" or "✨ SMALL WIN ✨" dfL.Text = "+" .. fmt(df) stL.TextColor3 = Color3.fromRGB(90, 255, 125) bs.Color = Color3.fromRGB(75, 245, 115) bGr.Color = ColorSequence.new(Color3.fromRGB(20, 65, 38), Color3.fromRGB(12, 35, 22))
		elseif df < 0 then stL.Text = df <= -300 and "💀 BIG LOSE 💀" or "⚠ SMALL LOSE ⚠" dfL.Text = "-" .. fmt(math.abs(df)) stL.TextColor3 = Color3.fromRGB(255, 95, 115) bs.Color = Color3.fromRGB(245, 75, 95) bGr.Color = ColorSequence.new(Color3.fromRGB(70, 22, 32), Color3.fromRGB(38, 12, 18))
		else stL.Text = "⚖ FAIR TRADE ⚖" dfL.Text = "0" stL.TextColor3 = Color3.fromRGB(130, 210, 255) bs.Color = Color3.fromRGB(105, 185, 255) bGr.Color = ColorSequence.new(Color3.fromRGB(25, 42, 75), Color3.fromRGB(15, 24, 45)) end
		dfL.TextColor3 = stL.TextColor3
	end
end
local function reqBar() if not qBar then qBar = true task.defer(function() qBar = false pcall(updBar) end) end end local function getCard(o, g)
	local offer, pr = nil, o.Parent
	if g.Name:find("Trade") then
		while pr and pr ~= g do
			if pr.Name == "YourOffer" or pr.Name == "TheirOffer" then offer = pr.Name break end
			pr = pr.Parent
		end
	end
	local minY = isTab and 85 or 52
	local maxS = isTab and 700 or 450
	local c = o.Parent
	while c and c ~= g do
		if c:IsA("GuiObject") and c.AbsoluteSize.X >= 52 and c.AbsoluteSize.Y >= minY and c.AbsoluteSize.X <= maxS and c.AbsoluteSize.Y <= maxS then break end
		c = c.Parent
	end
	if offer and c and c.Parent and c.Parent:IsA("GuiObject") and c.Parent.AbsoluteSize.Y > c.AbsoluteSize.Y and c.Parent.AbsoluteSize.Y <= maxS then c = c.Parent end
	return (c and c ~= g) and c or nil, offer
end

local function chkLbl(o, g)
	if _G.RunId ~= myRun or not o.Parent or o.Name == "ValTag" or o.Name == "TrTag" or o.Name == "Tx" or o.Name == "Ic" then return end
	local c, offer = getCard(o, g)
	if not c then return end
	if o.Text:gsub("%s+", ""):match("^[xX×]%d+$") then if cards[c] then chkLbl(cards[c].lbl, g) end return end
	local t = o.Text:gsub("^%s*(.-)%s*$", "%1")
	local base = RU[t] or t
	if not (_G.V[base] or _G.V["Chroma " .. base]) or not vis(o) or isLow(o) then if cards[c] and cards[c].lbl == o then clrCard(c) reqBar() end return end
	local ch = isChroma(c, o)
	local d = (ch and _G.V["Chroma " .. base]) or _G.V[base]
	if t == "Laser" and not ch and o.TextColor3.R > 0.75 and o.TextColor3.G > 0.65 and o.TextColor3.B < 0.4 then d = {8, 1, 2, S} end
	if not d then return end
	local q, v = qty(c), select(1, unpack(d))
	cards[c] = {lbl = o, offer = offer, val = v, q = q}
	local l = c:FindFirstChild("ValTag") or Instance.new("TextLabel", c)
	l.Name = "ValTag" l.ZIndex = isTab and 20 or 10 l.BackgroundTransparency = 1 l.Font = Enum.Font.FredokaOne l.TextScaled = true l.TextXAlignment = Enum.TextXAlignment.Left
	if isTab then l.TextColor3 = Color3.fromRGB(255, 220, 75) l.Size = UDim2.new(0.62, 0, 0.16, 0) l.Position = UDim2.new(0.05, 0, offer and 0.22 or 0.04, 0)
	else l.TextColor3 = Color3.new(1, 1, 1) l.Size = UDim2.new(0.7, 0, 0, offer and 22 or 30) l.Position = UDim2.new(0, 6, 0, offer and 34 or 4) end
	if not l:FindFirstChild("UIStroke") then local st = Instance.new("UIStroke", l) st.Color = Color3.fromRGB(15, 15, 25) st.Thickness = 2.2 end
	l.Text = type(v) == "number" and fmt(v * q) or tostring(v)
	if offer then
		local sr = c:FindFirstChild("SRBox")
		if not sr then sr = Instance.new("Frame", c) sr.Name = "SRBox" sr.BackgroundTransparency = 1 sr.ZIndex = isTab and 21 or 11 mkSR(sr, 0, "S", select(2, unpack(d)) or 1) mkSR(sr, isTab and 0.52 or 30, "R", select(3, unpack(d)) or 1) end
		if isTab then sr.Size = UDim2.new(0.36, 0, 0.34, 0) sr.Position = UDim2.new(0.61, 0, 0.22, 0)
		else sr.Size = UDim2.new(0, 52, 0, 58) sr.Position = UDim2.new(1, -55, 1, -99) end
		sr.SF.Tx.Text = tostring(select(2, unpack(d)) or 1) sr.RF.Tx.Text = tostring(select(3, unpack(d)) or 1)
		if not isTab then
			local vs = c:FindFirstChild("ValStroke") or Instance.new("Frame", c) vs.Name = "ValStroke" vs.Size = UDim2.new(1, 0, 1, -30) vs.Position = UDim2.new(0, 0, 0, 30) vs.BackgroundTransparency = 1 vs.ZIndex = 9
			if not vs:FindFirstChild("UIStroke") then local st2 = Instance.new("UIStroke", vs) st2.Color = Color3.new(1, 1, 1) st2.Thickness = 2 end
		end
		local tr = c:FindFirstChild("TrTag") or Instance.new("Frame", c)
		if not tr:FindFirstChild("Tx") then
			tr.Name = "TrTag" tr.BackgroundColor3 = Color3.fromRGB(32, 36, 48) tr.BackgroundTransparency = 0.14 tr.ZIndex = isTab and 20 or 10 Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
			local ts = Instance.new("UIStroke", tr) ts.Color = Color3.fromRGB(220, 225, 245) ts.Thickness = 1.3
			local ic = Instance.new("TextLabel", tr) ic.Name = "Ic" ic.Size = UDim2.new(0, 14, 0, 14) ic.Position = UDim2.new(0, 5, 0.5, -7) ic.BackgroundTransparency = 1 ic.Font = Enum.Font.GothamBlack ic.TextScaled = true ic.TextColor3 = Color3.new(1, 1, 1) ic.ZIndex = isTab and 21 or 11 Instance.new("UIStroke", ic).Thickness = 1.4
			local tx = Instance.new("TextLabel", tr) tx.Name = "Tx" tx.BackgroundTransparency = 1 tx.Font = Enum.Font.FredokaOne tx.TextScaled = true tx.TextColor3 = Color3.new(1, 1, 1) tx.ZIndex = isTab and 21 or 11
		end
		if isTab then tr.Size = UDim2.new(0.9, 0, 0.13, 0) tr.Position = UDim2.new(0.05, 0, 0.63, 0)
		else tr.Size = UDim2.new(1, -10, 0, 16) tr.Position = UDim2.new(0, 5, 1, -38) end
		local trend = select(4, unpack(d)) or S tr.Tx.Text = trend
		if trend == S then tr.Ic.Visible = false tr.Tx.Size = UDim2.new(1, -8, 1, -2) tr.Tx.Position = UDim2.new(0, 4, 0, 1)
		else tr.Ic.Visible = true tr.Ic.Text = trend == R and "▼" or "▲" tr.Tx.Size = UDim2.new(1, -22, 1, -2) tr.Tx.Position = UDim2.new(0, 18, 0, 1) end
	end
	reqBar()
end

local IGN = {MM2ValUI = 1, TradeWinSplash = 1, Chat = 1, BubbleChat = 1, Freecam = 1, TopBar = 1}
local function reScan(g) if _G.RunId == myRun then for _, d in ipairs(g:GetDescendants()) do if d:IsA("TextLabel") then chkLbl(d, g) end end end end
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
reqBar() local function getCard(o, g)
	local offer, pr = nil, o.Parent
	if g.Name:find("Trade") then
		while pr and pr ~= g do
			if pr.Name == "YourOffer" or pr.Name == "TheirOffer" then offer = pr.Name break end
			pr = pr.Parent
		end
	end
	local minY = isTab and 85 or 52
	local maxS = isTab and 700 or 450
	local c = o.Parent
	while c and c ~= g do
		if c:IsA("GuiObject") and c.AbsoluteSize.X >= 52 and c.AbsoluteSize.Y >= minY and c.AbsoluteSize.X <= maxS and c.AbsoluteSize.Y <= maxS then break end
		c = c.Parent
	end
	if offer and c and c.Parent and c.Parent:IsA("GuiObject") and c.Parent.AbsoluteSize.Y > c.AbsoluteSize.Y and c.Parent.AbsoluteSize.Y <= maxS then c = c.Parent end
	return (c and c ~= g) and c or nil, offer
end

local function chkLbl(o, g)
	if _G.RunId ~= myRun or not o.Parent or o.Name == "ValTag" or o.Name == "TrTag" or o.Name == "Tx" or o.Name == "Ic" then return end
	local c, offer = getCard(o, g)
	if not c then return end
	if o.Text:gsub("%s+", ""):match("^[xX×]%d+$") then if cards[c] then chkLbl(cards[c].lbl, g) end return end
	local t = o.Text:gsub("^%s*(.-)%s*$", "%1")
	local base = RU[t] or t
	if not (_G.V[base] or _G.V["Chroma " .. base]) or not vis(o) or isLow(o) then if cards[c] and cards[c].lbl == o then clrCard(c) reqBar() end return end
	local ch = isChroma(c, o)
	local d = (ch and _G.V["Chroma " .. base]) or _G.V[base]
	if t == "Laser" and not ch and o.TextColor3.R > 0.75 and o.TextColor3.G > 0.65 and o.TextColor3.B < 0.4 then d = {8, 1, 2, S} end
	if not d then return end
	local q, v = qty(c), select(1, unpack(d))
	cards[c] = {lbl = o, offer = offer, val = v, q = q}
	local l = c:FindFirstChild("ValTag") or Instance.new("TextLabel", c)
	l.Name = "ValTag" l.ZIndex = isTab and 20 or 10 l.BackgroundTransparency = 1 l.Font = Enum.Font.FredokaOne l.TextScaled = true l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextColor3 = Color3.new(1, 1, 1)
	if isTab then l.Size = UDim2.new(0.62, 0, 0.16, 0) l.Position = UDim2.new(0.05, 0, offer and 0.22 or 0.04, 0)
	else l.Size = UDim2.new(0.7, 0, 0, offer and 22 or 30) l.Position = UDim2.new(0, 6, 0, offer and 34 or 4) end
	if not l:FindFirstChild("UIStroke") then local st = Instance.new("UIStroke", l) st.Color = Color3.fromRGB(15, 15, 25) st.Thickness = 2.2 end
	l.Text = type(v) == "number" and fmt(v * q) or tostring(v) if offer then
		local sr = c:FindFirstChild("SRBox")
		if not sr then sr = Instance.new("Frame", c) sr.Name = "SRBox" sr.BackgroundTransparency = 1 sr.ZIndex = isTab and 21 or 11 mkSR(sr, 0, "S", select(2, unpack(d)) or 1) mkSR(sr, isTab and 0.52 or 30, "R", select(3, unpack(d)) or 1) end
		if isTab then sr.Size = UDim2.new(0.36, 0, 0.34, 0) sr.Position = UDim2.new(0.61, 0, 0.22, 0)
		else sr.Size = UDim2.new(0, 52, 0, 58) sr.Position = UDim2.new(1, -55, 1, -99) end
		sr.SF.Tx.Text = tostring(select(2, unpack(d)) or 1) sr.RF.Tx.Text = tostring(select(3, unpack(d)) or 1)
		if not isTab then
			local vs = c:FindFirstChild("ValStroke") or Instance.new("Frame", c) vs.Name = "ValStroke" vs.Size = UDim2.new(1, 0, 1, -30) vs.Position = UDim2.new(0, 0, 0, 30) vs.BackgroundTransparency = 1 vs.ZIndex = 9
			if not vs:FindFirstChild("UIStroke") then local st2 = Instance.new("UIStroke", vs) st2.Color = Color3.new(1, 1, 1) st2.Thickness = 2 end
		end
		local tr = c:FindFirstChild("TrTag") or Instance.new("Frame", c)
		if not tr:FindFirstChild("Tx") then
			tr.Name = "TrTag" tr.BackgroundColor3 = Color3.fromRGB(32, 36, 48) tr.BackgroundTransparency = 0.14 tr.ZIndex = isTab and 20 or 10 Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
			local ts = Instance.new("UIStroke", tr) ts.Color = Color3.fromRGB(220, 225, 245) ts.Thickness = 1.3
			local ic = Instance.new("TextLabel", tr) ic.Name = "Ic" ic.Size = UDim2.new(0, 14, 0, 14) ic.Position = UDim2.new(0, 5, 0.5, -7) ic.BackgroundTransparency = 1 ic.Font = Enum.Font.GothamBlack ic.TextScaled = true ic.TextColor3 = Color3.new(1, 1, 1) ic.ZIndex = isTab and 21 or 11 Instance.new("UIStroke", ic).Thickness = 1.4
			local tx = Instance.new("TextLabel", tr) tx.Name = "Tx" tx.BackgroundTransparency = 1 tx.Font = Enum.Font.FredokaOne tx.TextScaled = true tx.TextColor3 = Color3.new(1, 1, 1) tx.ZIndex = isTab and 21 or 11
		end
		if isTab then tr.Size = UDim2.new(0.9, 0, 0.13, 0) tr.Position = UDim2.new(0.05, 0, 0.63, 0)
		else tr.Size = UDim2.new(1, -10, 0, 16) tr.Position = UDim2.new(0, 5, 1, -38) end
		local trend = select(4, unpack(d)) or S tr.Tx.Text = trend
		if trend == S then tr.Ic.Visible = false tr.Tx.Size = UDim2.new(1, -8, 1, -2) tr.Tx.Position = UDim2.new(0, 4, 0, 1)
		else tr.Ic.Visible = true tr.Ic.Text = trend == R and "▼" or "▲" tr.Tx.Size = UDim2.new(1, -22, 1, -2) tr.Tx.Position = UDim2.new(0, 18, 0, 1) end
	end
	reqBar()
end

local IGN = {MM2ValUI = 1, TradeWinSplash = 1, Chat = 1, BubbleChat = 1, Freecam = 1, TopBar = 1}
local function reScan(g) if _G.RunId == myRun then for _, d in ipairs(g:GetDescendants()) do if d:IsA("TextLabel") then chkLbl(d, g) end end end end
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
