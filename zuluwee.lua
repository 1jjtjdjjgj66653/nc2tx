--[[
	祖鲁战争 工具箱
	placeId 2627036812

	═══════════════════════════════════════════════════════
	一、近战  对照 MeleeBase.luau:247-253
	═══════════════════════════════════════════════════════
	源码：
	  v_u_13.RaycastHitbox.OnHit:Connect(function(p30, p31)
	    if p31 ~= nil and p31.Parent ~= v_u_13.Character then
	      local v32 = v_u_5.DamageTypes[v_u_13.WeaponStats.MeleeType] or 1
	      EventHandler:GetEvent("ApplyDamage"):FireServer(
	          p30.Parent:FindFirstChildOfClass("Humanoid"), v32)
	    end
	  end)
	结论：
	  - 事件 ApplyDamage，参数 (Humanoid, 数字)
	  - 数字来自 DamageTypes[MeleeType]
	  - 源码没有任何队伍判断，任何 Humanoid 都能打

	═══════════════════════════════════════════════════════
	二、远程  对照 ProjectileCreator.luau:534-570
	═══════════════════════════════════════════════════════
	源码：
	  local v164 = {
	      v_u_2.Projectiles[v157.Name] or 1,   -- [1] 投射物类型ID
	      p148,                                 -- [2] 起点
	      v162,                                 -- [3] 初速度
	      p152,                                 -- [4] 发射者 Player
	      v_u_2.DamageTypes[p150] or 1,         -- [5] 伤害类型ID
	      p147,                                 -- [6] 方向终点
	      v155                                  -- [7] 穿透
	  }
	  EventHandler:GetEvent("ReplicateProjectiles"):FireServer(v156)
	结论：
	  - 事件 ReplicateProjectiles，参数是包数组
	  - 包数组外层是 array，每个元素是 7 字段
	  - 用 UnreliableRemoteEvent，可能丢包

	═══════════════════════════════════════════════════════
	三、爆炸  对照 ProjectileCreator.luau:509
	═══════════════════════════════════════════════════════
	  EventHandler:GetEvent("ProjectileExplosion"):FireServer(v140.Position)
	结论：事件 ProjectileExplosion，参数单个 Vector3

	═══════════════════════════════════════════════════════
	四、格挡  对照 MeleeBase.luau:489 / 523
	═══════════════════════════════════════════════════════
	  EventHandler:GetEvent("BlockDamage"):FireServer(Constants.Blocking)
	结论：事件 BlockDamage，参数 bool

	═══════════════════════════════════════════════════════
	五、反作弊
	═══════════════════════════════════════════════════════
	NetworkEnums.AntiExploit = { ReportFling=1, ReportSpeed=2, ReportFly=3 }
	只有移动类上报。没有伤害频率上报。
	限制在服务端每窗口配额 → 必须限流，不要瞬移，速度压 26 以下。

	═══════════════════════════════════════════════════════
	六、照明
	═══════════════════════════════════════════════════════
	客户端 dump 里没有任何脚本写 Lighting.*，说明地图用 Atmosphere
	和 ClockTime 自己控制。改 Lighting 会被顶回。
	→ 在角色身上挂 PointLight，不碰 Lighting 任何属性。
]]

--============================================================
-- 加载 WindUI
--============================================================
local WindUI
do
	local ok, result = pcall(function()
		return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
	end)
	if ok and type(result) == "table" then
		WindUI = result
	end
end

if not WindUI then
	warn("[祖鲁] WindUI 加载失败")
	return "WindUI 加载失败"
end

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local WS = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer

--============================================================
-- 常量  实测确认
--============================================================
-- ApplyDamage 的第二参数必须传字符串 "NormalMelee"。
-- 实测对比（同一只 Bot Zulu Youth，86 血）：
--   FireServer(h, 5)              → 血量不变，服务端丢弃
--   FireServer(h, "NormalMelee")  → 86 → 4，扣 82 点，生效
-- 服务端要的是 DamageTypes 表的 key（字符串），不是 value（数字）。
local DMG_KEY = "NormalMelee"

local CFG = {
	-- 近战
	meleeOn = false,
	meleeRange = 30,
	meleeHits = 2,
	meleeInterval = 0.3,

	-- 远程
	rangedOn = false,
	rangedRange = 400,
	rangedShots = 2,
	rangedInterval = 0.4,

	-- 安全
	maxPacketsPerSec = 120,
	autoBlock = false,

	-- 视觉
	espOn = false,
	espFill = true,
	espName = true,
	espMaxDist = 600,
	localLight = false,

	-- 移动
	noClip = false,
	walkSpeed = 16,
	jumpPower = 50,
}

local AC = { speedCap = 26, safeMode = true }
local Rate = { window = {}, dropped = 0 }
local Stats = {
	meleeSent = 0,
	rangedSent = 0,
	meleeInRange = 0,
	rangedInRange = 0,
}

--============================================================
-- 事件句柄
--============================================================
-- 只保留真正有用的四个。ReplicateProjectiles 是视觉同步事件，
-- 服务端不处理，发再多也不掉血，不接。
local EventsFolder = RS:WaitForChild("Events", 10)
local EV = {}
if EventsFolder then
	for _, n in ipairs({
		"ApplyDamage", "BlockDamage", "ProjectileExplosion",
	}) do
		EV[n] = EventsFolder:FindFirstChild(n)
	end
end

--============================================================
-- 基础工具
--============================================================
local function log(...)
	local t = {}
	for i = 1, select("#", ...) do t[#t + 1] = tostring(select(i, ...)) end
	print("[祖鲁] " .. table.concat(t, " "))
end

local function getBots() return WS:FindFirstChild("Bots") end

local function getHum(model)
	if not model then return nil end
	return model:FindFirstChildOfClass("Humanoid")
end

-- 令牌桶限流
-- 服务端有每窗口配额，超出的包静默丢弃。但如果限得太死，
-- 74 只僵尸一轮就发不出去，所以默认给到 120/秒。
local function allowPacket()
	local now = os.clock()
	local w = Rate.window
	while #w > 0 and now - w[1] > 1 do table.remove(w, 1) end
	if #w >= CFG.maxPacketsPerSec then
		Rate.dropped = Rate.dropped + 1
		return false
	end
	w[#w + 1] = now
	return true
end

-- 收集 workspace.Bots 下所有存活僵尸
-- 对照 ProjectileCreator.luau:348 的 getCharacter：
--   它先找 workspace.Bots 的直属子级，再判断是不是 Model
-- 僵尸是 Model，没有 Team，没有 Player，全部视为敌对
local function collectTargets(range)
	local bots = getBots()
	if not bots then return {} end
	local char = LP.Character
	local myRoot = char and char:FindFirstChild("HumanoidRootPart")
	local origin = myRoot and myRoot.Position or Vector3.zero

	local list = {}
	for _, model in ipairs(bots:GetChildren()) do
		local hum = getHum(model)
		if hum and hum.Health > 0 then
			local root = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
			if root then
				local d = (root.Position - origin).Magnitude
				if d <= range then
					list[#list + 1] = { model = model, hum = hum, root = root, dist = d }
				end
			end
		end
	end
	table.sort(list, function(a, b) return a.dist < b.dist end)
	return list
end

--============================================================
-- 近战  对照 MeleeBase.luau:253
--============================================================
local function meleeHit(hum)
	if not EV.ApplyDamage or not hum then return false end
	if not allowPacket() then return false end
	return (pcall(function()
		EV.ApplyDamage:FireServer(hum, DMG_KEY)
	end))
end

local function meleeSweep()
	local targets = collectTargets(CFG.meleeRange)
	Stats.meleeInRange = #targets
	for _, t in ipairs(targets) do
		for _ = 1, CFG.meleeHits do
			if meleeHit(t.hum) then
				Stats.meleeSent = Stats.meleeSent + 1
			end
		end
	end
	return #targets
end

--============================================================
-- 远程
--============================================================
-- ReplicateProjectiles 只是客户端之间的视觉同步，服务端不处理它，
-- 发再多也不掉血。真正造成伤害的是 ProjectileCreator.luau:487 的 hit()：
--   ApplyDamage:FireServer(humanoid, DamageTypes[MeleeType])
-- 用的就是上面那个 DMG_KEY，近战远程完全一样。
local function rangedVolley()
	local targets = collectTargets(CFG.rangedRange)
	Stats.rangedInRange = #targets
	if #targets == 0 then return 0 end
	if not EV.ApplyDamage then return 0 end

	for _, t in ipairs(targets) do
		for _ = 1, CFG.rangedShots do
			if not allowPacket() then break end
			local ok = pcall(function()
				EV.ApplyDamage:FireServer(t.hum, DMG_KEY)
			end)
			if ok then
				Stats.rangedSent = Stats.rangedSent + 1
			end
		end
	end
	return #targets
end

--============================================================
-- 爆炸  对照 ProjectileCreator.luau:509
--============================================================
local function fireExplosion(pos)
	if not EV.ProjectileExplosion or not pos then return false end
	if not allowPacket() then return false end
	return (pcall(function() EV.ProjectileExplosion:FireServer(pos) end))
end

local function explodeAll()
	local targets = collectTargets(CFG.rangedRange)
	local n = 0
	for _, t in ipairs(targets) do
		if fireExplosion(t.root.Position) then n = n + 1 end
	end
	return n
end

--============================================================
-- 自动格挡  对照 MeleeBase.luau:489 / 523
--============================================================
local Block = { active = false, conn = nil, last = 0 }

local function setAutoBlock(on)
	CFG.autoBlock = on and true or false
	if Block.conn then Block.conn:Disconnect(); Block.conn = nil end
	if not on then
		if Block.active and EV.BlockDamage then
			pcall(function() EV.BlockDamage:FireServer(false) end)
		end
		Block.active = false
		return
	end
	if not EV.BlockDamage then return end
	pcall(function() EV.BlockDamage:FireServer(true) end)
	Block.active = true
	Block.last = os.clock()
	Block.conn = RunService.Heartbeat:Connect(function()
		if not CFG.autoBlock then return end
		local now = os.clock()
		if now - Block.last >= 1 then
			Block.last = now
			pcall(function() EV.BlockDamage:FireServer(true) end)
		end
	end)
end

--============================================================
-- 透视
--============================================================
local ESP = { cache = {} }

local function clearESP()
	for model, data in pairs(ESP.cache) do
		if data.hl then data.hl:Destroy() end
		if data.gui then data.gui:Destroy() end
	end
	ESP.cache = {}
end

local function applyESP(model, dist)
	local data = ESP.cache[model]
	if not data then
		data = {}
		local hl = Instance.new("Highlight")
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Adornee = model
		hl.Parent = model
		data.hl = hl

		local head = model:FindFirstChild("Head")
		if head then
			local gui = Instance.new("BillboardGui")
			gui.Size = UDim2.new(0, 90, 0, 28)
			gui.StudsOffset = Vector3.new(0, 3, 0)
			gui.AlwaysOnTop = true
			gui.MaxDistance = CFG.espMaxDist
			local label = Instance.new("TextLabel")
			label.BackgroundTransparency = 1
			label.Size = UDim2.new(1, 0, 1, 0)
			label.Font = Enum.Font.GothamBold
			label.TextScaled = true
			label.TextColor3 = Color3.new(1, 1, 1)
			label.TextStrokeTransparency = 0
			label.Parent = gui
			gui.Parent = head
			data.gui = gui
			data.label = label
		end
		ESP.cache[model] = data
	end

	local hum = getHum(model)
	data.hl.Enabled = true
	data.hl.FillColor = Color3.fromRGB(255, 40, 40)
	data.hl.OutlineColor = Color3.fromRGB(255, 255, 0)
	-- 填充：0 = 完全不透明，1 = 完全透明
	data.hl.FillTransparency = CFG.espFill and 0.25 or 1
	data.hl.OutlineTransparency = 0
	if data.label then
		data.label.Visible = CFG.espName
		data.label.Text = string.format("%s  %d血  %d格", model.Name,
			hum and math.floor(hum.Health) or 0, math.floor(dist or 0))
	end
end

local function espLoop()
	while CFG.espOn do
		local bots = getBots()
		if bots then
			local char = LP.Character
			local myRoot = char and char:FindFirstChild("HumanoidRootPart")
			local origin = myRoot and myRoot.Position or Vector3.zero

			local seen = {}
			for _, model in ipairs(bots:GetChildren()) do
				local hum = getHum(model)
				if hum and hum.Health > 0 then
					local root = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
					if root then
						local d = (root.Position - origin).Magnitude
						if d <= CFG.espMaxDist then
							seen[model] = true
							pcall(applyESP, model, d)
						end
					end
				end
			end

			local stale = {}
			for model in pairs(ESP.cache) do
				if not seen[model] then stale[#stale + 1] = model end
			end
			for _, model in ipairs(stale) do
				local data = ESP.cache[model]
				if data then
					if data.hl then data.hl:Destroy() end
					if data.gui then data.gui:Destroy() end
				end
				ESP.cache[model] = nil
			end
		end
		task.wait(0.3)
	end
end

--============================================================
-- 本地照明（不碰 Lighting）
--============================================================
local Light = { on = false, conn = nil, inst = nil }

local function setLocalLight(on)
	Light.on = on and true or false
	if Light.conn then Light.conn:Disconnect(); Light.conn = nil end
	if Light.inst and Light.inst.Parent then Light.inst:Destroy() end
	Light.inst = nil
	if not Light.on then return end

	Light.conn = RunService.Heartbeat:Connect(function()
		if not Light.on then return end
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		if not Light.inst or Light.inst.Parent ~= root then
			if Light.inst and Light.inst.Parent then Light.inst:Destroy() end
			local l = Instance.new("PointLight")
			l.Brightness = 3
			l.Range = 120
			l.Color = Color3.fromRGB(255, 250, 235)
			l.Shadows = false
			l.Parent = root
			Light.inst = l
		end
	end)
end

--============================================================
-- 移动
--============================================================
local noclipConn
local function setNoClip(on)
	if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
	if not on then return end
	noclipConn = RunService.Stepped:Connect(function()
		local char = LP.Character
		if not char then return end
		for _, p in ipairs(char:GetDescendants()) do
			if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
		end
	end)
end

local function applyStats()
	local char = LP.Character
	if not char then return end
	local hum = getHum(char)
	if not hum then return end
	local speed = CFG.walkSpeed
	if AC.safeMode and speed > AC.speedCap then speed = AC.speedCap end
	hum.WalkSpeed = speed
	hum.JumpPower = CFG.jumpPower
	hum.UseJumpPower = true
end

--============================================================
-- WindUI 窗口
--============================================================
local Window = WindUI:CreateWindow({
	Title = "祖鲁战争",
	Author = "NC2TX65",
	Folder = "ZuluToolkit",
	NewElements = true,
	HideSearchBar = true,
	OpenButton = {
		Title = "祖鲁",
		CornerRadius = UDim.new(1, 0),
		StrokeThickness = 3,
		Enabled = true,
		Draggable = true,
		OnlyMobile = false,
		Color = ColorSequence.new(
			Color3.fromHex("#ff3b3b"),
			Color3.fromHex("#ffb03b")
		),
	},
})

--========================= 近战 =========================
local MeleeTab = Window:Tab({ Title = "近战", Icon = "sword" })

MeleeTab:Toggle({
	Title = "近战光环",
	Desc = "开启后自动攻击范围内所有僵尸",
	Flag = "MeleeOn",
	Default = false,
	Callback = function(v)
		CFG.meleeOn = v
		if v then
			task.spawn(function()
				while CFG.meleeOn do
					pcall(meleeSweep)
					task.wait(CFG.meleeInterval)
				end
			end)
		end
	end,
})

MeleeTab:Slider({
	Title = "范围（格）",
	Flag = "MeleeRange",
	Step = 1,
	Value = { Min = 5, Max = 150, Default = 30 },
	Callback = function(v) CFG.meleeRange = v end,
})

MeleeTab:Slider({
	Title = "每次攻击次数",
	Flag = "MeleeHits",
	Step = 1,
	Value = { Min = 1, Max = 8, Default = 2 },
	Callback = function(v) CFG.meleeHits = v end,
})

MeleeTab:Slider({
	Title = "攻击间隔（秒）",
	Flag = "MeleeInterval",
	Step = 0.05,
	Value = { Min = 0.05, Max = 2, Default = 0.3 },
	Callback = function(v) CFG.meleeInterval = v end,
})

--========================= 远程 =========================
local RangedTab = Window:Tab({ Title = "远程", Icon = "crosshair" })

RangedTab:Toggle({
	Title = "远程射击",
	Desc = "开启后自动向范围内所有僵尸发射投射物",
	Flag = "RangedOn",
	Default = false,
	Callback = function(v)
		CFG.rangedOn = v
		if v then
			task.spawn(function()
				while CFG.rangedOn do
					pcall(rangedVolley)
					task.wait(CFG.rangedInterval)
				end
			end)
		end
	end,
})

RangedTab:Slider({
	Title = "范围（格）",
	Flag = "RangedRange",
	Step = 10,
	Value = { Min = 50, Max = 2000, Default = 400 },
	Callback = function(v) CFG.rangedRange = v end,
})

RangedTab:Slider({
	Title = "每目标次数",
	Flag = "RangedShots",
	Step = 1,
	Value = { Min = 1, Max = 10, Default = 2 },
	Callback = function(v) CFG.rangedShots = v end,
})

RangedTab:Slider({
	Title = "射击间隔（秒）",
	Flag = "RangedInterval",
	Step = 0.05,
	Value = { Min = 0.1, Max = 3, Default = 0.4 },
	Callback = function(v) CFG.rangedInterval = v end,
})

--========================= 视觉 =========================
local VisualTab = Window:Tab({ Title = "视觉", Icon = "eye" })

VisualTab:Toggle({
	Title = "透视",
	Flag = "ESP",
	Default = false,
	Callback = function(v)
		CFG.espOn = v
		if v then
			task.spawn(espLoop)
		else
			clearESP()
		end
	end,
})

VisualTab:Toggle({
	Title = "填充",
	Flag = "ESPFill",
	Default = true,
	Callback = function(v) CFG.espFill = v end,
})

VisualTab:Toggle({
	Title = "显示名字血量距离",
	Flag = "ESPText",
	Default = true,
	Callback = function(v) CFG.espName = v end,
})

VisualTab:Slider({
	Title = "透视距离",
	Flag = "ESPDist",
	Step = 50,
	Value = { Min = 100, Max = 3000, Default = 600 },
	Callback = function(v) CFG.espMaxDist = v end,
})

VisualTab:Toggle({
	Title = "照明",
	Desc = "在角色身上挂光源",
	Flag = "LocalLight",
	Default = false,
	Callback = function(v) setLocalLight(v) end,
})

--========================= 移动 =========================
local MoveTab = Window:Tab({ Title = "移动", Icon = "move" })

MoveTab:Toggle({
	Title = "穿墙",
	Flag = "NoClip",
	Default = false,
	Callback = function(v)
		CFG.noClip = v
		setNoClip(v)
	end,
})

MoveTab:Slider({
	Title = "移动速度",
	Flag = "WalkSpeed",
	Step = 1,
	Value = { Min = 16, Max = 200, Default = 16 },
	Callback = function(v)
		CFG.walkSpeed = v
		applyStats()
	end,
})

MoveTab:Slider({
	Title = "跳跃力",
	Flag = "JumpPower",
	Step = 1,
	Value = { Min = 50, Max = 300, Default = 50 },
	Callback = function(v)
		CFG.jumpPower = v
		applyStats()
	end,
})

--========================= 设置 =========================
local SettingTab = Window:Tab({ Title = "设置", Icon = "settings" })

SettingTab:Slider({
	Title = "每秒最大发包数",
	Desc = "服务端有配额，超出的包会被丢弃",
	Flag = "MaxPkt",
	Step = 1,
	Value = { Min = 5, Max = 100, Default = 25 },
	Callback = function(v) CFG.maxPacketsPerSec = v end,
})

SettingTab:Toggle({
	Title = "自动格挡",
	Flag = "AutoBlock",
	Default = false,
	Callback = function(v) setAutoBlock(v) end,
})

SettingTab:Toggle({
	Title = "速度安全模式",
	Desc = "把移动速度压在 26 以下，避免被举报",
	Flag = "ACSafe",
	Default = true,
	Callback = function(v)
		AC.safeMode = v
		applyStats()
	end,
})

--========================= 状态 =========================
local StatusTab = Window:Tab({ Title = "状态", Icon = "activity" })
local statusLabel = StatusTab:Paragraph({ Title = "运行状态", Desc = "加载中..." })

local function buildStatus()
	local bots = getBots()
	local total, alive = 0, 0
	if bots then
		for _, m in ipairs(bots:GetChildren()) do
			total = total + 1
			local h = getHum(m)
			if h and h.Health > 0 then alive = alive + 1 end
		end
	end
	return string.format(
		"僵尸 %d 只，存活 %d 只\n近战 %s  已打 %d  范围内 %d\n远程 %s  已发 %d  范围内 %d\n丢弃 %d",
		total, alive,
		CFG.meleeOn and "开" or "关", Stats.meleeSent, Stats.meleeInRange,
		CFG.rangedOn and "开" or "关", Stats.rangedSent, Stats.rangedInRange,
		Rate.dropped
	)
end

task.spawn(function()
	while true do
		task.wait(0.5)
		local ok, txt = pcall(buildStatus)
		if ok and statusLabel then
			pcall(function() statusLabel:SetDesc(txt) end)
		end
	end
end)

--============================================================
-- 全局接口
--============================================================
local API = {
	cfg = CFG,
	ac = AC,
	stats = Stats,
	rate = Rate,
	window = Window,
	explode = explodeAll,
	set = function(k, v)
		if CFG[k] == nil then return "无此键 " .. tostring(k) end
		CFG[k] = v
		return "已设置 " .. k .. "=" .. tostring(v)
	end,
	info = buildStatus,
}

pcall(function()
	local g = getgenv and getgenv() or nil
	if g then g.ZW = API end
end)
pcall(function() _G.ZW = API end)

LP.CharacterAdded:Connect(function()
	task.wait(1)
	applyStats()
	if CFG.noClip then setNoClip(true) end
end)

log("加载完成")
return "就绪"