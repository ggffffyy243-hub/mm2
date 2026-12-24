local R,I,S="RECEDING","RISING","STABLE"
_G.V={
["Nik's Scythe"]={"Priceless",10,10,S},["Gingerscope"]={16500,5,4,R},["Traveler's Axe"]={6700,5,5,R},
["Traveler's Gun"]={4300,5,5,R},["Evergun"]={3400,5,4,S},["Evergreen"]={2800,5,4,S},
["Constellation"]={2500,5,4,S},["Celestial"]={1925,5,4,S},["Turkey"]={1950,5,4,S},
["Alienbeam"]={1875,5,4,S},["Raygun"]={1850,5,3,S},["Vampire's Gun"]={1625,5,4,S},
["Darkshot"]={1450,5,4,S},["Darksword"]={1425,5,4,S},["Vampire's Axe"]={1200,5,4,S},
["Blossom"]={1160,5,4,S},["Sakura"]={1150,5,4,S},["Snowcannon"]={900,5,3,S},
["Bauble"]={875,5,4,S},["Sunrise"]={800,5,4,S},["Sunset"]={650,5,3,S},
["Emberbow"]={525,5,3,R},["Emberscythe"]={525,5,3,R},["Soul"]={480,5,3,S},
["Spirit"]={470,5,3,S},["Rainbow Gun"]={405,4,3,S},["Flora"]={400,4,3,S},
["Rainbow"]={400,4,3,S},["Xenoknife"]={400,4,3,S},["Xenoshot"]={400,4,3,S},
["Bloom"]={395,4,3,S},["Heartwand"]={340,4,3,S},["Heart Wand"]={340,4,3,S},["Harvester"]={340,3,2,S},
["Blizzard"]={250,3,3,S},["Snowstorm"]={250,3,3,S},["Icepiercer"]={250,3,2,S},
["Flowerwood Gun"]={240,3,3,S},["Flowerwood"]={235,3,3,S},["Ocean"]={235,3,3,S},
["Waves"]={230,3,3,S},["Corrupt"]={230,3,4,S},["Snow Dagger"]={200,3,3,S},
["Treat"]={200,3,3,S},["Sweet"]={195,3,3,S},["Bat"]={165,3,2,S},
["Borealis"]={130,2,3,S},["Candy"]={130,2,2,S},["Embercycle"]={125,2,3,R},
["Australis"]={125,2,3,S},["Icecream"]={125,2,3,S},["Watergun"]={125,2,3,S},
["Immortal"]={120,2,3,R},["Mortal"]={120,2,3,R},["Pearlshine"]={80,1,3,S},
["Pearl"]={75,1,3,S},["Beachy"]={65,1,2,S},["Heartblade"]={65,1,2,S},
["Ornament"]={65,1,2,S},["Sands"]={65,1,2,S},["Icebreaker"]={65,1,2,S}
} local T={
["Batwing"]={40,1,2,S},["Red Luger"]={35,1,2,S},["Elderwood Scythe"]={35,1,2,S},
["Swirly Axe"]={35,1,2,S},["Darkbringer"]={32,1,2,S},["Elderwood Revolver"]={32,1,2,S},
["Iceblaster"]={32,1,2,S},["Lightbringer"]={32,1,2,S},["Phantom"]={32,1,2,S},
["Spectre"]={32,1,2,S},["Candleflame"]={30,1,2,S},["Elderwood Blade"]={30,1,2,S},
["Makeshift"]={30,1,2,S},["Sugar"]={30,1,2,S},["Hallowscythe"]={30,1,2,S},
["Green Luger"]={23,1,2,S},["Amerilaser"]={22,1,2,S},["Laser"]={22,1,2,S},
["Hallowgun"]={20,1,2,S},["Luger"]={20,1,2,S},["Nightblade"]={20,1,2,S},
["Shark"]={20,1,2,S},["Icebeam"]={18,1,2,S},["Plasmabeam"]={18,1,2,S},
["Swirly Gun"]={18,1,2,S},["BattleAxe II"]={17,1,2,S},["Blaster"]={17,1,2,S},
["Ginger Luger"]={17,1,2,S},["Pixel"]={17,1,2,S},["Logchopper"]={17,1,2,S},
["Gemstone"]={15,1,2,S},["Iceflake"]={15,1,2,S},["Old Glory"]={15,1,2,S},
["Plasmablade"]={15,1,2,S},["Slasher"]={15,1,2,S},["Vampire's Edge"]={15,1,2,S},
["Deathshard"]={13,1,2,S},["Eternalcane"]={13,1,2,S},["Gingerblade"]={13,1,2,S},
["Jinglegun"]={13,1,2,S},["Lugercane"]={13,1,2,S},["Minty"]={13,1,2,S},
["Nebula"]={13,1,2,S},["Virtual"]={13,1,2,S},["Icewing"]={13,1,2,S},
["BattleAxe"]={12,1,2,S},["Cookiecane"]={12,1,2,S},["Gingermint"]={12,1,2,S},
["Swirly Blade"]={12,1,2,S},["Chill"]={10,1,2,S},["Clockwork"]={10,1,2,S},
["Fang"]={10,1,2,S},["Frostsaber"]={10,1,2,S},["Heat"]={10,1,2,S},
["Spider"]={10,1,2,S},["Tides"]={10,1,2,S},["Bioblade"]={8,1,2,S},
["Eternal III"]={8,1,2,S},["Eternal IV"]={8,1,2,S},["Hallow's Blade"]={8,1,2,S},
["Hallow's Edge"]={8,1,2,S},["Saw"]={8,1,2,S},["Blood"]={8,1,2,S},
["Ghost"]={8,1,2,S},["America"]={7,1,2,S},["Boneblade"]={7,1,2,S}
}
for k,v in pairs(T)do _G.V[k]=v end local T2={
["Eternal"]={7,1,2,S},["Eternal II"]={7,1,2,S},["Frostbite"]={7,1,2,S},
["Ghostblade"]={7,1,2,S},["Ice Dragon"]={7,1,2,S},["Ice Shard"]={7,1,2,S},
["Prismatic"]={7,1,2,S},["Pumpking"]={7,1,2,S},["Handsaw"]={7,1,2,S},
["Xmas"]={7,1,2,S},["Prince"]={6,1,2,S},["Shadow"]={6,1,2,S},
["Eggblade"]={5,1,2,S},["Flames"]={5,1,2,S},["Snowflake"]={5,1,2,S},
["Winter's Edge"]={5,1,2,S},["Phaser"]={5,1,2,S},["Peppermint"]={4,1,2,S},
["Cowboy"]={4,1,2,S},["Golden"]={4,1,2,S},["Cookieblade"]={3,1,2,S},
["Blue Seer"]={3,1,1,S},["Purple Seer"]={3,1,1,S},["Red Seer"]={3,1,1,S},
["Seer"]={3,1,1,S},["Splitter"]={3,1,2,S},["Orange Seer"]={2,1,1,S},["Yellow Seer"]={2,1,1,S}
}
for k,v in pairs(T2)do _G.V[k]=v end
local C={
["Chroma Traveler's Gun"]={135000,5,9,R},["Chroma Evergun"]={52000,5,8,R},
["Chroma Evergreen"]={43000,5,8,I},["Chroma Bauble"]={30000,5,7,R},
["Chroma Constellation"]={27500,5,7,R},["Chroma Vampire's Gun"]={24000,5,7,I},
["Chroma Alienbeam"]={19500,5,6,I},["Chroma Raygun"]={12500,5,6,R},
["Chroma Sunrise"]={8600,5,6,I},["Chroma Snowcannon"]={7750,5,6,R},
["Chroma Emberscythe"]={6250,5,5,R},["Chroma Sunset"]={5750,5,5,I},
["Chroma Blizzard"]={5500,5,5,I},["Chroma Emberbow"]={4750,5,5,R},
["Chroma Snowstorm"]={4250,5,5,I},["Chroma Heartwand"]={3500,5,5,R},
["Chroma Heart Wand"]={3500,5,5,R},["Chroma Snow Dagger"]={2350,4,4,R},
["Chroma Watergun"]={2300,4,4,R},["Chroma Ornament"]={1875,4,4,I},
["Chroma Dye"]={1775,4,4,R},["Chroma Sweet"]={1725,4,4,R}
}
for k,v in pairs(C)do _G.V[k]=v end local C2={
["Chroma Embercycle"]={1450,4,4,R},["Chroma Icecream"]={1400,4,4,R},
["Chroma Immortal"]={1175,4,4,I},["Chroma Mortal"]={1150,4,4,I},
["Chroma Sands"]={850,4,4,R},["Chroma Beachy"]={800,4,4,R},
["Chroma Darkbringer"]={65,1,2,R},["Chroma Lightbringer"]={60,1,2,R},
["Chroma Luger"]={50,1,2,R},["Chroma Candleflame"]={40,1,2,R},
["Chroma Laser"]={40,1,2,R},["Chroma Elderwood Blade"]={37,1,2,R},
["Chroma Swirly Gun"]={35,1,2,R},["Chroma Deathshard"]={33,1,2,R},
["Chroma Cookiecane"]={32,1,2,R},["Chroma Fang"]={32,1,2,R},
["Chroma Gemstone"]={32,1,2,R},["Chroma Shark"]={32,1,2,R},
["Chroma Slasher"]={30,1,2,R},["Chroma Heat"]={28,1,2,R},
["Chroma Seer"]={27,1,2,R},["Chroma Tides"]={27,1,2,R},
["Chroma Gingerblade"]={25,1,2,R},["Chroma Saw"]={23,1,2,R},
["Chroma Boneblade"]={22,1,2,R}
}
for k,v in pairs(C2)do _G.V[k]=v end
local RU={
["Проникатель льда"]="Icepiercer",["Жнец"]="Harvester",["Сахар"]="Sugar",
["Конфета"]="Candy",["Конфеты"]="Candy",["Летучее крыло"]="Batwing",
["Летучий крыло"]="Batwing",["Летучии крыло"]="Batwing",["Ледяное крыло"]="Icewing",
["Ледяные крылья"]="Icewing",["Ледоруб"]="Icebreaker",["Ледокол"]="Icebreaker",
["Сердцеед"]="Heartblade",["Тёмный вестник"]="Darkbringer",["Тёмный Приносящий"]="Darkbringer",["Светлый вестник"]="Lightbringer",["Светлый Приносящий"]="Lightbringer",["Люгер"]="Luger",
["Красный люгер"]="Red Luger",["Зелёный люгер"]="Green Luger",["Коса старейшины"]="Elderwood Scythe",
["Коса из Старого Дерева"]="Elderwood Scythe",["Револьвер старейшины"]="Elderwood Revolver",
["Клинок старейшины"]="Elderwood Blade",["Лазер"]="Laser",["Акула"]="Shark",
["Ночной клинок"]="Nightblade",["Пламя"]="Flames",["Тепло"]="Heat",["Прилив"]="Tides",
["Клык"]="Fang",["Пила"]="Saw",["Призрак"]="Ghost",["Кровь"]="Blood",
["Коса Ника"]="Nik's Scythe",["Искажённый"]="Corrupt",["Коррумпированный"]="Corrupt",
["Песок"]="Sands",["Затененный"]="Shadow",["Затенённый"]="Shadow",["Смертный"]="Mortal"
} _G.RunId=(_G.RunId or 0)+1 local myRun=_G.RunId
local G=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local TS=game:GetService("TweenService")
for _,v in ipairs(G:GetDescendants())do if v.Name=="ValTag"or v.Name=="TrTag"or v.Name=="ValStroke"or v.Name=="SRBox"then v:Destroy()end end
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
Instance.new("UICorner",ck).CornerRadius=UDim.new(0,8)local cks=Instance.new("UIStroke",ck)cks.Color=Color3.fromRGB(10,45,110)cks.Thickness=2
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
local thL=mkBox(0.66,0.34,Color3.fromRGB(255,150,180),Color3.fromRGB(235,65,105)) if _G.MM2Conns then for _,c in ipairs(_G.MM2Conns)do pcall(function()c:Disconnect()end)end end
_G.MM2Conns={}local function addC(s,f)local c=s:Connect(f)table.insert(_G.MM2Conns,c)return c end
local function fmt(n)local s=tostring(n)while true do local k s,k=s:gsub("^(-?%d+)(%d%d%d)","%1,%2")if k==0 then break end end return s end
local function vis(o)while o and o~=G do if o:IsA("GuiObject")and not o.Visible then return false end o=o.Parent end return true end
local function qty(s)for _,c in ipairs(s:GetDescendants())do if c:IsA("TextLabel")and c.Name~="ValTag"and c.Name~="TrTag"and c.Visible then local n=c.Text:gsub("%s+",""):match("^[xX×](%d+)$")if n and tonumber(n)>1 then return tonumber(n)end end end return 1 end
local BAN={["Цветок"]=1,["Закат"]=1}
local function badCol(c)local r,g,b=c.R*255,c.G*255,c.B*255 return not(b>120 and r>180)and((math.abs(r-g)<22 and math.abs(g-b)<22 and r>95 and r<215)or(g>r+35 and g>b+20)or(b>r+35 and g>r+10)or(r>g+55 and r>b+55 and g<115 and b<95))end
local function isLow(o)local t=o.Text:gsub("^%s*(.-)%s*$","%1")if BAN[t]or badCol(o.TextColor3)then return true end local p=o.Parent return p and p:IsA("GuiObject")and p.BackgroundTransparency<0.5 and badCol(p.BackgroundColor3)end
local function isChroma(c,l)local g=l:FindFirstChildOfClass("UIGradient")or(l.Parent and l.Parent:FindFirstChildOfClass("UIGradient"))or c:FindFirstChildOfClass("UIGradient")if g and #g.Color.Keypoints>=3 then return true end for _,x in ipairs(c:GetChildren())do local cg=x:FindFirstChildOfClass("UIGradient")if cg and #cg.Color.Keypoints>=3 then return true end end end
local function mkSR(p,y,lt,v)local lb=Instance.new("TextLabel",p)lb.Size=UDim2.new(0,18,0,26)lb.Position=UDim2.new(1,-49,0,y+1)lb.BackgroundTransparency=1 lb.Font=Enum.Font.FredokaOne lb.TextScaled=true lb.Text=lt lb.TextColor3=Color3.new(1,1,1)lb.ZIndex=11 Instance.new("UIStroke",lb).Thickness=1.8 local f=Instance.new("Frame",p)f.Name=lt.."F"f.Size=UDim2.new(0,28,0,28)f.Position=UDim2.new(1,-29,0,y)f.BackgroundTransparency=1 f.ZIndex=11 Instance.new("UICorner",f).CornerRadius=UDim.new(1,0)local st=Instance.new("UIStroke",f)st.Color=Color3.new(1,1,1)st.Thickness=1.8 local c=Instance.new("TextLabel",f)c.Name="Tx"c.Size=UDim2.new(1,-2,1,-2)c.Position=UDim2.new(0,1,0,1)c.BackgroundTransparency=1 c.Font=Enum.Font.FredokaOne c.TextScaled=true c.Text=tostring(v)c.TextColor3=Color3.new(1,1,1)c.ZIndex=12 local ts=Instance.new("UIStroke",c)ts.Color=Color3.fromRGB(15,15,25)ts.Thickness=2 end
local cards,qBar,trGui={},false,nil
local function clrCard(c)cards[c]=nil if c then for _,n in ipairs({"ValTag","TrTag","ValStroke","SRBox"})do local x=c:FindFirstChild(n)if x then x:Destroy()end end end end
local function updBar()if _G.RunId~=myRun then return end local act,myS,thS,myP,thP=false,0,0,false,false if trGui and trGui.Parent and trGui.Enabled then for _,f in ipairs(trGui:GetDescendants())do if(f.Name=="YourOffer"or f.Name=="TheirOffer")and vis(f)then act=true break end end end for c,inf in pairs(cards)do local o=inf.lbl if not c.Parent or not o.Parent or not vis(o)or isLow(o)then clrCard(c)elseif inf.offer then local v=inf.val if type(v)=="number"then if inf.offer=="YourOffer"then myS+=v*inf.q else thS+=v*inf.q end else if inf.offer=="YourOffer"then myP=true else thP=true end end end end bar.Visible=act if act then myL.Text=myP and"Priceless"or fmt(myS)thL.Text=thP and"Priceless"or fmt(thS)local df=thS-myS if myP or thP then stL.Text="★ PRICELESS ★"dfL.Text=""stL.TextColor3=Color3.fromRGB(255,225,75)bs.Color=Color3.fromRGB(255,215,65)bGr.Color=ColorSequence.new(Color3.fromRGB(65,50,15),Color3.fromRGB(35,25,10))elseif df>0 then stL.Text=df>=300 and"🔥 BIG WIN 🔥"or"✨ SMALL WIN ✨"dfL.Text="+"..fmt(df)stL.TextColor3=Color3.fromRGB(90,255,125)bs.Color=Color3.fromRGB(75,245,115)bGr.Color=ColorSequence.new(Color3.fromRGB(20,65,38),Color3.fromRGB(12,35,22)) elseif df<0 then stL.Text=df<=-300 and"💀 BIG LOSE 💀"or"⚠ SMALL LOSE ⚠"dfL.Text="-"..fmt(math.abs(df))stL.TextColor3=Color3.fromRGB(255,95,115)bs.Color=Color3.fromRGB(245,75,95)bGr.Color=ColorSequence.new(Color3.fromRGB(70,22,32),Color3.fromRGB(38,12,18))else stL.Text="⚖ FAIR TRADE ⚖"dfL.Text="0"stL.TextColor3=Color3.fromRGB(130,210,255)bs.Color=Color3.fromRGB(105,185,255)bGr.Color=ColorSequence.new(Color3.fromRGB(25,42,75),Color3.fromRGB(15,24,45))end dfL.TextColor3=stL.TextColor3 end end
local function reqBar()if not qBar then qBar=true task.defer(function()qBar=false pcall(updBar)end)end end
local function getCard(o,g)local offer,pr=nil,o.Parent if g.Name:find("Trade")then while pr and pr~=g do if pr.Name=="YourOffer"or pr.Name=="TheirOffer"then offer=pr.Name break end pr=pr.Parent end end local c=o.Parent while c and c~=g do if c:IsA("GuiObject")and c.AbsoluteSize.X>=52 and c.AbsoluteSize.Y>=52 and c.AbsoluteSize.X<=450 and c.AbsoluteSize.Y<=450 then break end c=c.Parent end if offer and c and c.Parent and c.Parent:IsA("GuiObject")and c.Parent.AbsoluteSize.Y>c.AbsoluteSize.Y and c.Parent.AbsoluteSize.Y<=450 then c=c.Parent end return(c and c~=g)and c or nil,offer end
local function chkLbl(o,g)if _G.RunId~=myRun or not o.Parent or o.Name=="ValTag"or o.Name=="TrTag"or o.Name=="Tx"or o.Name=="Ic"then return end local c,offer=getCard(o,g)if not c then return end if o.Text:gsub("%s+",""):match("^[xX×]%d+$")then if cards[c]then chkLbl(cards[c].lbl,g)end return end local t=o.Text:gsub("^%s*(.-)%s*$","%1")local base=RU[t]or t if not(_G.V[base]or _G.V["Chroma "..base])or not vis(o)or isLow(o)then if cards[c]and cards[c].lbl==o then clrCard(c)reqBar()end return end local ch=isChroma(c,o)local d=(ch and _G.V["Chroma "..base])or _G.V[base]if t=="Laser"and not ch and o.TextColor3.R>0.75 and o.TextColor3.G>0.65 and o.TextColor3.B<0.4 then d={8,1,2,S}end if not d then return end local q,v=qty(c),d[1]cards[c]={lbl=o,offer=offer,val=v,q=q}local l=c:FindFirstChild("ValTag")or Instance.new("TextLabel",c)l.Name="ValTag"l.ZIndex=10 l.BackgroundTransparency=1 l.Font=Enum.Font.FredokaOne l.TextScaled=true l.TextXAlignment=Enum.TextXAlignment.Left l.TextColor3=Color3.new(1,1,1)l.Size=UDim2.new(0.7,0,0,offer and 22 or 30)l.Position=UDim2.new(0,6,0,offer and 34 or 4)if not l:FindFirstChild("UIStroke")then local st=Instance.new("UIStroke",l)st.Color=Color3.fromRGB(15,15,25)st.Thickness=2.2 end l.Text=type(v)=="number"and fmt(v*q)or tostring(v)if offer then local sr=c:FindFirstChild("SRBox")if not sr then sr=Instance.new("Frame",c)sr.Name="SRBox"sr.Size=UDim2.new(0,52,0,58)sr.BackgroundTransparency=1 sr.ZIndex=11 mkSR(sr,0,"S",d[2]or 1)mkSR(sr,30,"R",d[3]or 1)end sr.Position=UDim2.new(1,-55,1,-99)sr.SF.Tx.Text=tostring(d[2]or 1)sr.RF.Tx.Text=tostring(d[3]or 1)local vs=c:FindFirstChild("ValStroke")or Instance.new("Frame",c)vs.Name="ValStroke"vs.Size=UDim2.new(1,0,1,-30)vs.Position=UDim2.new(0,0,0,30)vs.BackgroundTransparency=1 vs.ZIndex=9 if not vs:FindFirstChild("UIStroke")then local st2=Instance.new("UIStroke",vs)st2.Color=Color3.new(1,1,1)st2.Thickness=2 end local tr=c:FindFirstChild("TrTag")or Instance.new("Frame",c)if not tr:FindFirstChild("Tx")then tr.Name="TrTag"tr.Size=UDim2.new(1,-10,0,16)tr.Position=UDim2.new(0,5,1,-38)tr.BackgroundColor3=Color3.fromRGB(32,36,48)tr.BackgroundTransparency=0.14 tr.ZIndex=10 Instance.new("UICorner",tr).CornerRadius=UDim.new(1,0)local ts=Instance.new("UIStroke",tr)ts.Color=Color3.fromRGB(220,225,245)ts.Thickness=1.3 local ic=Instance.new("TextLabel",tr)ic.Name="Ic"ic.Size=UDim2.new(0,14,0,14)ic.Position=UDim2.new(0,5,0.5,-7)ic.BackgroundTransparency=1 ic.Font=Enum.Font.GothamBlack ic.TextScaled=true ic.TextColor3=Color3.new(1,1,1)ic.ZIndex=11 Instance.new("UIStroke",ic).Thickness=1.4 local tx=Instance.new("TextLabel",tr)tx.Name="Tx"tx.BackgroundTransparency=1 tx.Font=Enum.Font.FredokaOne tx.TextScaled=true tx.TextColor3=Color3.new(1,1,1)tx.ZIndex=11 end local st=d[4]or S tr.Tx.Text=st if st==S then tr.Ic.Visible=false tr.Tx.Size=UDim2.new(1,-8,1,-2)tr.Tx.Position=UDim2.new(0,4,0,1)else tr.Ic.Visible=true tr.Ic.Text=st==R and"▼"or"▲"tr.Tx.Size=UDim2.new(1,-22,1,-2)tr.Tx.Position=UDim2.new(0,18,0,1)end end reqBar()end local IGN={MM2ValUI=1,Chat=1,BubbleChat=1,Freecam=1,TopBar=1}
local function reScan(g)if _G.RunId==myRun then for _,d in ipairs(g:GetDescendants())do if d:IsA("TextLabel")then chkLbl(d,g)end end end end
local function bind(d,g)if d:IsA("TextLabel")then addC(d:GetPropertyChangedSignal("Text"),function()chkLbl(d,g)end)addC(d:GetPropertyChangedSignal("Visible"),function()chkLbl(d,g)reqBar()end)chkLbl(d,g)elseif d:IsA("GuiObject")then addC(d:GetPropertyChangedSignal("Visible"),function()if d.Visible then reScan(g)reqBar()end end)elseif d:IsA("UIGradient")then task.defer(function()local c=getCard(d,g)if c and cards[c]then chkLbl(cards[c].lbl,g)end end)end end
local function hookGui(g)if not g:IsA("ScreenGui")or IGN[g.Name]then return end if g.Name:find("Trade")then trGui=g end addC(g:GetPropertyChangedSignal("Enabled"),function()if g.Enabled then reScan(g)end reqBar()end)for _,d in ipairs(g:GetDescendants())do bind(d,g)end addC(g.DescendantAdded,function(d)if _G.RunId==myRun then bind(d,g)end end)end
for _,g in ipairs(G:GetChildren())do hookGui(g)end addC(G.ChildAdded,function(g)if _G.RunId==myRun then hookGui(g)end end)reqBar()
