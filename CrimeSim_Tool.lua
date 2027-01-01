--!nocheck
-- ============================================================
-- 犯罪模拟器 综合工具 v3（性能优化版）
-- 物品 ESP / NPC ESP / 载具 ESP / 保险柜 ESP
-- 瞬间互动 / 瞄准 / Bali UI（可隐藏 / 卸载）
-- ============================================================

if getgenv().CS_ESP_Stop then
	pcall(getgenv().CS_ESP_Stop)
end
if getgenv().CS_Tool_Stop then
	pcall(getgenv().CS_Tool_Stop)
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local IS_MOBILE = UIS.TouchEnabled and not UIS.KeyboardEnabled
local LocalPlayer = Players.LocalPlayer

local NAMES = {
	["$100 Gift Card"] = "100元礼品卡",
	["AC Gas Tank"] = "空调气罐",
	["Among the Sierra Nevada by Bierstadt"] = "比斯塔特《内华达山脉》",
	["Antique Coffee Grinder"] = "古董咖啡磨豆机",
	["Antique Copper Boiler"] = "古董铜锅炉",
	["Antique Radio"] = "古董收音机",
	["Antique Rifle"] = "古董步枪",
	["Antique Vase"] = "古董花瓶",
	["Arctic Orchid"] = "极地兰花",
	["Armored Truck Key"] = "装甲车钥匙",
	["Bag of Cash"] = "现金袋",
	["Banana Peel"] = "香蕉皮",
	["Banjo"] = "班卓琴",
	["Bank Money Bag"] = "银行钱袋",
	["Baseball Bat"] = "棒球棍",
	["Beef Jerky"] = "牛肉干",
	["Big Screen TV"] = "大屏电视",
	["Black Card"] = "黑卡",
	["Blowtorch"] = "喷灯",
	["Bolo Tie"] = "波洛领带",
	["Box of Fine Chocolates"] = "精致巧克力盒",
	["Briefcase of Cash"] = "现金公文包",
	["Bronze Bucking Bronco"] = "青铜烈马雕像",
	["Camera"] = "相机",
	["Car Engine"] = "汽车引擎",
	["Car Tire"] = "轮胎",
	["Card Swiper"] = "刷卡器",
	["Carton of Gum"] = "一盒口香糖",
	["Case of Soda"] = "一箱汽水",
	["Case of Watches"] = "手表盒",
	["Cash Box"] = "钱箱",
	["Cast Iron Skillet"] = "铸铁煎锅",
	["Chainsaw"] = "电锯",
	["Cold Key"] = "冰冷钥匙",
	["Cooler"] = "冷藏箱",
	["Copper Wire Spool"] = "铜线卷",
	["Cowboy Hat"] = "牛仔帽",
	["Crate of Electronics"] = "电子产品箱",
	["Crate of Hot Sauce"] = "辣酱箱",
	["Crowbar"] = "撬棍",
	["Crypto Hardware Wallet"] = "硬件钱包",
	["Crypto Miner"] = "矿机",
	["Crypto Wallet [Hacked]"] = "加密钱包[已破解]",
	["Crystal Award"] = "水晶奖杯",
	["Crystal Decanter"] = "水晶醒酒器",
	["Debit Card"] = "借记卡",
	["Desert Map"] = "沙漠地图",
	["Designer Shirt"] = "设计师衬衫",
	["Desktop Computer"] = "台式电脑",
	["Diamond Necklace"] = "钻石项链",
	["Diamond Ring"] = "钻戒",
	["Diamond Tiara"] = "钻石头冠",
	["Dirt Bike"] = "越野摩托",
	["Drone"] = "无人机",
	["Employee Badge"] = "员工徽章",
	["Engraved Gold Revolver"] = "雕花金左轮",
	["Evidence Bag"] = "证物袋",
	["Evidence Bag: Diamonds"] = "证物袋：钻石",
	["Fire Axe"] = "消防斧",
	["Frozen Star"] = "冰冻之星",
	["Game Console"] = "游戏主机",
	["Gaming PC"] = "游戏电脑",
	["Gold Bars"] = "金条",
	["Gold Card"] = "金卡",
	["Gold Chain"] = "金链",
	["Gold Coins"] = "金币",
	["Gold Fountain Pen"] = "金钢笔",
	["Gold Nugget"] = "金块",
	["Gold Pan"] = "淘金盆",
	["Gold Pocket Watch"] = "金怀表",
	["Golden Sleigh Bell"] = "金雪橇铃",
	["Guard"] = "守卫",
	["Guitar"] = "吉他",
	["Hair Dryer"] = "吹风机",
	["Harmonica"] = "口琴",
	["Helicopter"] = "直升机",
	["Horse Thieves"] = "《盗马贼》",
	["Ice Core Sample"] = "冰芯样本",
	["Isotope Canister"] = "同位素罐",
	["Jade Dragon"] = "玉龙",
	["Jar of Coins"] = "一罐硬币",
	["Jewelled Imperial Egg"] = "珠宝彩蛋",
	["Jewelry Box"] = "首饰盒",
	["Jug of Sweet Tea"] = "一壶甜茶",
	["Land Deed"] = "地契",
	["Laptop"] = "笔记本电脑",
	["Lasso"] = "套索",
	["Leather Saddle"] = "皮马鞍",
	["Longhorn Skull"] = "长角牛头骨",
	["Lottery Tickets"] = "彩票",
	["Luxury Watch"] = "豪华手表",
	["Manager's Keycard"] = "经理门禁卡",
	["Master Key Card"] = "万能门禁卡",
	["Med Kit"] = "医疗包",
	["Merger Files"] = "并购文件",
	["Meteorite Fragment"] = "陨石碎片",
	["Motor Oil"] = "机油",
	["North Pole Compass"] = "北极指南针",
	["Officer"] = "警察",
	["Oil Lantern"] = "油灯",
	["Old TV"] = "老式电视",
	["Painting"] = "画作",
	["Persian Rug"] = "波斯地毯",
	["Phone"] = "手机",
	["Platinum Card"] = "白金卡",
	["Police Radio"] = "警用对讲机",
	["PoliceCar"] = "警车",
	["Pouch of Gold Dust"] = "金粉袋",
	["Power Drill"] = "电钻",
	["Pueblo Pottery"] = "普韦布洛陶器",
	["Remote Hacking Tool"] = "远程黑客工具",
	["Resident"] = "居民",
	["Riot Shield"] = "防暴盾",
	["Safe"] = "保险柜",
	["Seized Cash"] = "没收现金",
	["Server Blade"] = "服务器刀片",
	["Sheriff's Badge"] = "警长徽章",
	["Signal Jammer"] = "信号干扰器",
	["Silver Belt Buckle"] = "银皮带扣",
	["Silver Candlesticks"] = "银烛台",
	["Silver Card"] = "银卡",
	["Silver Hand Mirror"] = "银手镜",
	["Silver Ingot"] = "银锭",
	["Silver Spurs"] = "银马刺",
	["Silverware Set"] = "银餐具套装",
	["Smart Watch"] = "智能手表",
	["Snakeskin Boots"] = "蛇皮靴",
	["Specimen Jar"] = "标本罐",
	["Stack of Cash"] = "一沓现金",
	["Stack of Gold Ingots"] = "一叠金锭",
	["Stock Certificates"] = "股票证书",
	["Stone"] = "石头",
	["Straight Razor"] = "直剃刀",
	["Tablet"] = "平板电脑",
	["Taser"] = "泰瑟枪",
	["The Midtown Diamond"] = "中城钻石",
	["The Starry Night (original)"] = "星空（原作）",
	["Thermal Camera"] = "热成像相机",
	["Toolbox"] = "工具箱",
	["Truck"] = "卡车",
	["Turquoise Necklace"] = "绿松石项链",
	["Turquoise Ring"] = "绿松石戒指",
	["Typewriter"] = "打字机",
	["Vault"] = "金库",
	["Vault Code"] = "金库密码",
	["Wagon Wheel"] = "马车轮",
	["Wallet"] = "钱包",
	["Water Lilies by Monet"] = "莫奈《睡莲》",
	["AK-47"] = "AK-47",
	["Boombox"] = "手提音响",
	["Duffle Bag"] = "行李袋",
	["Sample Case"] = "样本箱",
	["Gold Card [Card Locked]"] = "金卡（已锁）",
	["Platinum Card [Card Locked]"] = "白金卡（已锁）",
	["Helicopter Keys"] = "直升机钥匙",
	["Helicopter Key"] = "直升机钥匙",
	["Rusty's Journal"] = "生锈之人的日记",
	["Rusty's Diary"] = "生锈之人的日记",
	["Bank Blueprints"] = "银行蓝图",
	["Bank Blueprint"] = "银行蓝图",
	["Bank Vault"] = "银行金库",
	["Workshop Key"] = "工作坊钥匙",
	["Snow Globe"] = "雪景球",
	["Mall Key"] = "购物中心钥匙",
	["Mall Keys"] = "购物中心钥匙",
	["Shopping Mall Key"] = "购物中心钥匙",
	["Shopping Centre Key"] = "购物中心钥匙",
	["Shop Key"] = "购物中心钥匙",
}

local S = {
	itemESP = true,
	npcESP = false,
	vehESP = false,
	safeESP = false,
	instant = false,
	maxDist = 500,
	aimCamera = false,
	bulletTrace = false,
	wallbang = false,
	aimFov = 1000,
	aimDist = 2000,
	infJump = false,
	playerESP = false,
	highValue = false,
	minValue = 600,
	godView = false,
	noFall = false,
	showName = true,
	showDist = true,
	showValue = true,
	specialOnly = false,
	espStyle = "轮廓",
}
if getgenv then
	getgenv().CS_Tool_State = S
end

local MAX_ESP = 100

-- 物品价值档次（颜色可改）
local TIER_MIN = { 0, 300, 1000, 3000, 10000 }
local TIER_KEYS = { "t1", "t2", "t3", "t4", "t5" }
local COLORS = {
	t1 = Color3.fromRGB(200, 200, 200),
	t2 = Color3.fromRGB(80, 255, 120),
	t3 = Color3.fromRGB(120, 200, 255),
	t4 = Color3.fromRGB(190, 120, 255),
	t5 = Color3.fromRGB(255, 200, 60),
	npcThreat = Color3.fromRGB(255, 60, 60),
	npcSafe = Color3.fromRGB(255, 255, 255),
	friend = Color3.fromRGB(80, 255, 120),
	playerOther = Color3.fromRGB(255, 90, 90),
}
if getgenv then
	getgenv().CS_Tool_Colors = COLORS
end

local function itemColor(value)
	local c = COLORS.t1
	for i = 1, #TIER_MIN do
		if value >= TIER_MIN[i] then
			c = COLORS[TIER_KEYS[i]]
		end
	end
	return c
end

-- 特殊物品 / 关键道具（Value 很低但实际很值钱，过滤时一律保留）
local SPECIAL_NAMES = {
	["Black Card"] = true, ["Gold Card"] = true, ["Platinum Card"] = true,
	["Silver Card"] = true, ["Wallet"] = true, ["Crypto Miner"] = true,
	["Crypto Hardware Wallet"] = true, ["Crypto Wallet [Hacked]"] = true,
	["Cold Key"] = true, ["Frozen Star"] = true, ["Golden Sleigh Bell"] = true,
	["North Pole Compass"] = true, ["Diamond Necklace"] = true, ["Diamond Tiara"] = true,
	["Jewelled Imperial Egg"] = true, ["The Midtown Diamond"] = true,
	["Gold Fountain Pen"] = true, ["Gold Pocket Watch"] = true,
}
local KEY_NAMES = {
	["Desert Map"] = true, ["Vault Code"] = true, ["Manager's Keycard"] = true,
	["Master Key Card"] = true, ["Armored Truck Key"] = true,
	["Helicopter Keys"] = true, ["Helicopter Key"] = true,
	["Rusty's Journal"] = true, ["Rusty's Diary"] = true,
	["Bank Blueprints"] = true, ["Bank Blueprint"] = true, ["Bank Vault"] = true,
	["Workshop Key"] = true, ["Snow Globe"] = true,
	["Mall Key"] = true, ["Mall Keys"] = true, ["Shopping Mall Key"] = true,
	["Shopping Centre Key"] = true, ["Shop Key"] = true,
}

local function isSpecialItem(disp, kind)
	disp = tostring(disp or "")
	if SPECIAL_NAMES[disp] or KEY_NAMES[disp] then
		return true
	end
	kind = tostring(kind or "")
	if kind:find("Key") or kind:find("Map") or kind:find("Code") or kind:find("Heist")
		or kind:find("Blueprint") or kind:find("Journal") or kind:find("Vault") then
		return true
	end
	return false
end

local okG, gh = pcall(function()
	return gethui and gethui() or nil
end)
local GUI = (okG and gh) or game:GetService("CoreGui")

-- 清理上一次脚本遗留的高亮
pcall(function()
	for _, d in ipairs(GUI:GetDescendants()) do
		if d.Name == "CS_HL" or d.Name == "CS_BB" or d.Name == "CS_FRAME" then
			pcall(function()
				d:Destroy()
			end)
		end
	end
end)

local overlay = Instance.new("ScreenGui")
overlay.Name = "CS_ESP_Overlay"
overlay.ResetOnSpawn = false
overlay.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
overlay.IgnoreGuiInset = true
overlay.DisplayOrder = 999
overlay.Parent = GUI

-- ---------- 颜色 ----------
local kindColor = {}
local function colorFor(kind)
	kind = tostring(kind)
	local c = kindColor[kind]
	if c then
		return c
	end
	local h = 0
	for i = 1, #kind do
		h = (h * 33 + string.byte(kind, i)) % 360
	end
	c = Color3.fromHSV(h / 360, 0.8, 1)
	kindColor[kind] = c
	return c
end

-- ---------- 目标 ----------
local function getPos(inst)
	local ok, cf = pcall(function()
		return inst:GetPivot()
	end)
	if ok and cf then
		return cf.Position
	end
	return nil
end

local function itemTitle(m)
	local disp = m:GetAttribute("DisplayName")
	if not disp or disp == "" then
		disp = m:GetAttribute("Kind") or m.Name
	end
	local cn = NAMES[disp] or disp
	return tostring(cn), disp
end

local function isVehicleName(n)
	return n == "Truck" or n == "Helicopter" or n == "Boat" or n == "Bike"
		or n:match("Car$") ~= nil or n:match("Helicopter") ~= nil or n:match("Bike$") ~= nil
		or n:match("Boat$") ~= nil or n:match("Van$") ~= nil or n:match("SUV$") ~= nil
end

local function isSafeName(n)
	return n == "Safe" or n == "Vault" or n == "VaultFloor"
end

-- 载具 / 保险柜集合（只在启动时扫一遍 + DescendantAdded 增量）
local vehSet, safeSet = {}, {}
local scanning = false

local function addToSets(d)
	if d:IsA("Model") then
		if isVehicleName(d.Name) then
			vehSet[d] = true
		end
		if isSafeName(d.Name) then
			safeSet[d] = true
		end
	end
end

local function scanVehSafe()
	if scanning then
		return
	end
	scanning = true
	task.spawn(function()
		for _, top in ipairs(workspace:GetChildren()) do
			pcall(function()
				for _, d in ipairs(top:GetDescendants()) do
					if d:IsA("Model") then
						if isVehicleName(d.Name) then
							vehSet[d] = true
						end
						if isSafeName(d.Name) then
							safeSet[d] = true
						end
					end
				end
			end)
			task.wait(0.05)
		end
		scanning = false
	end)
end

-- ---------- 无限跳 ----------
local function doInfJump()
	local ch = LocalPlayer.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	if hum then
		hum:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end

-- ---------- 瞄准目标 ----------
local aimRoots = { "Guards", "Police", "Npcs" }

local function getAimTargets()
	local list = {}
	for _, rootName in ipairs(aimRoots) do
		local root = workspace:FindFirstChild(rootName)
		if root then
			for _, m in ipairs(root:GetChildren()) do
				if m:IsA("Model") then
					list[#list + 1] = m
				end
			end
		end
	end
	return list
end

local friendCache = {}

local function isFriend(plr)
	local key = plr.UserId
	if friendCache[key] ~= nil then
		return friendCache[key]
	end
	local ok, v = pcall(function()
		return LocalPlayer:IsFriendsWith(key)
	end)
	local res = ok and v == true
	friendCache[key] = res
	return res
end

local function aimPriority(m)
	local ok, attrs = pcall(function()
		return m:GetAttributes()
	end)
	attrs = attrs or {}
	local name = m.Name
	local st = tostring(attrs.State or ""):lower()
	local outfit = tostring(attrs.Outfit or ""):lower()
	local lname = name:lower()

	if outfit:find("swat") or outfit:find("tactical") or outfit:find("riot") or lname:find("swat") then
		return 1
	end
	if name == "Officer" or name == "Guard" then
		if st:find("chase") or st:find("alert") or st:find("combat") or st:find("attack")
			or st:find("seek") or st:find("search") or st:find("pursu") then
			return 1
		end
		if st:find("call") or st:find("backup") or st:find("radio") or st:find("support") then
			return 2
		end
		return 3
	end
	if name == "Resident" then
		if st:find("call") or st:find("alert") or st:find("panic") or st:find("report") then
			return 4
		end
	end
	return 5
end

local losParams = RaycastParams.new()
losParams.FilterType = Enum.RaycastFilterType.Exclude

local function hasLOS(origin, head)
	losParams.FilterDescendantsInstances = { LocalPlayer.Character }
	local res = workspace:Raycast(origin, head.Position - origin, losParams)
	if not res then
		return true
	end
	local hitModel = res.Instance:FindFirstAncestorOfClass("Model")
	return res.Instance == head or (hitModel ~= nil and hitModel == head.Parent)
end

local function pickAimTarget(maxDist, fovPx)
	local cam = workspace.CurrentCamera
	if not cam then
		return nil
	end
	local cpos = cam.CFrame.Position
	local vp = cam.ViewportSize
	local center = Vector2.new(vp.X / 2, vp.Y / 2)
	local best, bestScore, bestPri = nil, math.huge, math.huge

	for _, m in ipairs(getAimTargets()) do
		local head = m:FindFirstChild("Head")
		local hum = m:FindFirstChildOfClass("Humanoid")
		if head and head:IsA("BasePart") and (not hum or hum.Health > 0) then
			local pos = head.Position
			local d = (pos - cpos).Magnitude
			if d <= (maxDist or 2000) then
				local sp, onScreen = cam:WorldToViewportPoint(pos)
				if onScreen then
					local sc = (Vector2.new(sp.X, sp.Y) - center).Magnitude
					if sc <= (fovPx or 400) then
						local pri = aimPriority(m)
						if pri < bestPri or (pri == bestPri and sc < bestScore) then
							best, bestScore, bestPri = m, sc, pri
						end
					end
				end
			end
		end
	end
	return best
end

local gunHooked = false
local oldNamecall = nil
local myNamecall = nil

local function hookGunFire()
	if gunHooked then
		return
	end
	if type(newcclosure) ~= "function" or type(setreadonly) ~= "function" then
		return
	end
	local mt = nil
	if type(getrawmetatable) == "function" then
		mt = getrawmetatable(game)
	end
	if type(mt) ~= "table" or type(mt.__namecall) ~= "function" then
		return
	end

	oldNamecall = mt.__namecall
	setreadonly(mt, false)
	local ok = pcall(function()
		myNamecall = newcclosure(function(self, ...)
			if getnamecallmethod() == "FireServer" and (S.bulletTrace or S.wallbang) then
				local okName, name = pcall(function()
					return self.Name
				end)
				if okName and name == "GunFire" then
					local a = table.pack(...)
					local target = pickAimTarget(S.aimDist or 2000, S.aimFov or 1000)
					local head = target and target:FindFirstChild("Head")
					if head then
						local origin = a[2]
						if typeof(origin) ~= "Vector3" then
							origin = workspace.CurrentCamera.CFrame.Position
						end

						if not S.wallbang and not hasLOS(origin, head) then
							return oldNamecall(self, ...)
						end

						if S.wallbang then
							local away = origin - head.Position
							if away.Magnitude < 0.01 then
								away = Vector3.new(0, 0, 1)
							end
							origin = head.Position + away.Unit * 5
							a[2] = origin
						end

						local dir = head.Position - origin
						if dir.Magnitude > 0 then
							a[1] = dir.Unit
						end

						a[3] = head
						a[4] = head.Position
						if getgenv then
							getgenv().CS_LastAim = { head = head, pos = head.Position }
						end
						return oldNamecall(self, table.unpack(a, 1, a.n))
					end
				end
			end
			return oldNamecall(self, ...)
		end)
		mt.__namecall = myNamecall
	end)
	setreadonly(mt, true)
	if ok then
		gunHooked = true
	end
end

-- ---------- ESP 对象 ----------
local entries = {}

local function createEntry(c)
	local inst = c.inst

	local okB, cf, size = pcall(function()
		return inst:GetBoundingBox()
	end)
	if not okB or not size then
		return nil
	end

	local bb = Instance.new("BillboardGui")
	bb.Name = "CS_BB"
	bb.Size = UDim2.new(0, 190, 0, 34)
	bb.StudsOffset = Vector3.new(0, 2.5, 0)
	bb.AlwaysOnTop = true
	bb.MaxDistance = S.maxDist
	bb.Adornee = inst
	bb.Parent = inst

	local lbl = Instance.new("TextLabel")
	lbl.Name = "Label"
	lbl.Size = UDim2.new(1, 0, 1, 0)
	lbl.BackgroundTransparency = 1
	lbl.TextColor3 = c.color
	lbl.TextStrokeTransparency = 0.2
	lbl.TextSize = 14
	lbl.Font = Enum.Font.GothamBold
	lbl.TextXAlignment = Enum.TextXAlignment.Center
	lbl.Text = c.title
	lbl.Parent = bb

	local e = { box = nil, cf = cf, size = size, bb = bb, label = lbl, cat = c.cat, title = c.title, color = c.color }
	entries[inst] = e
	return e
end

local function removeEntry(inst)
	local e = entries[inst]
	if not e then
		return
	end
	entries[inst] = nil
	pcall(function()
		if e.box then
			e.box:Destroy()
		end
	end)
	pcall(function()
		if e.bb then
			e.bb:Destroy()
		end
	end)
end

-- ---------- 刷新 ----------
local function addCands(cands, cat, list, colorFn, titleFn)
	for _, inst in ipairs(list) do
		local ok, pos = pcall(getPos, inst)
		if pos and inst.Parent then
			cands[#cands + 1] = { inst = inst, cat = cat, pos = pos }
		end
	end
end

local cam
local hlPool = {}
local hlSlots = 31

local function ensureHlPool()
	for i = #hlPool + 1, hlSlots do
		local h = Instance.new("Highlight")
		h.Name = "CS_HL"
		h.FillTransparency = 1
		h.OutlineTransparency = 0
		h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		h.Enabled = false
		h.Parent = GUI
		hlPool[i] = h
	end
end

local lootCache = {}
local lootCacheTime = 0

local function getLootList(loot)
	local now = os.clock()
	if now - lootCacheTime > 2 then
		lootCacheTime = now
		lootCache = loot:GetChildren()
	end
	return lootCache
end

local function labelText(c)
	local parts = {}
	if S.showName and c.title then
		parts[#parts + 1] = c.title
	end
	if S.showValue and c.value then
		parts[#parts + 1] = "$" .. tostring(c.value)
	end
	if S.showDist then
		parts[#parts + 1] = string.format("%dm", math.floor(c.d))
	end
	return table.concat(parts, "  ")
end

local function refresh()
	cam = workspace.CurrentCamera
	if not cam then
		return
	end
	local cpos = cam.CFrame.Position
	local cands = {}

	if S.itemESP then
		local loot = workspace:FindFirstChild("Loot")
		if loot then
			for _, inst in ipairs(getLootList(loot)) do
				if inst.Parent and inst:IsA("Model") then
					local pos = getPos(inst)
					if pos then
						local d = (pos - cpos).Magnitude
						if d <= S.maxDist then
							local value = tonumber(inst:GetAttribute("Value")) or 0
							local title, disp = itemTitle(inst)
							local special = isSpecialItem(disp, inst:GetAttribute("Kind") or inst.Name)
							local okV = true
							if S.specialOnly then
								okV = special
							elseif S.highValue and value < (S.minValue or 600) and not special then
								okV = false
							end
							if okV then
								cands[#cands + 1] = {
									inst = inst, cat = "item", d = d, title = title,
									value = value, color = itemColor(value),
								}
							end
						end
					end
				end
			end
		end
	end

	if S.playerESP then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and plr.Character then
				local m = plr.Character
				local pos = getPos(m)
				if pos then
					local fr = isFriend(plr)
					local d = (pos - cpos).Magnitude
					if fr or d <= S.maxDist then
						local title = (fr and "★ " or "") .. plr.DisplayName .. (fr and " (好友)" or "")
						cands[#cands + 1] = {
							inst = m, cat = "player", d = d, pri = fr and 0 or 1,
							title = title,
							color = fr and COLORS.friend or COLORS.playerOther,
						}
					end
				end
			end
		end
	end

	if S.npcESP then
		for _, rootName in ipairs({ "Npcs", "Guards", "Police" }) do
			local root = workspace:FindFirstChild(rootName)
			if root then
				for _, inst in ipairs(root:GetChildren()) do
					if inst:IsA("Model") then
						local pos = getPos(inst)
						if pos then
							local d = (pos - cpos).Magnitude
							if d <= S.maxDist then
								local threat = aimPriority(inst) <= 3
								cands[#cands + 1] = {
									inst = inst, cat = "npc", d = d,
									title = NAMES[inst.Name] or inst.Name,
									color = threat and COLORS.npcThreat or COLORS.npcSafe,
								}
							end
						end
					end
				end
			end
		end
	end

	if S.vehESP then
		for inst in pairs(vehSet) do
			if inst.Parent then
				local pos = getPos(inst)
				if pos then
					local d = (pos - cpos).Magnitude
					if d <= S.maxDist then
						cands[#cands + 1] = {
							inst = inst, cat = "veh", d = d,
							title = NAMES[inst.Name] or inst.Name,
							color = Color3.fromRGB(0, 200, 255),
						}
					end
				end
			else
				vehSet[inst] = nil
			end
		end
	end

	if S.safeESP then
		for inst in pairs(safeSet) do
			if inst.Parent then
				local pos = getPos(inst)
				if pos then
					local d = (pos - cpos).Magnitude
					if d <= S.maxDist then
						cands[#cands + 1] = {
							inst = inst, cat = "safe", d = d,
							title = "保险柜",
							color = Color3.fromRGB(80, 255, 120),
						}
					end
				end
			else
				safeSet[inst] = nil
			end
		end
	end

	table.sort(cands, function(a, b)
		local pa = a.pri or 2
		local pb = b.pri or 2
		if pa ~= pb then
			return pa < pb
		end
		return a.d < b.d
	end)

	local wanted = {}
	local limit = math.min(#cands, MAX_ESP)

	for i = 1, limit do
		local c = cands[i]
		wanted[c.inst] = true
		local e = entries[c.inst]
		if e then
			e.label.Text = labelText(c)
			e.bb.MaxDistance = S.maxDist
			local okB, bcf, bsz = pcall(function()
				return c.inst:GetBoundingBox()
			end)
			if okB then
				e.cf = bcf
				e.size = bsz
			end
		else
			local ne = createEntry(c)
			if ne then
				ne.label.Text = labelText(c)
				local okB, bcf, bsz = pcall(function()
					return c.inst:GetBoundingBox()
				end)
				if okB then
					ne.cf = bcf
					ne.size = bsz
				end
			end
		end
	end

	for inst in pairs(entries) do
		if not wanted[inst] then
			removeEntry(inst)
		end
	end

	-- 31 个高亮槽位：按排序（好友优先）取前面 31 个
	ensureHlPool()
	local used = 0
	for i = 1, limit do
		if used >= hlSlots then
			break
		end
		local c = cands[i]
		local e = entries[c.inst]
		if e then
			used = used + 1
			local h = hlPool[used]
			h.Adornee = c.inst
			h.FillColor = c.color
			h.OutlineColor = c.color
			h.FillTransparency = (S.espStyle == "高亮") and 0.55 or 1
			h.Enabled = true
		end
	end
	for i = used + 1, hlSlots do
		hlPool[i].Enabled = false
	end
end

-- ---------- 瞬间互动 ----------
local promptHold = getgenv().CS_PromptHoldSaved
if type(promptHold) ~= "table" then
	promptHold = setmetatable({}, { __mode = "k" })
	getgenv().CS_PromptHoldSaved = promptHold
end
local promptWatch = {}

local function applyInstantPrompts(on)
	if on then
		promptWatch = {}
		for _, d in ipairs(workspace:GetDescendants()) do
			if d:IsA("ProximityPrompt") then
				if promptHold[d] == nil and d.HoldDuration ~= 0 then
					promptHold[d] = d.HoldDuration
				end
				d.HoldDuration = 0
				promptWatch[#promptWatch + 1] = d
			end
		end
	else
		for pr, v in pairs(promptHold) do
			if pr.Parent then
				pcall(function()
					pr.HoldDuration = v
				end)
			end
		end
		promptHold = {}
		promptWatch = {}
	end
end

local promptFiredAt = setmetatable({}, { __mode = "k" })

-- 游戏脚本会不断把 HoldDuration 改回去（例如撬锁 2.5 秒），这里周期性地重新压成 0
local function refreshInstantPrompts()
	if not S.instant then
		return
	end
	local now = os.clock()
	local ch = LocalPlayer.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	local pos = hrp and hrp.Position

	local canFire = type(fireproximityprompt) == "function" and pos ~= nil

	for i = #promptWatch, 1, -1 do
		local pr = promptWatch[i]
		if pr.Parent then
			if pr.HoldDuration ~= 0 then
				if promptHold[pr] == nil then
					promptHold[pr] = pr.HoldDuration
				end
				pr.HoldDuration = 0
			end

			-- 对身边可用的 prompt 直接触发（解决“按了没效果”的交互，比如抢车）
			if canFire and pr.Enabled then
				local base = pr.Parent
				if base and not base:IsA("BasePart") then
					base = base:FindFirstChildWhichIsA("BasePart", true)
				end
				if base and (base.Position - pos).Magnitude <= 11 then
					local last = promptFiredAt[pr]
					if not last or now - last > 0.7 then
						promptFiredAt[pr] = now
						pcall(fireproximityprompt, pr)
					end
				end
			end
		else
			table.remove(promptWatch, i)
		end
	end
end

-- ---------- 循环 ----------
local conns = {}
local nextFast, nextInst = 0, 0

conns[#conns + 1] = RunService.Heartbeat:Connect(function()
	local now = os.clock()
	if now >= nextFast then
		nextFast = now + (IS_MOBILE and 0.8 or 0.5)
		pcall(refresh)
	end
	if S.instant and now >= nextInst then
		nextInst = now + 0.15
		pcall(refreshInstantPrompts)
	end
end)


local godFreezeCF = nil
local touchDelta = Vector2.zero
local godYaw, godPitch = nil, nil
local godActive = false
local godPrevCamType = nil
local godPrevMouse = nil

conns[#conns + 1] = RunService.RenderStepped:Connect(function(dt)
	if S.godView then
		pcall(function()
			local c = workspace.CurrentCamera
			if not godActive then
				godActive = true
				godPrevCamType = c.CameraType
				godPrevMouse = UIS.MouseBehavior
			end
			c.CameraType = Enum.CameraType.Scriptable

			-- 冻结角色：上帝视角时人物不能动
			local ch = LocalPlayer.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if hrp then
				if not godFreezeCF then
					godFreezeCF = hrp.CFrame
				end
				hrp.CFrame = godFreezeCF
				local hum = ch:FindFirstChildOfClass("Humanoid")
				if hum then
					hum.WalkSpeed = 0
				end
			end

			-- 鼠标转向（锁鼠标中心）
			if godYaw == nil then
				local rx, ry = c.CFrame:ToOrientation()
				godPitch, godYaw = rx, ry
				if not IS_MOBILE then
					pcall(function()
						UIS.MouseBehavior = Enum.MouseBehavior.LockCenter
					end)
				end
			end

			local md = UIS:GetMouseDelta()
			if IS_MOBILE then
				md = touchDelta
				touchDelta = Vector2.zero
			end
			godYaw = godYaw - md.X * 0.004
			godPitch = math.clamp(godPitch - md.Y * 0.004, -1.5, 1.5)
			c.CFrame = CFrame.new(c.CFrame.Position) * CFrame.fromOrientation(godPitch, godYaw, 0)

			local mv = Vector3.new(0, 0, 0)
			for _, k in ipairs(UIS:GetKeysPressed()) do
				local kc = k.KeyCode
				if kc == Enum.KeyCode.W then
					mv = mv + c.CFrame.LookVector
				elseif kc == Enum.KeyCode.S then
					mv = mv - c.CFrame.LookVector
				elseif kc == Enum.KeyCode.A then
					mv = mv - c.CFrame.RightVector
				elseif kc == Enum.KeyCode.D then
					mv = mv + c.CFrame.RightVector
				elseif kc == Enum.KeyCode.Space then
					mv = mv + Vector3.new(0, 1, 0)
				elseif kc == Enum.KeyCode.LeftControl or kc == Enum.KeyCode.LeftShift then
					mv = mv - Vector3.new(0, 1, 0)
				end
			end
			if mv.Magnitude > 0 then
				c.CFrame = c.CFrame + mv * (60 * dt)
			end
		end)
	else
		if godActive then
			godActive = false
			godFreezeCF = nil
			godYaw, godPitch = nil, nil
			pcall(function()
				local c = workspace.CurrentCamera
				if c and c.CameraType == Enum.CameraType.Scriptable then
					c.CameraType = Enum.CameraType.Custom
				end
				UIS.MouseBehavior = godPrevMouse or Enum.MouseBehavior.Default
			end)
			godPrevCamType, godPrevMouse = nil, nil
		end
	end
	if S.aimCamera then
		pcall(function()
			local cam = workspace.CurrentCamera
			local target = pickAimTarget(S.aimDist or 2000, (S.aimFov or 1000) * 0.3)
			local head = target and target:FindFirstChild("Head")
			if cam and head and head:IsA("BasePart") then
				cam.CFrame = CFrame.lookAt(cam.CFrame.Position, head.Position)
			end
		end)
	end
end)

conns[#conns + 1] = UIS.JumpRequest:Connect(function()
	if S.infJump then
		pcall(doInfJump)
	end
end)

conns[#conns + 1] = workspace.DescendantAdded:Connect(function(d)
	pcall(addToSets, d)
	if S.instant and d:IsA("ProximityPrompt") then
		if promptHold[d] == nil then
			promptHold[d] = d.HoldDuration
		end
		d.HoldDuration = 0
		promptWatch[#promptWatch + 1] = d
	end
end)

pcall(scanVehSafe)
pcall(hookGunFire)

-- ---------- UI (Bali) ----------
local Bali
do
	local ok, res = pcall(function()
		return loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/bali-ui/master/dist/Bali.lua"))()
	end)
	if ok and type(res) == "table" then
		Bali = res
	end
end

if not Bali then
	warn("[CS_Tool] Bali library failed to load")
	getgenv().CS_Tool_Stop = function()
		for _, c in ipairs(conns) do
			pcall(function()
				c:Disconnect()
			end)
		end
		for inst in pairs(entries) do
			removeEntry(inst)
		end
		getgenv().CS_Tool_Stop = nil
	end
	return
end

if getgenv then
	getgenv().CS_Tool_Lib = Bali
end

local win = Bali:CreateWindow({
	Title = "犯罪模拟器",
	Subtitle = "v" .. tostring(Bali.Version),
	Icon = "bali-logo",
	ShowUser = true,
	Size = UDim2.fromOffset(860, 570),
	ToggleKey = Enum.KeyCode.RightShift,
	Watermark = {
		Enabled = true,
		Title = "犯罪模拟器",
		Text = "ESP 工具",
	},
	KeybindList = { Enabled = true, Mode = "ActiveOnly" },
	Blur = true,
	BlurIntensity = 12,
	ConfigFolder = "CrimeSimTool",
})

pcall(function()
	win:Notify({
		Title = "犯罪模拟器 工具已就绪",
		Content = "RightShift 开关界面，Ctrl+K 打开命令面板。",
		Type = "Success",
		Duration = 3,
	})
end)

local tabESP = win:AddTab({ Title = "透视", Icon = "eye", Category = "犯罪模拟器" })
local tabFunc = win:AddTab({ Title = "功能", Icon = "zap", Category = "犯罪模拟器" })
local tabColor = win:AddTab({ Title = "颜色", Icon = "palette", Category = "犯罪模拟器" })

-- ===== 透视：物品 =====
local secItem = tabESP:AddSection({ Title = "物品", Icon = "box", Side = "Left" })

local tItemESP = secItem:AddToggle({ Title = "物品 ESP（中文名 + 分档颜色）", Default = true, Callback = function(v)
	S.itemESP = v
end })
local tShowName = secItem:AddToggle({ Title = "显示名字", Default = true, Callback = function(v)
	S.showName = v
end })
local tShowDist = secItem:AddToggle({ Title = "显示距离", Default = true, Callback = function(v)
	S.showDist = v
end })
local tShowValue = secItem:AddToggle({ Title = "显示钱数", Default = true, Callback = function(v)
	S.showValue = v
end })
local tSpecialOnly = secItem:AddToggle({ Title = "只显示特殊/关键物品", Default = false, Callback = function(v)
	S.specialOnly = v
end })
local tHighValue = secItem:AddToggle({ Title = "最低价值过滤（关=全部）", Default = false, Callback = function(v)
	S.highValue = v
end })
secItem:AddSlider({ Title = "最低价值", Min = 600, Max = 1000, Step = 50, Default = 600, Callback = function(v)
	S.minValue = v
end })
secItem:AddDropdown({
	Title = "ESP 样式（轮廓 / 高亮）",
	Values = { "轮廓", "高亮" },
	Default = "轮廓",
	Callback = function(v)
		if type(v) == "string" then
			S.espStyle = v
		end
	end,
})

-- ===== 透视：其他目标 =====
local secOther = tabESP:AddSection({ Title = "其他目标", Icon = "users", Side = "Right" })

local tNpcESP = secOther:AddToggle({ Title = "NPC ESP（威胁红 / 其他白）", Default = false, Callback = function(v)
	S.npcESP = v
end })
local tVehESP = secOther:AddToggle({ Title = "载具 ESP", Default = false, Callback = function(v)
	S.vehESP = v
end })
local tSafeESP = secOther:AddToggle({ Title = "保险柜 ESP", Default = false, Callback = function(v)
	S.safeESP = v
end })
local tPlayerESP = secOther:AddToggle({ Title = "玩家 ESP（好友优先）", Default = false, Callback = function(v)
	S.playerESP = v
end })
secOther:AddSlider({ Title = "最大距离", Min = 50, Max = 2000, Step = 1, Default = 500, Callback = function(v)
	S.maxDist = v
end })

-- ===== 功能：瞄准 =====
local secAim = tabFunc:AddSection({ Title = "瞄准", Icon = "crosshair", Side = "Left" })

local tAimCamera = secAim:AddToggle({ Title = "自动瞄准（镜头锁头）", Default = false, Callback = function(v)
	S.aimCamera = v
end })
local tBullet = secAim:AddToggle({ Title = "子弹追踪（强制锁头）", Default = false, Callback = function(v)
	S.bulletTrace = v
end })
local tWallbang = secAim:AddToggle({ Title = "子弹穿墙（改起点）", Default = false, Callback = function(v)
	S.wallbang = v
end })
local aimFovSlider = secAim:AddSlider({ Title = "锁头视野 FOV（像素，越大越容易锁）", Min = 100, Max = 2000, Step = 50, Default = 1000, Callback = function(v)
	S.aimFov = v
end })
local aimDistSlider = secAim:AddSlider({ Title = "锁头距离", Min = 200, Max = 8000, Step = 100, Default = 2000, Callback = function(v)
	S.aimDist = v
end })
secAim:AddSlider({
	Title = "锁头力度（0~100，同时缩放视野和距离）",
	Min = 0,
	Max = 100,
	Step = 1,
	Default = 45,
	Callback = function(v)
		local fov = math.floor(100 + (v / 100) * 1900)
		local dist = math.floor(500 + (v / 100) * 7500)
		S.aimFov = fov
		S.aimDist = dist
		pcall(function()
			aimFovSlider:Set(fov, true)
		end)
		pcall(function()
			aimDistSlider:Set(dist, true)
		end)
	end,
})

-- ===== 功能：功能 =====
local secFn = tabFunc:AddSection({ Title = "功能", Icon = "zap", Side = "Left" })

local tInstant = secFn:AddToggle({ Title = "瞬间互动（长按变单击）", Default = false, Callback = function(v)
	if v ~= S.instant then
		S.instant = v
		pcall(applyInstantPrompts, v)
	end
end })
local tInfJump = secFn:AddToggle({ Title = "无限跳", Default = false, Callback = function(v)
	S.infJump = v
end })
local tGodView = secFn:AddToggle({ Title = "上帝视角（WASD / 空格 / Ctrl）", Default = false, Callback = function(v)
	S.godView = v
end })

-- ===== 功能：窗口 =====
local secWin = tabFunc:AddSection({ Title = "窗口", Icon = "app-window", Side = "Right" })

secWin:AddButton({ Title = "隐藏 / 显示窗口（RightShift）", Icon = "eye", Callback = function()
	pcall(function()
		win:Toggle()
	end)
end })
secWin:AddButton({ Title = "卸载脚本", Icon = "trash", Callback = function()
	if getgenv().CS_Tool_Stop then
		pcall(getgenv().CS_Tool_Stop)
	end
end })

-- ===== 功能：按键绑定 =====
if not IS_MOBILE then
	local secKey = tabFunc:AddSection({ Title = "按键绑定", Icon = "keyboard", Side = "Right" })

	local function bindKey(title, key, toggleElem)
		secKey:AddKeybind({
			Title = title,
			Default = key,
			Mode = "Toggle",
			Callback = function(active)
				if toggleElem and toggleElem.Set then
					pcall(function()
						toggleElem:Set(active)
					end)
				end
			end,
		})
	end

	bindKey("上帝视角", Enum.KeyCode.G, tGodView)
	bindKey("瞬间互动", Enum.KeyCode.F, tInstant)
	bindKey("子弹锁头", Enum.KeyCode.R, tBullet)
	bindKey("子弹穿墙", Enum.KeyCode.T, tWallbang)
	bindKey("自动瞄准", Enum.KeyCode.X, tAimCamera)
	bindKey("物品 ESP", Enum.KeyCode.None, tItemESP)
	bindKey("NPC ESP", Enum.KeyCode.None, tNpcESP)
	bindKey("载具 ESP", Enum.KeyCode.None, tVehESP)
	bindKey("保险柜 ESP", Enum.KeyCode.None, tSafeESP)
	bindKey("玩家 ESP", Enum.KeyCode.None, tPlayerESP)
	bindKey("无限跳", Enum.KeyCode.None, tInfJump)
	bindKey("最低价值过滤", Enum.KeyCode.None, tHighValue)
end

-- ===== 内置设置页（外观 / HUD / 配置管理 / 会话诊断） =====
pcall(function()
	win:BuildSettingsTab({ Category = "System", Icon = "settings" })
end)

-- ===== 颜色页 =====
local secColors = tabColor:AddSection({ Title = "颜色", Icon = "palette", Side = "Full" })

local function addColor(title, key)
	secColors:AddColorPicker({
		Title = title,
		Default = COLORS[key],
		Callback = function(col)
			if typeof(col) == "Color3" then
				COLORS[key] = col
			end
		end,
	})
end

addColor("物品 档次1  <300（灰）", "t1")
addColor("物品 档次2  300+（绿）", "t2")
addColor("物品 档次3  1000+（蓝）", "t3")
addColor("物品 档次4  3000+（紫）", "t4")
addColor("物品 档次5  10000+（金）", "t5")
addColor("NPC 有威胁（红）", "npcThreat")
addColor("NPC 无威胁（白）", "npcSafe")
addColor("玩家 好友（绿）", "friend")
addColor("玩家 其他（红）", "playerOther")

-- 触屏视角（手机）
conns[#conns + 1] = UIS.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		pcall(function()
			touchDelta = Vector2.new(input.Delta.X, input.Delta.Y)
		end)
	end
end)

-- 界面打开时放开鼠标（否则打不开/点不到 UI）
local uiMousePrev = nil
conns[#conns + 1] = RunService.RenderStepped:Connect(function()
	local ok, vis = pcall(function()
		return win:IsVisible()
	end)
	if not ok then
		return
	end
	if vis then
		if not uiMousePrev then
			uiMousePrev = { UIS.MouseBehavior, UIS.MouseIconEnabled }
		end
		pcall(function()
			UIS.MouseBehavior = Enum.MouseBehavior.Default
			UIS.MouseIconEnabled = true
		end)
	elseif uiMousePrev then
		pcall(function()
			UIS.MouseBehavior = uiMousePrev[1]
			UIS.MouseIconEnabled = uiMousePrev[2]
		end)
		uiMousePrev = nil
	end
end)

-- ---------- 停止 ----------
getgenv().CS_Tool_Stop = function()
	for _, c in ipairs(conns) do
		pcall(function()
			c:Disconnect()
		end)
	end
	conns = {}

	for inst in pairs(entries) do
		removeEntry(inst)
	end

	if gunHooked and oldNamecall then
		pcall(function()
			local mt = getrawmetatable and getrawmetatable(game)
			if mt and mt.__namecall == myNamecall then
				setreadonly(mt, false)
				mt.__namecall = oldNamecall
				setreadonly(mt, true)
			end
		end)
		gunHooked = false
	end

	if S.instant then
		pcall(applyInstantPrompts, false)
		S.instant = false
	end

	pcall(function()
		for _, h in ipairs(hlPool) do
			h.Enabled = false
			h:Destroy()
		end
		hlPool = {}
	end)

	pcall(function()
		win:Unload()
	end)

	getgenv().CS_Tool_Stop = nil
	print("[CS_Tool] stopped")
end

print("[CS_Tool] started (Bali UI). 停止：getgenv().CS_Tool_Stop()")
