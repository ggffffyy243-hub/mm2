local R,I,S="RECEDING","RISING","STABLE"
_G.V={
["Nik's Scythe"]={"Priceless",10,10,S},["Gingerscope"]={17000,6,4,I},["Traveler's Axe"]={6500,6,5,S},
["Traveler's Gun"]={4150,5,5,S},["Evergun"]={3600,6,4,I},["Evergreen"]={3000,6,4,S},
["Constellation"]={2600,5,4,S},["Celestial"]={2000,5,4,S},["Turkey"]={1950,5,4,S},
["Ginger Spray"]={1950,7,5,R},["Peppermint Mallet"]={1900,6,6,R},["Alienbeam"]={1875,5,4,S},
["Raygun"]={1850,5,3,S},["Vampire's Gun"]={1500,5,4,S},["Darkshot"]={1450,5,4,S},
["Darksword"]={1425,5,4,S},["Vampire's Axe"]={1200,5,4,S},["Blossom"]={1160,5,4,S},
["Sakura"]={1150,5,4,S},["Snowcannon"]={900,5,3,S},["Bauble"]={875,5,4,S},
["Sunrise"]={800,5,4,S},["Sunset"]={650,5,3,S},["Emberbow"]={525,5,3,R},
["Emberscythe"]={525,5,3,R},["Cookie Gun"]={500,5,4,I},["Soul"]={480,5,3,S},
["Spirit"]={470,5,3,S},["Rainbow Gun"]={405,4,3,S},["Flora"]={400,4,3,S},
["Rainbow"]={400,4,3,S},["Xenoknife"]={400,4,3,S},["Xenoshot"]={400,4,3,S},
["Lollipop"]={400,5,4,I},["Bloom"]={395,4,3,S},["Heartwand"]={340,4,3,S},
["Heart Wand"]={340,4,3,S},["Harvester"]={340,3,2,S},["Blizzard"]={250,3,3,S},
["Snowstorm"]={250,3,3,S},["Icepiercer"]={250,3,2,S},["Flowerwood Gun"]={240,3,3,S},
["Flowerwood"]={235,3,3,S},["Ocean"]={235,3,3,S},["Waves"]={230,3,3,S},
["Corrupt"]={230,3,4,S},["Snow Dagger"]={200,3,3,S},["Treat"]={200,3,3,S},
["Frosting"]={200,4,4,I},["Sweet"]={195,3,3,S},["Bat"]={165,3,2,S},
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
