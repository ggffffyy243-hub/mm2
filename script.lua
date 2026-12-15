local R,I,S="RECEDING","RISING","STABLE"
_G.V={
["Nik's Scythe"]={"Priceless"},["Gingerscope"]={16750,5,R},["Traveler's Axe"]={6850,5,R},
["Traveler's Gun"]={4400,5,R},["Evergun"]={3350,5,R},["Evergreen"]={2750,5,R},
["Constellation"]={2500,5,R},["Celestial"]={1925,5,R},["Turkey"]={1950,5,I},
["Alienbeam"]={1875,5,R},["Raygun"]={1850,5,R},["Vampire's Gun"]={1625,5,I},
["Darkshot"]={1450,5,R},["Darksword"]={1425,5,R},["Vampire's Axe"]={1200,5,I},
["Blossom"]={1160,5,R},["Sakura"]={1150,5,R},["Snowcannon"]={900,5,I},
["Bauble"]={875,5,I},["Sunrise"]={800,5,R},["Sunset"]={650,5,R},
["Emberbow"]={525,5,R},["Emberscythe"]={525,5,R},["Soul"]={480,5,R},
["Spirit"]={470,5,R},["Rainbow Gun"]={405,4,R},["Flora"]={400,4,R},
["Rainbow"]={400,4,R},["Xenoknife"]={400,4,R},["Xenoshot"]={400,4,R},
["Bloom"]={395,4,R},["Heartwand"]={340,4,I},["Heart Wand"]={340,4,I},["Harvester"]={340,3,I},
["Blizzard"]={250,3,R},["Snowstorm"]={250,3,R},["Icepiercer"]={250,3,I},
["Flowerwood Gun"]={240,3,R},["Ocean"]={235,3,R},["Flowerwood"]={235,3,R},
["Waves"]={230,3,R},["Corrupt"]={230,3,S},["Snow Dagger"]={195,3,I},
["Treat"]={195,3,I},["Sweet"]={190,3,I},["Bat"]={165,3,I},
["Candy"]={130,2,I},["Borealis"]={130,2,R},["Embercycle"]={125,2,R},
["Australis"]={125,2,R},["Icecream"]={125,2,R},["Watergun"]={125,2,R},
["Immortal"]={120,2,R},["Mortal"]={120,2,R},["Pearlshine"]={80,1,R},
["Pearl"]={75,1,R},["Beachy"]={65,1,R},["Heartblade"]={65,1,R},
["Ornament"]={65,1,R},["Sands"]={65,1,R},["Icebreaker"]={65,1,R}
}
local T={
["Batwing"]={40,1,R},["Red Luger"]={35,1,R},["Elderwood Scythe"]={35,1,R},
["Swirly Axe"]={35,1,R},["Darkbringer"]={32,1,R},["Elderwood Revolver"]={32,1,R},
["Iceblaster"]={32,1,R},["Lightbringer"]={32,1,R},["Phantom"]={32,1,R},
["Spectre"]={32,1,R},["Candleflame"]={30,1,R},["Elderwood Blade"]={30,1,R}, ["Makeshift"]={30,1,R},["Sugar"]={30,1,R},["Hallowscythe"]={30,1,R},
["Green Luger"]={23,1,R},["Amerilaser"]={22,1,R},["Laser"]={22,1,R},
["Hallowgun"]={20,1,R},["Luger"]={20,1,I},["Nightblade"]={20,1,R},
["Shark"]={20,1,R},["Icebeam"]={18,1,R},["Plasmabeam"]={18,1,R},
["Swirly Gun"]={18,1,R},["BattleAxe II"]={17,1,R},["Blaster"]={17,1,R},
["Ginger Luger"]={17,1,R},["Pixel"]={17,1,R},["Logchopper"]={17,1,R},
["Gemstone"]={15,1,R},["Iceflake"]={15,1,R},["Old Glory"]={15,1,R},
["Plasmablade"]={15,1,R},["Slasher"]={15,1,R},["Vampire's Edge"]={15,1,S},
["Deathshard"]={13,1,R},["Eternalcane"]={13,1,R},["Gingerblade"]={13,1,R},
["Jinglegun"]={13,1,R},["Lugercane"]={13,1,R},["Minty"]={13,1,R},
["Nebula"]={13,1,R},["Virtual"]={13,1,R},["Icewing"]={13,1,R},
["BattleAxe"]={12,1,S},["Cookiecane"]={12,1,R},["Gingermint"]={12,1,R},
["Swirly Blade"]={12,1,R},["Chill"]={10,1,R},["Clockwork"]={10,1,R},
["Fang"]={10,1,R},["Frostsaber"]={10,1,S},["Heat"]={10,1,R},
["Spider"]={10,1,R},["Tides"]={10,1,R},["Bioblade"]={8,1,R},
["Eternal III"]={8,1,R},["Eternal IV"]={8,1,R},["Hallow's Blade"]={8,1,S},
["Hallow's Edge"]={8,1,S},["Saw"]={8,1,S},["Blood"]={8,1,S},
["Ghost"]={8,1,R},["America"]={7,1,S},["Boneblade"]={7,1,S},
["Eternal"]={7,1,R},["Eternal II"]={7,1,R},["Frostbite"]={7,1,S},
["Ghostblade"]={7,1,S},["Ice Dragon"]={7,1,R},["Ice Shard"]={7,1,R},
["Prismatic"]={7,1,S},["Pumpking"]={7,1,R},["Handsaw"]={7,1,S},
["Xmas"]={7,1,R},["Prince"]={6,1,S},["Shadow"]={6,1,S},
["Eggblade"]={5,1,S},["Flames"]={5,1,R},["Snowflake"]={5,1,S},
["Winter's Edge"]={5,1,R},["Phaser"]={5,1,S},["Peppermint"]={4,1,S},
["Cowboy"]={4,1,R},["Golden"]={4,1,S},["Cookieblade"]={3,1,S},
["Blue Seer"]={3,1,S},["Purple Seer"]={3,1,S},["Red Seer"]={3,1,S},
["Seer"]={3,1,S},["Splitter"]={3,1,S},["Orange Seer"]={2,1,S},["Yellow Seer"]={2,1,S}
}
for k,v in pairs(T)do _G.V[k]=v end
local C={ ["Chroma Traveler's Gun"]={135000,5,R},["Chroma Evergun"]={52000,5,R},
["Chroma Evergreen"]={43000,5,I},["Chroma Bauble"]={30000,5,R},
["Chroma Constellation"]={27500,5,R},["Chroma Vampire's Gun"]={24000,5,I},
["Chroma Alienbeam"]={19500,5,I},["Chroma Raygun"]={12500,5,R},
["Chroma Sunrise"]={8600,5,I},["Chroma Snowcannon"]={7750,5,R},
["Chroma Emberscythe"]={6250,5,R},["Chroma Sunset"]={5750,5,I},
["Chroma Blizzard"]={5500,5,I},["Chroma Emberbow"]={4750,5,R},
["Chroma Snowstorm"]={4250,5,I},["Chroma Heartwand"]={3500,5,R},
["Chroma Heart Wand"]={3500,5,R},["Chroma Snow Dagger"]={2350,4,R},
["Chroma Watergun"]={2300,4,R},["Chroma Ornament"]={1875,4,I},
["Chroma Dye"]={1775,4,R},["Chroma Sweet"]={1725,4,R},
["Chroma Embercycle"]={1450,4,R},["Chroma Icecream"]={1400,4,R},
["Chroma Immortal"]={1175,4,I},["Chroma Mortal"]={1150,4,I},
["Chroma Sands"]={850,4,R},["Chroma Beachy"]={800,4,R},
["Chroma Darkbringer"]={65,1,R},["Chroma Lightbringer"]={60,1,R},
["Chroma Luger"]={50,1,R},["Chroma Candleflame"]={40,1,R},
["Chroma Laser"]={40,1,R},["Chroma Elderwood Blade"]={37,1,R},
["Chroma Swirly Gun"]={35,1,R},["Chroma Deathshard"]={33,1,R},
["Chroma Cookiecane"]={32,1,R},["Chroma Fang"]={32,1,R},
["Chroma Gemstone"]={32,1,R},["Chroma Shark"]={32,1,R},
["Chroma Slasher"]={30,1,R},["Chroma Heat"]={28,1,R},
["Chroma Seer"]={27,1,R},["Chroma Tides"]={27,1,R},
["Chroma Gingerblade"]={25,1,R},["Chroma Saw"]={23,1,R},
["Chroma Boneblade"]={22,1,R}
}
for k,v in pairs(C)do _G.V[k]=v end
local RU={
["Проникатель льда"]="Icepiercer",["Жнец"]="Harvester",["Сахар"]="Sugar",
["Конфета"]="Candy",["Конфеты"]="Candy",["Летучее крыло"]="Batwing",
["Летучий крыло"]="Batwing",["Летучии крыло"]="Batwing",["Ледяное крыло"]="Icewing",
["Ледяные крылья"]="Icewing",["Ледоруб"]="Icebreaker",["Ледокол"]="Icebreaker",
["Сердцеед"]="Heartblade",["Тёмный вестник"]="Darkbringer",["Тёмный Приносящий"]="Darkbringer", ["Светлый вестник"]="Lightbringer",["Светлый Приносящий"]="Lightbringer",["Люгер"]="Luger",
["Красный люгер"]="Red Luger",["Зелёный люгер"]="Green Luger",["Коса старейшины"]="Elderwood Scythe",
["Коса из Старого Дерева"]="Elderwood Scythe",["Револьвер старейшины"]="Elderwood Revolver",
["Клинок старейшины"]="Elderwood Blade",["Лазер"]="Laser",["Акула"]="Shark",
["Ночной клинок"]="Nightblade",["Пламя"]="Flames",["Тепло"]="Heat",["Прилив"]="Tides",
["Клык"]="Fang",["Пила"]="Saw",["Призрак"]="Ghost",["Кровь"]="Blood",
["Коса Ника"]="Nik's Scythe",["Искажённый"]="Corrupt",["Коррумпированный"]="Corrupt",
["Песок"]="Sands",["Затененный"]="Shadow",["Затенённый"]="Shadow",["Смертный"]="Mortal"
}
_G.RunId=(_G.RunId or 0)+1 local myRun=_G.RunId
local G=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local TS=game:GetService("TweenService")
local GOLD=Color3.fromRGB(255,215,65)
for _,v in ipairs(G:GetDescendants())do if v.Name=="ValTag"or v.Name=="TrTag"or v.Name=="ValStroke"then v:Destroy()end end
if G:FindFirstChild("MM2ValUI")then G.MM2ValUI:Destroy()end
local ui=Instance.new("ScreenGui",G)ui.Name="MM2ValUI"ui.IgnoreGuiInset=true ui.ResetOnSpawn=false ui.DisplayOrder=999
local bg=Instance.new("Frame",ui)bg.Size=UDim2.new(1,0,1,0)bg.BackgroundColor3=Color3.new(1,1,1)bg.ZIndex=50
TS:Create(bg,TweenInfo.new(0.25),{BackgroundColor3=Color3.fromRGB(35,10,60),BackgroundTransparency=0.2}):Play()
local gr=Instance.new("UIGradient",bg)gr.Rotation=45 gr.Color=ColorSequence.new(Color3.fromRGB(85,15,135),Color3.fromRGB(15,5,30))
local function mkGo(x,y,sz,rot)
local t=Instance.new("TextLabel",bg)t.Size=UDim2.new(0,sz,0,sz)t.Position=UDim2.new(x,0,y,0)t.BackgroundTransparency=1 t.Font=Enum.Font.GothamBlack t.TextScaled=true t.Text="ゴ"t.TextColor3=Color3.fromRGB(205,65,255)t.Rotation=rot t.ZIndex=51
local s=Instance.new("UIStroke",t)s.Color=Color3.fromRGB(15,0,30)s.Thickness=4 task.spawn(function()while t and t.Parent do t.Position=UDim2.new(x,math.random(-6,6),y,math.random(-6,6))task.wait(0.04)end end)
end
mkGo(0.05,0.1,70,-20)mkGo(0.22,0.16,52,-10)mkGo(0.75,0.08,75,15)mkGo(0.88,0.22,55,-15)
mkGo(0.06,0.68,75,12)mkGo(0.24,0.78,50,-18)mkGo(0.72,0.72,68,-12)mkGo(0.86,0.62,55,20)
mkGo(0.46,0.08,58,-8)mkGo(0.48,0.78,60,10)
local box=Instance.new("Frame",bg)box.Size=UDim2.new(0,340,0,96)box.Position=UDim2.new(-0.5,0,0.5,-48)box.BackgroundColor3=Color3.fromRGB(255,205,40)box.Rotation=-3 box.ZIndex=52
Instance.new("UICorner",box).CornerRadius=UDim.new(0,10)
local bs0=Instance.new("UIStroke",box)bs0.Color=Color3.fromRGB(20,10,30)bs0.Thickness=4
local t1=Instance.new("TextLabel",box)t1.Size=UDim2.new(1,-16,0,52)t1.Position=UDim2.new(0,8,0,6)t1.BackgroundTransparency=1 t1.Font=Enum.Font.GothamBlack t1.TextScaled=true t1.Text="★ MM2 VALUES ★"t1.TextColor3=Color3.new(1,1,1)t1.ZIndex=53
Instance.new("UIStroke",t1).Thickness=3
local t2=Instance.new("TextLabel",box)t2.Size=UDim2.new(1,-20,0,26)t2.Position=UDim2.new(0,10,0,60)t2.BackgroundColor3=Color3.fromRGB(25,15,35)t2.Font=Enum.Font.GothamBlack t2.TextScaled=true t2.Text="➔ TO BE CONTINUED..."t2.TextColor3=Color3.fromRGB(255,220,70)t2.ZIndex=53
Instance.new("UICorner",t2).CornerRadius=UDim.new(0,6)
TS:Create(box,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(0.5,-170,0.5,-48)}):Play()
task.delay(2.7,function()
TS:Create(box,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.new(1.5,0,0.5,-48)}):Play()
TS:Create(bg,TweenInfo.new(0.35),{BackgroundTransparency=1}):Play()
task.wait(0.4)if bg then bg:Destroy()end
end)
local ck=Instance.new("TextLabel",ui)ck.Size=UDim2.new(0,44,0,44)ck.Position=UDim2.new(0,14,0,55)
ck.BackgroundColor3=Color3.fromRGB(25,115,245)ck.Text="✓"ck.Font=Enum.Font.FredokaOne ck.TextSize=30 ck.TextColor3=Color3.new(1,1,1)ck.Active=true ck.Draggable=true
Instance.new("UICorner",ck).CornerRadius=UDim.new(0,8) local cks=Instance.new("UIStroke",ck)cks.Color=Color3.fromRGB(10,45,110)cks.Thickness=2
local bar=Instance.new("Frame",ui)bar.Size=UDim2.new(0,330,0,66)bar.Position=UDim2.new(0.5,-165,0,8)
bar.BackgroundColor3=Color3.new(1,1,1)bar.BackgroundTransparency=0.05 bar.Visible=false bar.Active=true bar.Draggable=true
Instance.new("UICorner",bar).CornerRadius=UDim.new(0,14)
local bGr=Instance.new("UIGradient",bar)bGr.Rotation=90
local bs=Instance.new("UIStroke",bar)bs.Thickness=2.5
local function mkBox(x,w,c1,c2)
local f=Instance.new("Frame",bar)f.Size=UDim2.new(w,-8,0,28)f.Position=UDim2.new(x,4,0,32)f.BackgroundColor3=Color3.fromRGB(35,38,48)f.BackgroundTransparency=0.15
Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
local l=Instance.new("TextLabel",f)l.Size=UDim2.new(1,-6,1,-2)l.Position=UDim2.new(0,3,0,1)l.BackgroundTransparency=1 l.Font=Enum.Font.FredokaOne l.TextScaled=true l.Text="0"l.TextColor3=Color3.new(1,1,1)
local s=Instance.new("UIStroke",l)s.Color=Color3.fromRGB(15,15,25)s.Thickness=1.6
if c1 then local g=Instance.new("UIGradient",l)g.Rotation=90 g.Color=ColorSequence.new(c1,c2 or c1)end
return l
end
local stL=Instance.new("TextLabel",bar)stL.Size=UDim2.new(1,-16,0,24)stL.Position=UDim2.new(0,8,0,4)stL.BackgroundTransparency=1 stL.Font=Enum.Font.FredokaOne stL.TextScaled=true stL.TextColor3=Color3.new(1,1,1)
Instance.new("UIStroke",stL).Thickness=1.8
local myL=mkBox(0,0.34,Color3.fromRGB(130,255,170),Color3.fromRGB(40,210,95))
local dfL=mkBox(0.34,0.32)
local thL=mkBox(0.66,0.34,Color3.fromRGB(255,150,180),Color3.fromRGB(235,65,105))
local function fmt(n)local s=tostring(n)while true do local k s,k=s:gsub("^(-?%d+)(%d%d%d)","%1,%2")if k==0 then break end end return s end
local function vis(o)while o and o~=G do if o:IsA("GuiObject")and not o.Visible then return false end o=o.Parent end return true end
local function qty(s)for _,c in ipairs(s:GetDescendants())do if c:IsA("TextLabel")and c.Name~="ValTag"and c.Name~="TrTag"and c.Visible then local n=c.Text:gsub("%s+",""):match("^[xX×](%d+)$")if n and tonumber(n)>1 then return tonumber(n)end end end return 1 end
local BAN={["Цветок"]=true,["Закат"]=true}
local function badCol(c) local r,g,b=c.R*255,c.G*255,c.B*255
if b>120 and r>180 then return false end
if math.abs(r-g)<22 and math.abs(g-b)<22 and r>95 and r<215 then return true end
if g>r+35 and g>b+20 then return true end
if b>r+35 and g>r+10 then return true end
if r>g+55 and r>b+55 and g<115 and b<95 then return true end
return false
end
local function isLow(o)
local t=o.Text:gsub("^%s*(.-)%s*$","%1")
if BAN[t]or badCol(o.TextColor3)then return true end
local p=o.Parent
return p and p:IsA("GuiObject")and p.BackgroundTransparency<0.5 and badCol(p.BackgroundColor3)
end
local function isChroma(card,lbl)
local g=lbl:FindFirstChildOfClass("UIGradient")or(lbl.Parent and lbl.Parent:FindFirstChildOfClass("UIGradient"))or card:FindFirstChildOfClass("UIGradient")
if g and #g.Color.Keypoints>=3 then return true end
for _,c in ipairs(card:GetChildren())do local cg=c:FindFirstChildOfClass("UIGradient")if cg and #cg.Color.Keypoints>=3 then return true end end
return false
end
local busy=false
local function upd()
if busy or _G.RunId~=myRun then return end
busy=true
pcall(function()
local act,myS,thS,myP,thP,vTags,vTr=false,0,0,false,false,{},{}
for _,g in ipairs(G:GetChildren())do
if g:IsA("ScreenGui")and g.Enabled and g.Name~="MM2ValUI"and g.Name~="Chat"and g.Name~="BubbleChat"and g.Name~="Freecam"and g.Name~="TopBar"then
local isTr=g.Name:find("Trade")~=nil
if isTr then for _,f in ipairs(g:GetDescendants())do if(f.Name=="YourOffer"or f.Name=="TheirOffer")and vis(f)then act=true break end end end
for _,o in ipairs(g:GetDescendants())do
if o:IsA("TextLabel")and o.Visible and o.Parent and o.Name~="ValTag"and o.Name~="TrTag"then
local t=o.Text:gsub("^%s*(.-)%s*$","%1")
local base=RU[t]or t
if(_G.V[base]or _G.V["Chroma "..base])and vis(o)and not isLow(o)then
local offer=nil
if isTr then local pr=o.Parent while pr and pr~=g do if pr.Name=="YourOffer"or pr.Name=="TheirOffer"then offer=pr.Name break end pr=pr.Parent end end local inOffer=(offer~=nil)
local card=o.Parent
while card and card~=g do
if card:IsA("GuiObject")and card.AbsoluteSize.X>=52 and card.AbsoluteSize.Y>=52 and card.AbsoluteSize.X<=450 and card.AbsoluteSize.Y<=450 then break end
card=card.Parent
end
if inOffer and card and card.Parent and card.Parent:IsA("GuiObject")and card.Parent.AbsoluteSize.Y>card.AbsoluteSize.Y and card.Parent.AbsoluteSize.Y<=450 then card=card.Parent end
if card and card~=g and not vTags[card]then
vTags[card]=true
local ch=isChroma(card,o)
local d=(ch and _G.V["Chroma "..base])or _G.V[base]
if t=="Laser"and not ch and o.TextColor3.R>0.75 and o.TextColor3.G>0.65 and o.TextColor3.B<0.4 then d={8,1,S}end
if d then
local q=qty(card)
local l=card:FindFirstChild("ValTag")or Instance.new("TextLabel",card)
l.Name="ValTag"l.ZIndex=10 l.BackgroundTransparency=1 l.Font=Enum.Font.FredokaOne l.TextScaled=true l.TextXAlignment=Enum.TextXAlignment.Left l.TextColor3=Color3.new(1,1,1)
l.Size=UDim2.new(0.85,0,0,inOffer and 22 or 34)l.Position=UDim2.new(0,6,0,inOffer and 34 or 4)
if not l:FindFirstChild("UIStroke")then local st=Instance.new("UIStroke",l)st.Color=Color3.fromRGB(15,15,25)st.Thickness=2.2 end
local v=d[1]
l.Text=type(v)=="number"and fmt(v*q)or tostring(v)
if inOffer then
vTr[card]=true
local vs=card:FindFirstChild("ValStroke")or Instance.new("Frame",card)
vs.Name="ValStroke"vs.Size=UDim2.new(1,0,1,-30)vs.Position=UDim2.new(0,0,0,30)vs.BackgroundTransparency=1 vs.ZIndex=9
if not vs:FindFirstChild("UIStroke")then local st2=Instance.new("UIStroke",vs)st2.Color=Color3.new(1,1,1)st2.Thickness=2 end
local tr=card:FindFirstChild("TrTag")or Instance.new("Frame",card)
if not tr:FindFirstChild("Tx")then
tr.Name="TrTag"tr.Size=UDim2.new(1,-10,0,16)tr.Position=UDim2.new(0,5,1,-38)tr.BackgroundColor3=Color3.fromRGB(32,36,48)tr.BackgroundTransparency=0.14 tr.ZIndex=10
Instance.new("UICorner",tr).CornerRadius=UDim.new(1,0) local ts=Instance.new("UIStroke",tr)ts.Color=Color3.fromRGB(190,195,215)ts.Thickness=1.3
local ic=Instance.new("TextLabel",tr)ic.Name="Ic"ic.Size=UDim2.new(0,12,0,12)ic.Position=UDim2.new(0,4,0.5,-6)ic.Font=Enum.Font.FredokaOne ic.TextScaled=true ic.TextColor3=Color3.fromRGB(25,25,35)ic.ZIndex=11
Instance.new("UICorner",ic).CornerRadius=UDim.new(1,0)
local tx=Instance.new("TextLabel",tr)tx.Name="Tx"tx.Size=UDim2.new(1,-20,1,-2)tx.Position=UDim2.new(0,18,0,1)tx.BackgroundTransparency=1 tx.Font=Enum.Font.FredokaOne tx.TextScaled=true tx.TextColor3=Color3.new(1,1,1)tx.ZIndex=11
end
local st=d[3]or S
tr.Tx.Text=st tr.Ic.Text=st==R and"↘"or st==I and"↗"or"⊶"
tr.Ic.BackgroundColor3=st==R and Color3.fromRGB(255,210,60)or st==I and Color3.fromRGB(80,255,115)or Color3.fromRGB(220,225,235)
if type(v)=="number"then if offer=="YourOffer"then myS+=v*q else thS+=v*q end else if offer=="YourOffer"then myP=true else thP=true end end
end end end end end end end end
for _,v in ipairs(G:GetDescendants())do
if v.Name=="ValTag"and not vTags[v.Parent]then v:Destroy()end
if(v.Name=="TrTag"or v.Name=="ValStroke")and not vTr[v.Parent]then v:Destroy()end
end
bar.Visible=act
if act then
myL.Text=myP and"Priceless"or fmt(myS)
thL.Text=thP and"Priceless"or fmt(thS)
local df=thS-myS
if myP or thP then stL.Text="★ PRICELESS ★"dfL.Text=""stL.TextColor3=Color3.fromRGB(255,225,75)bs.Color=Color3.fromRGB(255,215,65)bGr.Color=ColorSequence.new(Color3.fromRGB(65,50,15),Color3.fromRGB(35,25,10))
elseif df>0 then stL.Text=df>=300 and"🔥 BIG WIN 🔥"or"✨ SMALL WIN ✨"dfL.Text="+"..fmt(df)stL.TextColor3=Color3.fromRGB(90,255,125)bs.Color=Color3.fromRGB(75,245,115)bGr.Color=ColorSequence.new(Color3.fromRGB(20,65,38),Color3.fromRGB(12,35,22))
elseif df<0 then stL.Text=df<=-300 and"💀 BIG LOSE 💀"or"⚠ SMALL LOSE ⚠"dfL.Text="-"..fmt(math.abs(df))stL.TextColor3=Color3.fromRGB(255,95,115)bs.Color=Color3.fromRGB(245,75,95)bGr.Color=ColorSequence.new(Color3.fromRGB(70,22,32),Color3.fromRGB(38,12,18))
else stL.Text="⚖ FAIR TRADE ⚖"dfL.Text="0"stL.TextColor3=Color3.fromRGB(130,210,255)bs.Color=Color3.fromRGB(105,185,255)bGr.Color=ColorSequence.new(Color3.fromRGB(25,42,75),Color3.fromRGB(15,24,45))end
dfL.TextColor3=stL.TextColor3
end
end)
busy=false
end
task.spawn(function()while _G.RunId==myRun and task.wait(0.35)do upd()end end)
