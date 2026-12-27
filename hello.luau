-- ===== Delta / 执行器兼容垫片 =====
if type(typeof) ~= "function" then
	typeof = function(v)
		local t = type(v)
		if t == "userdata" then
			local ok, cls = pcall(function() return v.ClassName end)
			if ok and type(cls) == "string" then return cls end
			return "Instance"
		end
		return t
	end
end
if type(getgenv) ~= "function" then
	getgenv = function() return _G end
end
if type(buffer) ~= "table" then
	buffer = {
		create = function(n)
			local t = table.create(n, 0)
			for i = 1, n do t[i] = 0 end
			return t
		end,
		writeu8 = function(t, off, v) t[off + 1] = v end,
		tostring = function(t) return table.concat(t) end,
	}
end
-- ===== 兼容垫片结束 =====
local luvcatttAccent = Color3.fromRGB(92, 225, 230)
local luvcatttAccentTargets = {}
local function luvcatttSetAccent(luvcatttC)
	if type(luvcatttC) ~= "Color3" then
		luvcatttC = Color3.fromRGB(92, 225, 230)
	end
	luvcatttAccent = luvcatttC
	local luvcatttWhite = Color3.new(1, 1, 1)
	for _, luvcatttT in ipairs(luvcatttAccentTargets) do
		local luvcatttI = luvcatttT[1]
		local luvcatttKind = luvcatttT[2]
		if luvcatttKind == "gradient" or (luvcatttI and luvcatttI.Parent ~= nil) then
			pcall(function()
				if luvcatttKind == "gradient" then
					luvcatttI.Color = ColorSequence.new(luvcatttC, luvcatttWhite)
				elseif luvcatttKind == "glow" then
					luvcatttI.BackgroundColor3 = luvcatttC:Lerp(luvcatttWhite, 0.35)
				elseif luvcatttKind == "shadow" then
					luvcatttI.Color = luvcatttC
				elseif luvcatttKind == "accent" then
					luvcatttI.BackgroundColor3 = luvcatttC
				end
			end)
		end
	end
end
local luv1 = {}
local luv2 = (function()

local luv3 = game:GetService("UserInputService")
local luv4 = game:GetService("TweenService")
local luv5 = game:GetService("RunService")
local luv6 = game:GetService("Lighting")
local luv7 = game:GetService("Players")
local luv8 = game:GetService("ContentProvider")

local luv9 = luv7.LocalPlayer

local luv10 = game:GetService("UserInputService")
local luv11 = game:GetService("GuiService")

local luv12 = {}

luv12.Kind = {
	Desktop = "Desktop",
	Laptop = "Laptop",
	Tablet = "Tablet",
	Phone = "Phone",
	Foldable = "Foldable",
	Hybrid = "Hybrid",
	Console = "Console",
	VR = "VR",
	Unknown = "Unknown",
}

local luv13 = {
	Desktop = { 0.55, 1.00 },
	Laptop = { 0.55, 0.98 },
	Tablet = { 0.58, 1.20 },
	Phone = { 0.60, 1.30 },
	Foldable = { 0.58, 1.24 },
	Hybrid = { 0.55, 1.10 },
	Console = { 0.55, 0.95 },
	VR = { 0.55, 0.95 },
	Unknown = { 0.55, 1.00 },
}

local luv14 = {
	Desktop = 0.82,
	Laptop = 0.84,
	Tablet = 0.90,
	Phone = 1.02,
	Foldable = 0.96,
	Hybrid = 0.86,
	Console = 0.80,
	VR = 0.80,
	Unknown = 0.84,
}

local luv15 = { IOS = true, iOS = true, Android = true, WindowsPhone = true }

local luv16 = { Windows = true, OSX = true, Linux = true }
local luv17 = {
	XboxOne = true, PlayStation = true, Switch = true, tvOS = true,
	SonyPS4 = true, SonyPS5 = true, Oculus = true, MetaQuest = true,
}

local luv18 = {
	Kind = "Unknown",
	Platform = "Unknown",
	Foldable = false,
	Folds = 0,
	FoldOpen = false,
	Portrait = false,
	Aspect = 0,
	ShortSide = 0,
	LongSide = 0,
	Viewport = Vector2.zero,
	Touch = false,
	Keyboard = false,
	Mouse = false,
	Gamepad = false,
	Accelerometer = false,
	Gyroscope = false,
	ShouldRotate = false,
	Scale = 1,
	_signature = "",
	_asp = 0,
	_short = 0,
	_portrait = false,
	_listeners = {},
}

luv12.State = luv18

local function luv19(luv20)
	local luv21, luv22 = pcall(function()
		return (luv10 :: any)[luv20]
	end)
	return luv21 and luv22 == true
end

local function luv23()
	local luv24, luv25 = pcall(function()
		return luv10:GetPlatform()
	end)
	if luv24 and type(luv25) == "EnumItem" then
		return luv25.Name
	end
	return "Unknown"
end

local function luv26()
	local luv27 = workspace.CurrentCamera
	if luv27 then
		return luv27.ViewportSize
	end
	return Vector2.new(1920, 1080)
end

function luv12.Inset()
	local luv28, luv29, luv30 = pcall(function()
		return luv11:GetGuiInset()
	end)
	if luv28 and type(luv29) == "Vector2" then
		return luv29.Y, (type(luv30) == "Vector2" and luv30.Y or 0)
	end
	return 0, 0
end

local function luv31(luv32, luv33)
	if luv33.VR then
		return luv12.Kind.VR
	end
	if luv17[luv33.Platform] or (luv33.Gamepad and not luv33.Touch and not luv33.Keyboard) then
		return luv12.Kind.Console
	end
	if luv32 then
		if luv33.Touch and (luv33.Keyboard or luv33.Mouse) then
			return luv12.Kind.Hybrid
		end
		if luv33.ShortSide >= 600 then
			return luv12.Kind.Tablet
		end
		if luv33.ShortSide >= 450 and luv33.Aspect < 1.4 then
			return luv12.Kind.Tablet
		end
		return luv12.Kind.Phone
	end
	if luv16[luv33.Platform] or (luv33.Keyboard and luv33.Mouse) then
		if luv33.LongSide <= 1366 and luv33.ShortSide <= 820 then
			return luv12.Kind.Laptop
		end
		return luv12.Kind.Desktop
	end
	return luv12.Kind.Unknown
end

function luv12.Sense()
	local luv34 = luv26()
	local luv35 = math.min(luv34.X, luv34.Y)
	local luv36 = math.max(luv34.X, luv34.Y)
	local luv37 = luv36 / math.max(luv35, 1)
	local luv38 = luv23()
	local luv39 = luv19("TouchEnabled")
	local luv40 = luv19("KeyboardEnabled")
	local luv41 = luv19("MouseEnabled")
	local luv42 = luv19("GamepadEnabled")
	local luv43 = luv19("VREnabled")
	local luv44 = luv19("AccelerometerEnabled")
	local luv45 = luv19("GyroscopeEnabled")
	local luv46 = luv15[luv38] ~= nil or luv39 or luv44 or luv45
	local luv47 = luv34.Y > luv34.X

	luv18.Platform = luv38
	luv18.Viewport = luv34
	luv18.ShortSide = luv35
	luv18.LongSide = luv36
	luv18.Aspect = luv37
	luv18.Portrait = luv47
	luv18.Touch = luv39
	luv18.Keyboard = luv40
	luv18.Mouse = luv41
	luv18.Gamepad = luv42
	luv18.VR = luv43
	luv18.Accelerometer = luv44
	luv18.Gyroscope = luv45
	luv18._signature = table.concat({
		luv38, tostring(luv39), tostring(luv40), tostring(luv41),
		tostring(luv42), tostring(luv43), tostring(luv44), tostring(luv45),
	}, "|")

	if luv46 and not luv47 and not luv18._portrait and luv18._asp > 0 then
		local luv48 = math.abs(luv37 - luv18._asp)
		local luv49 = math.abs(luv35 - luv18._short) / math.max(luv18._short, 1)
		if luv48 > 0.28 or luv49 > 0.18 then
			luv18.Foldable = true
			luv18.Folds += 1
			luv18.FoldOpen = luv37 < luv18._asp
		end
	end
	luv18._asp = luv37
	luv18._short = luv35
	luv18._portrait = luv47

	luv18.Kind = luv31(luv46, luv18)
	if luv18.Foldable and (luv18.Kind == luv12.Kind.Tablet or luv18.Kind == luv12.Kind.Phone) then
		luv18.Kind = luv12.Kind.Foldable
	end
	luv18.ShouldRotate = luv47 and (luv18.Kind == luv12.Kind.Phone or luv18.Kind == luv12.Kind.Foldable)
	return luv18
end

function luv12.Sample()
	luv12.Sense()
	for luv50 = 1, #luv18._listeners do
		luv18._listeners[luv50](luv18)
	end
	return luv18
end

function luv12.Scale(luv51, luv52, luv53)
	local luv54 = luv53 or luv12.Sense()
	local luv55, luv56 = luv12.Inset()
	local luv57 = luv54.Kind == luv12.Kind.Phone
		or (luv54.Kind == luv12.Kind.Foldable and not luv54.FoldOpen)
	local luv58 = luv57 and 12 or 30
	local luv59 = luv57 and 14 or 24
	local luv60 = math.max(luv54.Viewport.X - luv58 * 2, 300)
	local luv61 = math.max(luv54.Viewport.Y - luv59 * 2 - luv55 - luv56, 220)
	local luv62 = math.min(luv60 / math.max(luv51.X, 1), luv61 / math.max(luv51.Y, 1))
	local luv63 = luv14[luv54.Kind] or 0.84
	if luv54.Kind == luv12.Kind.Foldable then
		luv63 = luv54.FoldOpen and 0.90 or 0.96
	end
	local luv64 = luv13[luv54.Kind] or luv13.Unknown
	local luv65 = math.min(luv62, math.clamp(luv62 * luv63, luv64[1], luv64[2]))
	if luv54.Kind == luv12.Kind.Desktop or luv54.Kind == luv12.Kind.Laptop then
		luv65 = math.min(luv65, math.max(luv52 or 0.78, 0.86))
	end
	luv18.Scale = luv65
	return luv65
end

function luv12.Listen(luv66)
	luv18._listeners[#luv18._listeners + 1] = luv66
	return function()
		for luv67 = #luv18._listeners, 1, -1 do
			if luv18._listeners[luv67] == luv66 then
				table.remove(luv18._listeners, luv67)
			end
		end
	end
end

function luv12.WatchCapabilities(luv68, luv69)
	local luv70 = luv69 or 1.5
	local luv71 = luv18._signature
	luv12.Sense()
	luv71 = luv18._signature
	task.spawn(function()
		while true do
			task.wait(luv70)
			local luv72 = luv71
			luv12.Sense()
			if luv18._signature ~= luv72 then
				luv71 = luv18._signature
				if luv68 then
					luv68(luv18)
				end
			end
		end
	end)
end

local luv73 = {
	Blur = nil,
	Refs = 0,
	Active = false,
	Strength = 16,
}

local function luv74()
	if luv73.Blur then
		return luv73.Blur
	end
	local luv75 = luv6:FindFirstChild("LuvcatVeil")
	if not luv75 or not luv75:IsA("BlurEffect") then
		luv75 = Instance.new("BlurEffect")
		luv75.Name = "LuvcatVeil"
		luv75.Parent = luv6
	end
	luv73.Blur = luv75
	return luv75
end

local function luv76(luv77, luv78, luv79)
	luv73.Active = luv77
	if luv78 then
		luv73.Strength = luv78
	end
	local luv80 = luv74()
	local luv81 = luv77 and luv73.Strength or 0
	if luv79 then
		luv80.Size = luv81
		return
	end
	local luv82 = pcall(function()
		luv4:Create(luv80, TweenInfo.new(luv77 and 0.34 or 0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = luv81 }):Play()
	end)
	if not luv82 then
		luv80.Size = luv81
	end
end

local function luv83(luv84)
	luv73.Refs += 1
	luv76(true, luv84)
end

local function luv85()
	luv73.Refs -= 1
	if luv73.Refs <= 0 then
		luv73.Refs = 0
		luv76(false)
	end
end

local luv86 = {}
luv86.Version = "0.6.2"
luv86.Viewport = luv12
luv86.AssetId = "rbxassetid://102065448126548"
luv86.DefaultAssets = {
	Logo = "rbxassetid://102065448126548",
	Paw = "rbxassetid://131136157222328",
	Heart = "rbxassetid://107252414250704",
	Sleeping = "rbxassetid://112356892711029",
	Peek = "rbxassetid://133697879389288",
	Curled = "rbxassetid://101414414893719",
	DarkCat = "rbxassetid://118910476036241",
	DropdownCat = "rbxassetid://98425969504037",
	Sparkles = "rbxassetid://114850152769331",
	Home = "rbxassetid://118174015024924",
	Plus = "rbxassetid://98329354716868",
	Players = "rbxassetid://125376145853165",
	Settings = "rbxassetid://87200505076227",
	Bell = "rbxassetid://80479928306450",
	Unload = "rbxassetid://93174476369835",
	ToggleUI = "rbxassetid://94264300792153",
	
	
	
	CrossedRifles = "rbxassetid://130005119002593",
	Shield = "rbxassetid://72509035967594",
	Horse = "rbxassetid://99101952385157",
	Gun = "rbxassetid://72587317513615",
	Money = "rbxassetid://117009994405006",
	MoneyBag = "rbxassetid://117403966034571",
	Bear = "rbxassetid://100189939993137",
	Bison = "rbxassetid://139284799775207",
	Gator = "rbxassetid://119651820074451",
}

luv86.IconLibrary = {
	activity = "rbxassetid://94212016861936",
	bell = "rbxassetid://97392696311902",
	cat = "rbxassetid://124252153404931",
	check = "rbxassetid://93898873302694",
	["check-check"] = "rbxassetid://95183312173858",
	command = "rbxassetid://93648221906330",
	crown = "rbxassetid://127843403295538",
	eye = "rbxassetid://100033680381365",
	flame = "rbxassetid://98218034436456",
	["flower-2"] = "rbxassetid://72934574245145",
	gem = "rbxassetid://112904952151156",
	["global-linear"] = "rbxassetid://105120698264677",
	ghost = "rbxassetid://113822048130017",
	gift = "rbxassetid://109855212076373",
	gravity_ghost = "rbxassetid://106544313918701",
	["gravity_heart-fill"] = "rbxassetid://113631886629502",
	gravity_moon = "rbxassetid://133378404835359",
	gravity_skull = "rbxassetid://83420758450923",
	["gravity_sparkles-fill"] = "rbxassetid://78549168418570",
	["gravity_star-fill"] = "rbxassetid://112908772848069",
	heart = "rbxassetid://116559368303288",
	house = "rbxassetid://98755624629571",
	info = "rbxassetid://124560466474914",
	key = "rbxassetid://96510194465420",
	lock = "rbxassetid://134724289526879",
	minus = "rbxassetid://118026365011536",
	moon = "rbxassetid://83380517901735",
	["moon-star"] = "rbxassetid://82782200506348",
	["music-note-bold"] = "rbxassetid://123865998868867",
	["music-note-linear"] = "rbxassetid://110633917017421",
	["paw-print"] = "rbxassetid://112218825427601",
	["pause-linear"] = "rbxassetid://79031664551825",
	["play-bold"] = "rbxassetid://94251290360710",
	plus = "rbxassetid://111774323017047",
	["repeat-linear"] = "rbxassetid://120344110979460",
	["repeat-one-linear"] = "rbxassetid://90680530261754",
	["rewind-10-seconds-back-linear"] = "rbxassetid://81890487973263",
	["rewind-10-seconds-forward-linear"] = "rbxassetid://139336346990345",
	rocket = "rbxassetid://87412317685854",
	search = "rbxassetid://121018724060431",
	settings = "rbxassetid://80758916183665",
	shield = "rbxassetid://110987169760162",
	["shuffle-linear"] = "rbxassetid://91408752099227",
	["skip-next-linear"] = "rbxassetid://134290221832501",
	["skip-previous-linear"] = "rbxassetid://75129006804070",
	skull = "rbxassetid://137726256442333",
	["solar_cat-bold-duotone"] = "rbxassetid://128970018868376",
	["solar_heart-bold-duotone"] = "rbxassetid://104108932969149",
	["solar_moon-bold-duotone"] = "rbxassetid://76156653465845",
	["solar_paw-bold-duotone"] = "rbxassetid://117621402193977",
	["solar_star-bold-duotone"] = "rbxassetid://137790055478286",
	sparkles = "rbxassetid://138635884129147",
	["stop-linear"] = "rbxassetid://113510191996886",
	sun = "rbxassetid://110150589884127",
	sword = "rbxassetid://124448418211665",
	trophy = "rbxassetid://131545003268773",
	user = "rbxassetid://81589895647169",
	users = "rbxassetid://115398113982385",
	["volume-cross-linear"] = "rbxassetid://108864858544993",
	["volume-linear"] = "rbxassetid://103581931632748",
	x = "rbxassetid://110786993356448",
	zap = "rbxassetid://130551565616516",
}

local function luv87(luv88: string): string?
	if not luv88 then
		return nil
	end
	return luv86.IconLibrary[luv88]
end

luv86.IconPacks = {
	{
		Name = "Cat",
		Assets = luv86.DefaultAssets,
	},
	{
		Name = "Lucide",
		Tint = true,
		Icons = {
			Logo = "cat", Paw = "paw-print", Heart = "heart", Sleeping = "moon",
			Peek = "cat", Curled = "paw-print", Sparkles = "sparkles", Pattern = "sparkles",
		},
	},
	{
		Name = "Solar",
		Tint = true,
		Icons = {
			Logo = "solar_cat-bold-duotone", Paw = "solar_paw-bold-duotone", Heart = "solar_heart-bold-duotone",
			Sleeping = "solar_moon-bold-duotone", Peek = "solar_cat-bold-duotone", Curled = "solar_paw-bold-duotone",
			Sparkles = "solar_star-bold-duotone", Pattern = "solar_star-bold-duotone",
		},
	},
	{
		Name = "Gravity",
		Tint = true,
		Icons = {
			Logo = "gravity_skull", Paw = "gravity_sparkles-fill", Heart = "gravity_heart-fill",
			Sleeping = "gravity_moon", Peek = "gravity_ghost", Curled = "gravity_sparkles-fill",
			Sparkles = "gravity_sparkles-fill", Pattern = "gravity_star-fill",
		},
	},
}


luv86.AssetScales = {
	[luv86.DefaultAssets.CrossedRifles] = 1.45,
	[luv86.DefaultAssets.Horse] = 1.45,
	[luv86.DefaultAssets.Gun] = 1.45,
	[luv86.DefaultAssets.Money] = 1.45,
	[luv86.DefaultAssets.MoneyBag] = 1.45,
	
	
	
	[luv86.DefaultAssets.Bear] = 1.2,
	[luv86.DefaultAssets.Bison] = 1.2,
	[luv86.DefaultAssets.Gator] = 1.2,
}

local function luv89(luv90: string): Enum.Font?
	local luv91, luv92 = pcall(function()
		return Enum.Font[luv90]
	end)
	if luv91 and luv92 ~= nil then
		return luv92
	end
	return nil
end
local luv93: {[string]: {string}} = {
	Medium = { "Medium", "Semibold", "" },
	Semibold = { "Semibold", "Medium", "" },
	Bold = { "Bold", "Semibold", "" },
	ExtraBold = { "ExtraBold", "Bold", "" },
}
local function luv94(luv95: string, luv96: Enum.FontWeight?): Font?
	local luv97 = "Regular"
	if luv96 then
		luv97 = tostring(luv96):match("FontWeight%.(%w+)") or "Regular"
	end
	local luv98: {string} = {}
	if luv97 ~= "Regular" then
		for luv99, luv100 in ipairs(luv93[luv97] or {}) do
			table.insert(luv98, luv100)
		end
	end
	table.insert(luv98, "")
	for luv101, luv102 in ipairs(luv98) do
		local luv103 = luv89(luv95 .. luv102)
		if luv103 then
			local luv104, luv105 = pcall(Font.fromEnum, luv103)
			if luv104 and luv105 then
				return luv105
			end
		end
	end
	return nil
end
local luv106 = { "SourceSans", "Gotham", "Roboto", "Code" }
local function luv107(luv108: string, luv109: Enum.FontWeight?, luv110: string?): Font
	local luv111 = luv94(luv108, luv109)
	if luv111 then
		return luv111
	end
	if luv110 and luv110 ~= luv108 then
		luv111 = luv94(luv110, luv109)
		if luv111 then
			return luv111
		end
	end
	for luv112, luv113 in ipairs(luv106) do
		luv111 = luv94(luv113, luv109)
		if luv111 then
			return luv111
		end
	end
	return Font.fromEnum(Enum.Font.SourceSans)
end
local function luv114(luv115: string): string?
	local luv116, luv117 = pcall(function()
		if type(syn) == "table" and type(syn.request) == "function" then
			local luv118 = syn.request({ Url = luv115, Method = "GET" })
			if luv118 and type(luv118.Body) == "string" and #luv118.Body > 0 then
				return luv118.Body
			end
		end
		if type(request) == "function" then
			local luv119 = request({ Url = luv115, Method = "GET" })
			if luv119 and type(luv119.Body) == "string" and #luv119.Body > 0 then
				return luv119.Body
			end
		end
		if type(http_request) == "function" then
			local luv120 = http_request({ Url = luv115, Method = "GET" })
			if luv120 and type(luv120.Body) == "string" and #luv120.Body > 0 then
				return luv120.Body
			end
		end
		local luv121, luv122 = pcall(function() return game:HttpGet(luv115) end)
		return luv121 and luv122 or nil
	end)
	return luv116 and luv117 or nil
end
luv86.HttpGet = luv114
local luv123 = { "Display", "Body", "Medium", "Semibold", "Bold", "Value", "Mono" }
local function luv124(luv125: {[string]: any}): {[string]: Font}
	local luv126: {[string]: Font} = {}
	local luv127: {[string]: string} = luv125.Roles or {}
	local luv128: string = luv125.Fallback or "SourceSans"
	for luv129, luv130 in ipairs(luv123) do
		luv126[luv130] = luv107(luv127[luv130] or luv128, Enum.FontWeight.Regular, luv128)
	end
	return luv126
end
local luv131: { { Name: string, Build: () -> ({[string]: Font}) } }? = nil
local luv132 = {
	{ Name = "Neo Gothic", Fallback = "Gotham", Roles = { Display = "GothamBlack", Body = "Gotham", Medium = "GothamMedium", Semibold = "GothamBold", Bold = "GothamBlack", Value = "GothamBold", Mono = "RobotoMono" } },
	{ Name = "Clean Sans", Fallback = "Roboto", Roles = { Display = "GothamBold", Body = "Roboto", Medium = "Roboto", Semibold = "GothamBold", Bold = "GothamBlack", Value = "Roboto", Mono = "RobotoMono" } },
	{ Name = "Slim Sans", Fallback = "SourceSans", Roles = { Display = "SourceSansLight", Body = "SourceSansLight", Medium = "SourceSans", Semibold = "SourceSans", Bold = "SourceSansBold", Value = "SourceSansLight", Mono = "RobotoMono" } },
	{ Name = "Bangers", Fallback = "Oswald", Roles = { Display = "Bangers", Body = "Oswald", Medium = "Oswald", Semibold = "Bangers", Bold = "Bangers", Value = "Oswald", Mono = "Code" } },
	{ Name = "Editorial", Fallback = "Garamond", Roles = { Display = "Bodoni", Body = "Garamond", Medium = "Garamond", Semibold = "Bodoni", Bold = "Bodoni", Value = "Garamond", Mono = "Code" } },
	{ Name = "Tech", Fallback = "TitilliumWeb", Roles = { Display = "Michroma", Body = "TitilliumWeb", Medium = "TitilliumWeb", Semibold = "Michroma", Bold = "Michroma", Value = "TitilliumWeb", Mono = "Code" } },
	{ Name = "Marker", Fallback = "PatrickHand", Roles = { Display = "PermanentMarker", Body = "PatrickHand", Medium = "PatrickHand", Semibold = "PermanentMarker", Bold = "PermanentMarker", Value = "PatrickHand", Mono = "Code" } },
	{ Name = "Pixel Arcade", Fallback = "Code", Roles = { Display = "Arcade", Body = "Code", Medium = "Code", Semibold = "Arcade", Bold = "Arcade", Value = "Code", Mono = "Code" } },
	{ Name = "Poster", Fallback = "Oswald", Roles = { Display = "LuckiestGuy", Body = "Oswald", Medium = "Oswald", Semibold = "LuckiestGuy", Bold = "LuckiestGuy", Value = "Oswald", Mono = "Code" } },
	{ Name = "Creep", Fallback = "IndieFlower", Roles = { Display = "Creepster", Body = "IndieFlower", Medium = "IndieFlower", Semibold = "Creepster", Bold = "Creepster", Value = "IndieFlower", Mono = "Code" } },
	{ Name = "Elegant", Fallback = "Merriweather", Roles = { Display = "JosefinSans", Body = "Merriweather", Medium = "Merriweather", Semibold = "JosefinSans", Bold = "JosefinSans", Value = "Merriweather", Mono = "Code" } },
	{ Name = "Typewriter", Fallback = "SpecialElite", Roles = { Display = "SpecialElite", Body = "SpecialElite", Medium = "SpecialElite", Semibold = "SpecialElite", Bold = "SpecialElite", Value = "SpecialElite", Mono = "Code" } },
	{ Name = "Terminal", Fallback = "Code", Roles = { Display = "Code", Body = "Code", Medium = "Code", Semibold = "Code", Bold = "Code", Value = "Code", Mono = "Code" } },
	{ Name = "Handwriting", Fallback = "Kalam", Roles = { Display = "Kalam", Body = "Kalam", Medium = "Kalam", Semibold = "Kalam", Bold = "Kalam", Value = "Kalam", Mono = "Code" } },
	{ Name = "Cyber", Fallback = "Jura", Roles = { Display = "SciFi", Body = "Jura", Medium = "Jura", Semibold = "SciFi", Bold = "SciFi", Value = "Jura", Mono = "Michroma" } },
	{ Name = "Rounded", Fallback = "FredokaOne", Roles = { Display = "FredokaOne", Body = "Nunito", Medium = "Nunito", Semibold = "FredokaOne", Bold = "FredokaOne", Value = "Nunito", Mono = "Code" } },
	{ Name = "Gothic", Fallback = "GrenzeGotisch", Roles = { Display = "GrenzeGotisch", Body = "Garamond", Medium = "Garamond", Semibold = "GrenzeGotisch", Bold = "GrenzeGotisch", Value = "Garamond", Mono = "Code" } },
}
local function luv133()
	if luv131 then
		return luv131
	end
	luv131 = {}
	for luv134, luv135 in ipairs(luv132) do
		table.insert(luv131, { Name = luv135.Name, Build = function()
			return luv124(luv135)
		end })
	end
	return luv131
end
local function luv136()
	return luv124(luv132[7])
end
local luv137 = luv136()
local luv138: {[Font]: string} = {}
for luv139, luv140 in pairs(luv137) do
	luv138[luv140] = luv139
end

local luv141 = {
	Window = 0.32,
	Panel = 0.46,
	Card = 0.5,
	Control = 0.46,
	Tile = 0.58,
	Popup = 0.34,
	
	
	Inner = 0.6,
	TabSelected = 0.4,
}

local luv142 = 3

local luv143 = 34
local luv144 = 2
local luv145 = 30
local luv146 = 208

local luv147 = 12

local luv148 = {
	Background = Color3.fromRGB(12, 12, 14),
	Surface = Color3.fromRGB(24, 24, 27),
	SurfaceHover = Color3.fromRGB(36, 36, 40),
	Selected = Color3.fromRGB(46, 46, 51),
	Border = Color3.fromRGB(94, 94, 102),
	Divider = Color3.fromRGB(46, 46, 51),
	Text = Color3.fromRGB(244, 244, 246),
	MutedText = Color3.fromRGB(166, 166, 174),
	FaintText = Color3.fromRGB(110, 110, 120),
	Accent = Color3.fromRGB(244, 244, 246),
	AccentSoft = Color3.fromRGB(255, 255, 255),
	Track = Color3.fromRGB(52, 52, 58),
	Danger = Color3.fromRGB(224, 96, 102),
	Shadow = Color3.fromRGB(0, 0, 0),
	White = Color3.fromRGB(255, 255, 255),
	Black = Color3.fromRGB(0, 0, 0),
	Fonts = luv137,
}

local luvcatttMobileUi = (luv18.Kind == "Phone" or luv18.Kind == "Tablet" or luv18.Kind == "Foldable")
local luvcatttFontScale = luvcatttMobileUi and 1.62 or 1.26
local luvcatttLangEntries = {}
local luvcatttLang = "zh"
local luvcatttLangRefresh: ((string) -> ())? = nil
local luvcatttGenv = getgenv and getgenv() or {}
luvcatttGenv.__LuvcatLangEntries = luvcatttLangEntries
if luvcatttGenv.__LuvcatLang == "en" or luvcatttGenv.__LuvcatLang == "zh" then
	luvcatttLang = luvcatttGenv.__LuvcatLang
end
function luvcatttPair(zh: string, en: string)
	return { __bilingual = true, Zh = zh, En = en }
end
local function luvcatttText(luvcatttV: any): any
	if type(luvcatttV) == "table" and luvcatttV.__bilingual then
		return (luvcatttLang == "en") and luvcatttV.En or luvcatttV.Zh
	end
	return luvcatttV
end
function luvcatttSetLang(lang: string)
	luvcatttLang = (lang == "en") and "en" or "zh"
	luvcatttGenv.__LuvcatLang = luvcatttLang
	for i = 1, #luvcatttLangEntries do
		local E = luvcatttLangEntries[i]
		if E.Inst and E.Inst.Parent then
			(E.Inst :: any)[E.Prop] = (luvcatttLang == "en") and E.En or E.Zh
		end
	end
	if luvcatttLangRefresh then
		luvcatttLangRefresh(luvcatttLang)
	end
end
local function luv149(luv150: string, luv151: {[string]: any}?, luv152: {Instance}?): Instance
	local luv153 = Instance.new(luv150)
	
	
	
	
	
	if luv153:IsA("GuiBase2d") then
		(luv153 :: any).AutoLocalize = false
	end
	local luv154: Instance? = nil
	for luv155, luv156 in pairs(luv151 or {}) do
		if luv155 == "Parent" then
			luv154 = luv156
		elseif (luv155 == "Name" or luv155 == "Description" or luv155 == "Text" or luv155 == "PlaceholderText" or luv155 == "ButtonText" or luv155 == "EmptyText") and type(luv156) == "table" and luv156.__bilingual then
			(luv153 :: any)[luv155] = (luvcatttLang == "en") and luv156.En or luv156.Zh
			if luv155 ~= "Name" and luv155 ~= "Description" then
				table.insert(luvcatttLangEntries, { Inst = luv153, Zh = luv156.Zh, En = luv156.En, Prop = luv155 })
			end
		else
			(luv153 :: any)[luv155] = luv156
		end
	end
	if luv153:IsA("TextLabel") or luv153:IsA("TextButton") or luv153:IsA("TextBox") then
		local luvcatttTs = (luv153 :: any).TextSize
		if type(luvcatttTs) == "number" then
			(luv153 :: any).TextSize = math.floor(luvcatttTs * luvcatttFontScale + 0.5)
		end
	end
	for luv157, luv158 in ipairs(luv152 or {}) do
		luv158.Parent = luv153
	end
	if luv154 then
		luv153.Parent = luv154
	end
	return luv153
end

local luv159 = {
	InnerStroke = (function(): boolean
		local luv160 = pcall(function()
			local luv161 = Instance.new("UIStroke")
			luv161.BorderStrokePosition = Enum.BorderStrokePosition.Inner
			luv161:Destroy()
		end)
		return luv160
	end)(),
	Shadow = (function(): boolean
		local luv162 = pcall(function()
			Instance.new("UIShadow"):Destroy()
		end)
		return luv162
	end)(),
}

local function luv163(luv164: number): UICorner
	return luv149("UICorner", { CornerRadius = UDim.new(0, luv164) }) :: UICorner
end

local function luv165(luv166: GuiObject, luv167: number, luv168: number, luv169: number, luv170: number): Instance?
	if not luv159.Shadow then
		return nil
	end
	return luv149("UIShadow", {
		BlurRadius = UDim.new(0, luv167 * 0.72),
		Spread = UDim2.fromOffset(luv168, luv168),
		Offset = UDim2.fromOffset(0, luv170),
		Color = luv148.Shadow,
		Transparency = math.clamp(luv169 + 0.16, 0, 1),
		Parent = luv166,
	})
end

local function luv171(luv172: Color3?, luv173: number?, luv174: boolean?): UIStroke
	local luv175 = luv172 or luv148.Border
	local luv176 = luv173 or 0
	local luv177 = luv149("UIStroke", {
		Color = luv175,
		Thickness = 1,
		Transparency = luv174 and 0 or luv176,
		Enabled = false,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}) :: UIStroke

	
	
	if luv159.InnerStroke then
		luv177.BorderStrokePosition = Enum.BorderStrokePosition.Inner
	end

	if luv174 then
		luv149("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(luv175, luv175),
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, luv176),
				NumberSequenceKeypoint.new(0.55, math.clamp(luv176 + 0.14, 0, 1)),
				NumberSequenceKeypoint.new(1, math.clamp(luv176 + 0.22, 0, 1)),
			}),
			Parent = luv177,
		})
	end

	return luv177
end

local function luv178(luv179: number, luv180: number, luv181: number, luv182: number): UIPadding
	return luv149("UIPadding", {
		PaddingTop = UDim.new(0, luv179),
		PaddingRight = UDim.new(0, luv180),
		PaddingBottom = UDim.new(0, luv181),
		PaddingLeft = UDim.new(0, luv182),
	}) :: UIPadding
end

local function luv183(luv184: number): UIListLayout
	return luv149("UIListLayout", {
		Padding = UDim.new(0, luv184),
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
	}) :: UIListLayout
end

local function luv185(luv186: Color3, luv187: Color3, luv188: number?): UIGradient
	local luv189 = luv186:Lerp(luv187, 0.24)
	local luv190 = luv186:Lerp(luv187, 0.76)
	return luv149("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, luv189),
			ColorSequenceKeypoint.new(1, luv190),
		}),
		Rotation = luv188 or 90,
	}) :: UIGradient
end

local function luv191(): UIGradient
	return luv149("UIGradient", {
		Rotation = 25,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(118, 120, 126)),
			ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(150, 152, 158)),
			ColorSequenceKeypoint.new(0.8, Color3.fromRGB(240, 240, 244)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(118, 120, 126)),
		}),
	}) :: UIGradient
end

local function luv192(luv193: Instance, luv194: number | UDim, luv195: number, luv196: number)
	local luv197: UDim = if type(luv194) == "UDim" then luv194 else UDim.new(0, luv194 :: number)
	return luv149("Frame", {
		Name = "Divider",
		AnchorPoint = Vector2.new(0, luv197.Scale),
		Position = UDim2.new(0, luv195, luv197.Scale, luv197.Offset),
		Size = UDim2.new(1, -(luv195 + luv196), 0, 1),
		BackgroundColor3 = luv148.Divider,
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		LayoutOrder = 1,
		Parent = luv193,
	}) :: Frame
end

local luv198: {Instance} = {}
local luv199 = false

local luv200: {[string]: boolean} = {}

local luv201: {() -> ()} = {}

local luv202: {[string]: EnumItem} = {}

local function luv203(luv204: string): boolean
	local luv205 = luv202[luv204]
	return luv205 ~= nil and luv205 == Enum.AssetFetchStatus.Success
end

local function luv206(luv207: Instance, luv208: () -> ())
	table.insert(luv198, luv207)
	table.insert(luv201, luv208)
	if luv199 then
		return
	end
	luv199 = true
	task.defer(function()
		while #luv198 > 0 do
			local luv209 = luv198
			local luv210 = luv201
			luv198 = {}
			luv201 = {}
			
			
			
			local luv211 = pcall(function()
				luv8:PreloadAsync(luv209, function(luv212, luv213)
					if type(luv212) == "string" then
						luv202[luv212] = luv213
					end
				end)
			end)
			if not luv211 then
				pcall(function()
					luv8:PreloadAsync(luv209)
				end)
			end
			for luv214, luv215 in ipairs(luv210) do
				pcall(luv215)
			end
		end
		luv199 = false
	end)
end

type FallbackEntry = {
	Image: ImageLabel,
	Fallback: TextLabel,
	Id: string,
	Start: number,
}

local luv216: {FallbackEntry} = {}
local luv217 = false

local function luv218(luv219: GuiObject): boolean
	local luv220: Instance? = luv219
	while luv220 and not luv220:IsA("ScreenGui") do
		if luv220:IsA("GuiObject") and not luv220.Visible then
			return false
		end
		luv220 = luv220.Parent
	end
	if luv220 and luv220:IsA("ScreenGui") and not luv220.Enabled then
		return false
	end
	return luv220 ~= nil
end

local function luv221(luv222: ImageLabel): boolean
	if luv222.IsLoaded then
		return true
	end
	
	
	if luv203(luv222.Image) then
		return true
	end
	local luv223, luv224 = pcall(function()
		return luv222.ContentImageSize
	end)
	return luv223 and type(luv224) == "Vector2" and luv224.Magnitude > 0
end

local luv225 = 30

local function luv226()
	if luv217 then
		return
	end
	luv217 = true
	task.spawn(function()
		while #luv216 > 0 do
			local luv227 = os.clock()
			
			for luv228 = #luv216, 1, -1 do
				local luv229 = luv216[luv228]
				local luv230 = luv229.Image
				local luv231 = false

				if not luv230.Parent then
					luv231 = true
				elseif luv221(luv230) then
					if luv229.Fallback.Parent then
						luv229.Fallback.Visible = false
					end
					luv231 = true
				elseif not luv218(luv230) then
					
					
					
					if luv229.Fallback.Parent and luv229.Fallback.Visible then
						luv229.Fallback.Visible = false
					end
					luv229.Start = luv227
				else
					local luv232 = luv227 - luv229.Start
					if luv232 > luv147 then
						if luv229.Fallback.Parent and not luv229.Fallback.Visible then
							luv229.Fallback.Visible = true
						end
						luv200[luv229.Id] = true
					end
					
					
					
					
					
					if luv232 > luv225 then
						if luv229.Fallback.Parent then
							luv229.Fallback.Visible = false
						end
						luv231 = true
					end
				end

				if luv231 then
					table.remove(luv216, luv228)
				end
			end
			
			
			task.wait(1)
		end
		luv217 = false
	end)
end

local function luv233(luv234: ImageLabel, luv235: TextLabel, luv236: string)
	table.insert(luv216, {
		Image = luv234,
		Fallback = luv235,
		Id = luv236,
		Start = os.clock(),
	})
	luv226()
end

local function luv237(luv238: Instance, luv239: {[string]: any}, luv240: string?, luv241: string): GuiObject
	
	
	local luv242: {[string]: any} = {}
	for luv243, luv244 in pairs(luv239) do
		luv242[luv243] = luv244
	end

	if luv240 and luv240 ~= "" then
		local luv245 = {
			Name = (luv242.Name or "Image") .. "Fallback",
			AnchorPoint = luv242.AnchorPoint or Vector2.zero,
			Position = luv242.Position or UDim2.fromOffset(0, 0),
			Size = luv242.Size or UDim2.fromScale(1, 1),
			Rotation = luv242.Rotation or 0,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			FontFace = luv137.Display,
			Text = luv241,
			TextColor3 = luv148.FaintText,
			TextTransparency = luv242.TextTransparency or 0,
			TextSize = luv242.TextSize or 18,
			TextXAlignment = luv242.TextXAlignment or Enum.TextXAlignment.Center,
			TextYAlignment = luv242.TextYAlignment or Enum.TextYAlignment.Center,
			Visible = false,
			ZIndex = luv242.ZIndex or 1,
			Parent = luv238,
		}
		luv242.TextTransparency = nil
		luv242.TextSize = nil
		luv242.TextXAlignment = nil
		luv242.TextYAlignment = nil
		luv242.TextColor3 = nil
		luv242.FontFace = nil
		luv242.TextWrapped = nil
		luv242.Image = luv240
		luv242.ScaleType = luv242.ScaleType or Enum.ScaleType.Fit
		luv242.BackgroundTransparency = 1
		luv242.Parent = luv238
		
		
		
		
		
		local luv246 = luv86.AssetScales[luv240]
		if luv246 then
			local luv247 = luv242.Size or UDim2.fromScale(1, 1)
			local luv248 = luv242.Position or UDim2.fromOffset(0, 0)
			local luv249 = luv242.AnchorPoint or Vector2.zero
			luv242.AnchorPoint = Vector2.new(0.5, 0.5)
			luv242.Position = UDim2.new(
				luv248.X.Scale + luv247.X.Scale * (0.5 - luv249.X),
				luv248.X.Offset + luv247.X.Offset * (0.5 - luv249.X),
				luv248.Y.Scale + luv247.Y.Scale * (0.5 - luv249.Y),
				luv248.Y.Offset + luv247.Y.Offset * (0.5 - luv249.Y)
			)
		end

		local luv250 = luv149("ImageLabel", luv242) :: ImageLabel
		if luv246 then
			luv149("UIScale", { Scale = luv246, Parent = luv250 })
		end
		
		
		
		
		if luv241 and luv241 ~= "" then
			local luv251 = luv149("TextLabel", luv245) :: TextLabel

			
			
			
			
			
			
			
			
			
			
			
			
			
			local function luv252()
				if luv251.Parent and luv221(luv250) then
					luv251.Visible = false
				end
			end
			luv250:GetPropertyChangedSignal("IsLoaded"):Connect(luv252)
			luv206(luv250, luv252)
			luv233(luv250, luv251, luv240)
		end
		return luv250
	end
	luv242.ImageTransparency = nil
	luv242.ImageColor3 = nil
	luv242.ScaleType = nil
	luv242.BackgroundTransparency = 1
	luv242.BorderSizePixel = 0
	luv242.FontFace = luv137.Display
	luv242.Text = luv241
	luv242.TextColor3 = luv148.FaintText
	luv242.TextTransparency = luv242.TextTransparency or 0
	luv242.Parent = luv238
	return luv149("TextLabel", luv242) :: TextLabel
end

local function luv253(luv254: Instance, luv255: {[string]: any}, luv256: {[string]: any}, luv257: string, luv258: string): GuiObject
	local luv259 = luv256[luv257]
	if not luv259 and luv257 == "Logo" then
		luv259 = luv256.Logo or luv256.RowIcon
	elseif not luv259 and luv257 == "Curled" then
		luv259 = luv256.RowIcon
	elseif not luv259 and luv257 == "Sleeping" then
		luv259 = luv256.CornerCat
	end
	local luv260 = luv237(luv254, luv255, luv259, luv258)
	luv260:SetAttribute("__iconRole", luv257)
	luv260:SetAttribute("__iconGlyph", luv258)
	local luv261 = luv254 and luv254:FindFirstChild(luv260.Name .. "Fallback")
	if luv261 and luv261:IsA("TextLabel") then
		luv261:SetAttribute("__iconFallbackOnly", true)
		luv261:SetAttribute("__iconRole", luv257)
		luv261:SetAttribute("__iconGlyph", luv258)
	end
	return luv260
end

local function luv262(luv263: Instance, luv264: {[string]: any})
	
	
	
	local luv265 = {
		{0.10, 0.63, 20, 0.93}, {0.31, 0.87, 16, 0.94}, {0.55, 0.74, 22, 0.93},
		{0.86, 0.66, 18, 0.94}, {0.93, 0.91, 14, 0.95},
	}
	for luv266, luv267 in ipairs(luv265) do
		local luv268 = luv253(luv263, {
			Name = "Pattern" .. luv266,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(luv267[1], luv267[2]),
			Size = UDim2.fromOffset(luv267[3], luv267[3]),
			ImageTransparency = luv267[4],
			TextTransparency = luv267[4],
			TextSize = luv267[3],
			ZIndex = 1,
		}, luv264, "Paw", "✦")
		luv268.Rotation = (luv266 % 2 == 0) and 12 or -10
	end
end

local function luv269(luv270: GuiObject, luv271: any)
	if type(luv271) ~= "Font" then
		return
	end
	local luv272 = luv138[luv271]
	if luv272 then
		luv270:SetAttribute("__fontRole", luv272)
	end
end

local function luv273(luv274: {[string]: any}): TextLabel
	local luv275 = {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		FontFace = luv137.Body,
		TextColor3 = luv148.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
	}
	for luv276, luv277 in pairs(luv274) do
		luv275[luv276] = luv277
	end
	local luv278 = luv149("TextLabel", luv275) :: TextLabel
	luv269(luv278, luv275.FontFace)
	return luv278
end

local function luv279(luv280: {[string]: any}, luv281: {Instance}?): TextButton
	local luv282 = {
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		FontFace = luv137.Body,
		Text = "",
		TextColor3 = luv148.Text,
		TextSize = 14,
	}
	for luv283, luv284 in pairs(luv280) do
		luv282[luv283] = luv284
	end
	local luv285 = luv149("TextButton", luv282, luv281) :: TextButton
	luv269(luv285, luv282.FontFace)
	return luv285
end

local function luv286(luv287: number): number
	local luv288 = tostring(luv287)
	if string.find(luv288, "e", 1, true) or string.find(luv288, "inf", 1, true) then
		return 0
	end
	local luv289 = string.find(luv288, ".", 1, true)
	if not luv289 then
		return 0
	end
	return #luv288 - luv289
end

local function luv290(luv291: number, luv292: number, luv293: number): number
	if luv293 <= 0 then
		return luv291
	end
	local luv294 = math.floor(((luv291 - luv292) / luv293) + 0.5)
	local luv295 = luv292 + (luv294 * luv293)
	local luv296 = math.max(luv286(luv293), luv286(luv292))
	if luv296 > 0 then
		return tonumber(string.format("%." .. luv296 .. "f", luv295)) or luv295
	end
	return luv295
end

local luv297 = {
	Tap = "UklGRtwBAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YbgBAAB/gIGAfnp5gomFgHpxdImSh390Z3STmIh8a156n5yGeGBZhauchHFTWJS0moBoRl6muJV8XkRtsLCNd1dIfrWnh3JRUI21noJtTVubspV+Z0xopa2Oe2BOdquliHdbU4StnYRyV1uRrJaAbVVmmqiPfWhVcaGiiXpjWH2lnIV3X16IpZWCc11lkaOPf29cb5ifinxqXXidmYZ6Z2GCnpSCd2Rnip2OgHRjbpGain5wY3WVloZ8bWV9l5KDemtphJeNgXdpboqWiX91aXSPk4Z9cmp6kZCDfHBsgJKMgXpvcIWRiYB4bnSJj4Z+dm95jI2DfXVwfo2KgXxzcoKNh4B7c3WFjIV/eXN5h4qDfnh0fImIgX13dX+JhoB9d3eCiIR/fHd5hIeCf3t3fIWGgX56eH6GhIB+enmAhYOAfXp7goWCf316fIKEgX98en6Dg4B+fHt/g4J/fnx8gIKBf358fYGCgH9+fH6BgYB/fn1/gYF/f359f4GAf39+foCAgH9+fn6AgH9/fn5/gIB/f39+f4B/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/fw==",
	ToggleOn = "UklGRvQCAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YdACAAB/gIGBg4SBe3d3d3V3gouNjI+NgHBrbWtqeI+ZlpibjG9gYmJdbI6joaGnl3BWV1hSZJCrqKasmGxTV1hTaparpaeqjWJTWlZXeqKpo6mheFdXWlRnk6mkpaeJYFZcVl+HpqWjqJBlVlxYXYOkpKKnkGZXXVhfhqWjoqWKYVleWGaQpqCkoHxbXF1adp2kn6WSaVpfWmSNpJ+innlbXl1df6Cgn6KEYF1gXHecoZ6iiWNdYVx0mqCdoYljXmFdd5yfnaCEYWBhYH+enZ6ceV9jYGaLoJqfkmxfZF90mJ2bnYFiY2JliJ6ZnpFrYWVheZqam5l3YWZhcJScmZt/Y2Zja46cmJyEZWZkaYybl5uFZmZlaoyalpqDZmdlbI+Zlpl+ZWhlcpOXl5V1ZWllfJeVmI1tZ2hqiJiUl4Bnamd1k5WWkHBoamqGl5OWf2hraHiUk5aLbWpqb42Vk5J1aWxrhZWSlHxpbWp/lJGUgWptanuTkZSEbG1reZKQk4Vsbmt5kZCThG1vbHuRj5KBbG9sf5GPkX1tcG6EkY+Pd25vcYqPj4pxcG54jo2QgW9xb4KPjY54b3B0i42OhnFyb36OjI15cHF0ioyNhHFzcYGNi4t3cnJ4jIuNfnFzc4eLjIVzdHKBjIqJdnRzfIuJi3pzdHmKiYt9c3V3iImKf3R1doeJioB0dnaGiYmBdXZ2hoiJgXV2d4aIiX91d3iGh4h+dnd6h4aIfHd3fIeGhnp4d3+HhoR4eHeChoaBeHl5hYWGfXh4fYaFhHp5eYGFhYB5enuEhIV8enl/hYSCenp6g4SEfXp6f4SDgXp7e4ODg317e3+Dg4B7e3yDgoJ8fHuBgoJ+fHx/goKAfHx9goGBfX18gYGBfn19f4GBf319f4GBgH19foGAgH5+foCAgH5+foCAgH5+foCAgH9+fn+AgH9/f39/f39/f39/f39/f38=",
	ToggleOff = "UklGRvQCAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YdACAAB/gIGCgXx6eXiAiIiKhnZxcnCAkI+SjHJpa2d8l5ealnNgZF5xmqGfo35ZW1dfkaulrJRfVFhTeKeoqKd4VFlVXpGrpKqZZVRaVGyeqaSqjFxXWlV3o6akqIRaWFpXe6SlpKeEW1lbV3iipaKnil9YXVdvm6ahp5VoWF5YY46moaSgelpcXFp4nqSgpZJpWV9aYYijoKGjh2JbYFpoj6OfoaCCYFxgW2qPo56goIRiXWFcZomhnp6hjWpdYl9gfJugnKCZeWBgYl5rjKCdnKCObl5jYl9zk5+bnJ6Ja19kYmF1k56am52LbmBkZGFwjZ2amZ2Td2NjZmJngJecmJuah21iZmZiboeampebmINrY2dmY2+HmZmWmZiGbmRnaGRrgJSZlpeZj3loZmlnZnKIl5eUl5eKdWdnamhndImWlpSWl4x4aWhraWdvgpKWk5OWkoJxaGpsaWl0hpOVkpOVkIFxaWtta2pzg5CUkpGUkoh4bGttbWtteIiSk5CQk5CGd21sbm5sbXaEj5KQj5GRi35ybW5wb21weoaPkY+OkJCLf3RubnBwbm92gYuPj42Nj46IfXRvcHFxcHB1f4iOjoyMjY6Lg3pzcHFzcnFxdn6HjI2Mi4yNjIZ/d3Jyc3RzcnN3foaKjIuKiouLiIN8dnNzdHV0c3R3fYSIioqJiImKiYaBe3d1dXZ2dnV1d3uAhYiJiIeHiImIhoJ+eXd2dnd3d3Z2eHt/g4aHh4eGhoeHh4WCf3t5eHd4eXl4eHh5e36Bg4WGhoWFhYWFhYWDgX58enl5eXp6enp5enp8foCCg4SEhIODg4OEhIODgoB+fXx7e3t7fHx8e3t7e3x9fn+AgYKCgoKCgoKCgoKCgoGBgH9/fn19fX19fX19fX19fX19fX5+fn9/gICAgICAgICAgICAgICAgICAgH9/f39/f39/f39/f39/f39/f38=",
	Confirm = "UklGRuQDAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YcADAAB/gIKBf3x7fH5/f4GEhoN8dXZ9hod/dneCkJKDbWFpf5SZkIR8d3Jra3iPoqCIaltkfZGUh3p4gIeEeXF0f4eHgH6Ei4l5ZmFxj6Siim5gZneFioqLjIh7a2ZxhpaUhHNwfIqLfm9reIuVkIN3dHZ2dXiElZ2SeGBbbYmbmYh4c3h8fHh6gouNhHh0e4WGfHBvfZKckXpmY3CDjo+Lh4N8cWhsfZOck31raneGioN5eICKi4J3c3d+gH5+hY+QhG9hZnyUnpSAcGxze3+BhIuNh3lub3uJjIN4dX6Lj4Rzam9+jJCLgn17d3FweImYmYhyZGl6i5CIfnt+goB6dnmBh4V/e3+Gh35xa3SHl5eIdWpteIKGh4iJhnxwa3ODkZGFd3N5hIeBd3R7hoyJgXp5enp4eYGMk458a2VwhJKTiHx3eHt7enyDiYqCeXV6g4aBeHR8iZCMfXBtdYGIiYeFgn52b3F8jJSPgHFud4KHhH58gIWFgHl4e4CBfn2BiIqEd2xue4uTjoF2cnZ7foCDiImFe3Jye4aKhXx4fISIg3lzdX6HiYaBfn17d3V5hI+Qh3htb3qGi4eBfX5/fnt5fIKGhH57fYKFgHhzd4KMjoZ6c3R6gIOEhYaEfnVydoGKjIV7dnmAg4F8en2DhoR/fHx9fXx7f4aLiX90b3WBiouGfnp6fHx8foKGhoF6d3qAhIJ8eXyDiIZ/d3V5gISFg4KBf3p2dn2GjImBd3R5f4SDgH5/gYF+e3t+gYF/fX+DhYN8dnV8hYqIgXt4enx+gIKEhYN9d3d8g4aEf3t8gIOBfXp7f4OEgoB/fn17enuBh4iEfHZ2e4KFhIF+fn5+fHx+gYOCf3x9gIKBfXp7gIWGg315enx/gYGCg4J/enh6f4WGg357e36BgH59foGCgX99fn9/fn1+gYSEgHp4en+EhYJ/fX19fX1+gYODgH17fH+BgX99fYCCgn98e31/gYGBgIB/fXt7foGEhIB8e3x/gYGAf3+Af359fX+AgH9+foCBgX58fH6Bg4KAfn19fn9/gIGBgH58fH6AgoF/fn5/gIB/fn5/gICAf39/f359fn+BgoF+fHx+gIGBgH9/f35+fn+AgIB/fn5/gIB/fn5/gIGAf35+fn9/f4CAgH9+fX5/gIGAf35+f39/f39/f39/f39/f39/f39/gIB/fn5+f4CAf39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f38=",
	Notify = "UklGRmQLAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YUALAAB/gIGAf3x4eoOJh4F8dG95jJKKgHZpaYGZmIl8bF1pj6SZhXVfVXOhrJaAa1BThrOtj3leR2Cbt6OHcVNKdKqzl39nTFOJs6uOeF1JY521oIVwU0x3q7GVfmZMVoyzqIx3XEpnn7SdhG9TTnusrpN9ZU1aj7KlinZbTGqgspuDblNRfqyskXxkTV2RsaOJdVtNbqKwmYJtU1SBrKmPe2ROYJSwoId0Wk9xo66WgWxTVoSsp456Y09jlq+ehnNaUXSjrJSAa1NZh6uljHliUWaXrZyFclpTd6Sqkn9qVFyJq6KKeGJSapmsmYRyWlV6pKeRfmpVX4yqoIl4YVNtmqqXgnFaWH2lpY99aVVijqmeiHdhVXCbqJWBcFpagKSjjXxoVmSQqJuGdmFXcpymk4FvW12CpKGLe2hXZ5GnmYV1YVl1naSRgG9bX4Wkn4p7aFlqk6WXhHVhW3idoo9/blxhh6OciXpnWm2UpJWDdGFdep2hjn5uXGSJopqHeWdbb5Wik4J0YV99nZ+MfW1dZoqhmIZ5Z11ylqGRgXNhYX+dnYt9bV5pjKCWhXhnXnSWn5CBc2JjgZ2biXxtX2uNn5SEeGdgd5edjoByYmWDnJmIfG1gbo6ek4N3Z2J5l5uMf3JjZ4Sbl4d7bGJwj5yRgndnZHuXmot/cmRphpuVhntsY3KQm4+CdmhlfZaYin5yZWuHmpOFem1kdJCZjoF2aGd+lpaIfXFmboiZkYR6bWZ2kJiMgHZpaYCWlId9cWdwiZeQg3ptZ3iRlouAdmlrgZWThn1xaHGKlo6CeW1pepCUiX92am2DlJGFfHFpc4qVjIJ5bmt7kJOIf3Vrb4STj4R8cmp1i5OLgXlubH2QkYd+dWxxhZKOg3xybHeLkoqBeW9ufo+Qhn52bXKFkYyDfHJteIuQiIB5b29/j46FfnZudIaQi4J7c296i4+HgHlwcYCOjYR+dm92ho+JgXtzcHuLjoZ/eXFzgY2Lg312cHeGjYiBe3RxfIqMhX95cnSCjIqDfXZyeIaMh4B7dHN9iouEf3lzdoKLiIJ9d3N6houGgHt1dH6JiYN/eXR3g4qHgX13dHuGioWAe3Z2f4iIg356dXiDiYaBfXh1fIaIhH98d3eAh4eCfnp2eoOIhYB9eXd9hYeDf3x4eICGhYF+end7g4aEgH15eH2FhoJ/fHl6gIWEgX57eXyChYOAfXp5foSEgX98enuAhIOAfnt6fYKEgn99e3p/g4OBf317fICDgoB+fHt9goOBf358fH+CgoB/fXx9gIKBgH59fH6BgoB/fn19f4GBgH9+fX6AgYB/f359foCBgH9+fn5/gIB/f35+foCAgH9/fn5/gIB/f39+f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f4CAf315foaFf3lzfYyKgHdsepKPgnVmdZeWg3NfcJuchXJaap6jiHJUY6Cri3JQW6CwjnNRWJyxkHVTVZiykndVU5OzlHlYUY+zl3paT4qzmXxdToWym35fTYGynX9iTHywn4FkTHevoYJnTXOtpIRpTW6rpYZrTmqop4dtT2alqYlwUGOiq4tyUl+frIxzVFybrY51VlqXrpB3WFeTrpJ5WlWPr5R6XFSLrpZ8X1KGrph9YVGCrZp/Y1F+rJyAZlF5q56CaFF1qqCDalFxqKKEbFJtpaOGblNqo6WHcFRmoKaJclZjnaeLdFdgmqiMdllelqmOd1tckqqQeV1aj6qRel9Yi6qTfGFXh6qVfWNWg6mXfmVVf6mZgGdVe6eagWlVd6acgmtVdKSehG1WcKKfhW9XbaChhnFYap6iiHNZZ5ujiXRbZJikinZcYpWljHheYJKljXlgXo6mj3phXIumkXxjW4emkn1lWoSllH5nWoCllX9pWX2kl4BrWXmimYFtWnahmoNvWnOfm4RwW3CdnYVyXG2bnoZ0XWqZn4d1XmiWoIl3X2aUoYp4YWSRoYt5YmKOoY16ZGGLoo58Zl+HopB9aF+EoZF+aV6BoZJ/a15+oJSAbV57n5WBbl54npeCcF51nJiDcl9ympmEc19wmZqFdGBtl5uGdmFrlJyHd2NpkpyIeGRoj52KeWVmjZ2Le2dlip2MfGhkh52NfWpjhZ2Ofmtigp2Qf21if5yRf25ifJuSgHBiepqTgXFid5mUgnNjdZeVg3Rjc5aWhHVkcJSXhXdlbpKYhnhmbZCYh3lna46ZiHpoaoyZiXtqaYmZinxraIeZi31sZ4WZjH5uZoKZjX5vZoCYjn9wZn6Xj4ByZnuXkIFzZnmWkYF0Z3eUkoJ1Z3WTk4N2aHORk4R4aXGQlIV5aXCOlIV5am+MlYZ6bG2KlYd7bWyIlYh8bmyGlYl9b2uElYp+cGqClYp+cWqAlIt/cmp+lIyAc2p8k42AdWp7ko6Bdmt5kY6Bd2t3kI+CeGx2j5CDeWx0jZCDeW1zjJGEem5yipGFe29xiZGFfHBwh5GGfHFvhpGHfXJvhJGHfnJugpGIfnNugZCJf3Ruf5CJf3VufY+KgHZufI+LgHdue46LgXhveY2MgXlveIyMgnpwd4uMgnpwdoqNg3txdYmNg3xydIeNhHxzc4aNhH1zc4WNhX10coONhX51coKNhn52coGNhn93cn+Mh393cn6Mh394cn2LiIB5cnyLiIB5c3uKiIF6c3qJiYF7c3mIiYF7dHiHiYJ8dHiGiYJ8dXeFiYJ9dneEiYN9dnaDiYN+d3aCiYR+eHaCiYR+eHaBiYR/eXaAiYR/eXZ/iIV/enZ+iIWAenZ9h4WAe3Z8h4WAe3d8hoaAfHd7hYaBfHd7hYaBfXh6hIaBfXh6g4aBfXl6g4aBfnl5goaCfnp5gYaCfnp5gYWCfnt5gIWCf3t5gIWCf3t5f4WCf3x5f4SDf3x6foSDf316foSDgH16fYODgH16fYODgH17fYKDgH57fYKDgH57fIGDgH58fIGCgH58fIGCgH58fICCgH99fICCgH99fICCgH99fH+CgH99fX+BgH9+fX+BgH9+fX+BgH9+fX+BgH9+fX6AgH9+fn6AgH9/fn6AgH9/fn6AgH9/fn9/gH9/fn9/f39/f39/f39/f39/f39/f38=",
	Whoosh = "UklGRiQFAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YQAFAAB/f399fn59f39/fnt7gnl3f4OAf4B9g3xybHOCfX9/fn9wZGd+fX1/f32EiXmAgIeBf4F8eodzenJ/f3+Ef4eHhX+DgH+CdoKHlIx/f394eG1nan9+f32Fc3d+h4J/f315jZZ8fH99e391aHh9f4KHhYeIeIB/hI2DfHN/f312bG9pcHx/e22EhXh8f31zhZaEgH98dnCGd3l/gHh8a3qCf4J9eHCBf39+doeSiICBiHx+e3t/enKAj4GAgo6Fd3d9f36LkoSBf3yBkI2Ef32Ee4eGf3+Kjnl5f4CJd4eGf3+AcW2Bf4COhImBf3p0cX5/fnSIfX5/hIKQg39/dnZyd398eoWCf3+Aind/f3qEgYB/g4OFgX+AgIF/gYCJloCAf4d6cXx/eWt9gn99hIZ8f4Z9jYB/hZB7fn98cnWAf317cX1/f3CGgIJ7dXV/fXF3gn9+coaAgHhsfn97h4aDf4R0hH9+f41+f311c317cHJ7f3x9d397cWt/f3l6hX+CgH+Af3+FhH+GioN/fW9zfn93dH1/iol+fnh6en95ioh/fYx/f3h0fH98e3N+enVyfntyfX+BhoaAgHuIf4CFd3+EiIZ/fX5/f4WOg3+GiX5+c3V7f4KDgIGCdX+Cg4B/eYJ9fnWAfoCNg39/hIR/hHZ8fYF7f3pteH+Dhn5/fn5/gnmDgHl8f4WEfX+Fe398fIV/hIKAgnyEf3dvfn54eX94hH6AiX2Ah4p/fXuBgH5+f3Rxf32Jfn59eX+Fi4CCjYSAh3p/f4R/fnOAfXt9f4KIf4F8f352fXyEgH6GiH95d395c356fYCCgX9/fH1+dYN/fYB/fXp/e3x/hot/eH+AgIJ+fYaBg49/fXR+gIqCgYiAf3WAfoaBf3Z9f4N9fHt/fnh/e3Z+g4WAgXt/g4V/eHx/fnt/h35+eH1/eYCBgn6CfoB9eX99hX97e3+Ag357foJ7fnd5f4eEgI2AfoaAfIB/fXx/c3t+hX6CfH+DhH93fn6Ff32Ef3uBgHl+eIF/goN/e4CCfX99fX1/gIKHf3l+gYp/fX1/hn6BhH+GgX98f4F7foB+enV/e4GCin95e36Bf3x9f4J/hIN/g39/fn97fnt5f4F/foR/fICBhn9+f4SFf3p+eYGAh3+EgH6Cf3x/gHx/eH57fn97f3p/fnt/gX98eX9+f3t8f35/e4B/f399f4d/fYB/d39/gH+Df3t/fX+BfX99f3t9foN/fn+Gf3yBgIJ/gn+DgYF9f31/goB+fH5+f3p/gIF9f397f3t/f4B+fn9+f39/en9/fYCCf3x/en98fX1+fX5/gH+Af35/gn6Ag4CEf4N/hIB+gIJ+foB+gX+Cf35/fn9+fnx9fYCAg3+Bf35/fn+Bf4J/gYB/gH+CgH9/f3+Af4B/gH+Bf35/en5+f3+Afn5/fX19fn1+f399f39/gX98f35/gn9+f35/fn9/f4J/gX9+f31/f39+f35/f3+Af35/fX+Af4F/gH+Af39/fX98f39/gX9/f39/f39/gH+Afn5/f3+Bf4F/fn+Af4B/gH+Af39/f39+f36Af31/gH9+f31/f3+Af39/f4B/fn+Af39/fn9/f3+Af39/fn9+f39/fn9/f3+Af4B/fn9/f39/f39/f39/f35/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/fw==",
	Pet = "UklGRjQEAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YRAEAAB/gIGCgYB9eXZ2e4WMjomDfHRranOGlpqSh3tuYV5siKClmop5Z1ZTapCsr56Ic1tITnOft6+YgGlSR1yIrrWji3RcSlB2oraqkntkTkxqmLOul39oUUtmk7KumIBpUkxmlLGtln9nUU5tmrKpkXpiTlN5pLKhiXJaTV+Lra2Wf2hSUXSgsKGJc1tOY5CuqZF6Y1BZgqisl4BpU1V5o66bg2xWU3WgrZyEbldTdJ+tm4NtVlV4oquYgWpVWYCmqJN8ZFNhjKqji3VeVG6aq5qDbFdagaWmj3liVGqWqpuDbVhcg6ajjHZfVnOdp5R9Z1Znkqiag21YYImmnodxW1yCpKCKdF5bfqKhi3VfW3yhoYt2X1x+oaCKdF5egqKdh3JdYYikmYNuW2eQpJR+aVtxmaGNeGNefqCchnFeZo6ik35pXHWbnol1YGOJoZV/al11mp2JdGBmjKCRfWhffJ2ZhHBfb5WeindiZoqfkHxnYYCdlYFsYHiamIRwYHGWm4d0Ym2SnIl2Y2uPnIp3ZGqOnIt4ZWqNm4t4ZWuOm4p3ZW2Qmoh1ZHCTmIVzZHWWlYJwZHuYkn9sZoOZjXtpaoyYiHZmcpOVg3FmfZiPfWtqiZiId2d0k5OBcGeCl4t6aW+PlINyZ36WjHtqb46Ug3Jof5aLempxkJKBcWqElYh4aXeTjn5ubouTg3NqgZSIeWp4ko19bnCNkYFybIaThXZrf5OIeWx5kYt8bXSPjX5vcYyPgHJviZCCc26GkYN1bYSRhHZtgpGFd22BkIV3boGQhXdugZCFd26CkIR3b4OPg3ZwhY6CdXGHjYF0c4mMf3J1i4p9cXiNiHtwfY6FeXCCjYJ2coaLgHR1iol9cnuMhXpxgYyCd3OHin90eIuGe3KAjIJ3dIaJfnR6i4V7c4KLgXZ2iId9dH6Lgnh1hoh+dXyKg3p1hIh/dXuJg3p1hIh/dnuJg3p2hYd+dn2Jgnl3hoZ9dn+IgHh5h4R8doOHf3d9iIJ6eIaEfXeBh394fIeCenmFhH13goZ/eH6HgXp6hoJ8eISEfXiBhX95foaAenuFgnt5hIN9eYKEfnmAhX95foWAen2FgXt7hIF8eoSCfXqDgn16goN+eoGDfnqAg396f4N/e3+Df3t/g397foN/e36Df3t+g398foN/fH6Df3x+gn98f4J/fH+Cf3x/gn98gIJ/fICBfnyBgX58gYB+fYGAfn2BgH1+gX99f4F/fX+Bf32AgH59gIB+foGAfn6Bf35/gH99gIB/foCAfn6Af35/gH9+f4B/foCAfn6Af35/gH9+f4B/foB/f3+Af35/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/fw==",
	PetHappy = "UklGRqQHAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YYAHAAB/gIGCgH56eHp+hYmJhHxzcHN9iZGSiXttZ2x6jJmaj3toX2R2jqCjlX1kVltyj6asnH9iUldujaWsnoJlVFdsiqOrn4VnVVZqh6GqoIdqV1ZohJ6qoYptWVZmgpypooxwW1Zlf5mno45yXVdjfJemo5B1X1diepSlpJJ4YVhheJKjpJR6Y1lgdo+hpJV9ZVpgdI2fo5Z/aFtfcoqeo5iBalxfcIicopmDbF5fboaaopqFb19fbYOYoZqHcWFfbIGWoJuJc2Jfan+Un5uLdWRgaX2RnZuMd2ZgaXuPnJuOeWhhaHmNm5uPe2piZ3iLmZuQfWtjZ3aJmJqRf21kZ3WHlpqSgW9lZ3SGlJmSgnFmZ3OEk5mThHNoZ3KCkZiThXVpZ3GBj5eThnZqaHB/jpaTh3hsaHB+jJWTiHptaW98i5OTiXtvam97iZKTinxwa296iJGSi35ybG95hpCSi39zbW94hY6Ri4B0bm93g42QjIF2b293goyQjIJ3cHB2gYuPjIN4cXB2gImOjIR6cnF2f4iNi4R7c3F2foeMi4V8dHJ2fYaLi4V9dnN2fYWKioV+d3R2fISJioV+eHV2fIOIiYV/eXV3fIKHiIWAenZ3e4GGh4WAe3d4e4CFh4WAe3h4e4CEhoSBfHl5e3+DhYSBfXp6fH+ChIOBfXt6fH+Cg4OBfnx7fH+BgoKBfn18fX6AgoKAf319fX6AgYGAf359fn9/gICAf35+fn9/f39/f3+AgYB+e3p+hIiFfXVzeoaOjIBybHSFk5SFcGVsgpecjHFgZHyYo5V1XFp0lqqffFpSapGqpYVhUmOIp6mNaFNdgKGqlXBWWXebq5t4WlZwlKmhgF9VaIympIhmVWKEoqeQbVdefJyolnRaWnSWp5x8X1htj6WghGRYZ4iio4tqWWKAnaWRcVteeZill3hfXHKRpJx/Y1tsi6GfhmlbZ4SdoY1vXGN9maKSdV9gdpOhl3xjXnCNoJuCaF5rh52diW1eZ4GZn45zYGR6lJ+TeWNidY+el39nYW+JnJqFbGFrhJmbinFiaH6VnI92ZGV4kJyTfGdkc4ualoFrY2+GmJiGcGRsgZWZi3VmaXyRmY96aGd3jJiSf2tmc4iWlINvZ2+DlJaIc2hsfpGWi3hpa3qNlo58bGl2iZWRgW9pc4WTkoVzanCBkJOId2tufY2Ti3ptbXmKko1+cGx2hpGPgnNsc4KPkIV2bXF/jJCIeW9wfIqQin1xb3mHj4yAc292g42Ng3ZwdICLjoV5cXN+iY2HfHJye4eNiX50cnmEjIqBdnJ3gYqLg3lzdn+Ii4V7dHV9hoqGfXZ1e4SJh393dXqCiIiBeXV4gIeIg3t2eH6FiIR9d3d9hIeFfnl4fIKGhYB6eHuAhYWBfHl6f4SFgn16en6DhIJ+e3p9gYSDf3x7fYCDg4B9e31/goKAfnx9f4GCgX59fX6AgYB/fX1+gICAf35+fn+AgH9/fn9/f39/f4CBf3x7f4WGgHd1fYmMgXNwfIyRhHBqeZCXh21kdZKdimtecZSjj2pYbZWplGlSZ5WtmGtSZZKsmm5SY4+rnHFTYYyqnnRUX4mpoHdVXYaoonpXXIOmo31YWoClpH9aWX2jpYJcWHqhpoVeV3efp4hgV3Wdp4tjVnKaqI1lVnCYqJBnVm2VqJJqV2uTp5RsV2mQp5ZvWGeOpphyWGWLpZp0WWOJpJt3WmKGo515XGGDop58XV+BoJ9/X15+n6CBYF58naGEYl15m6GGZFx3maKIZlx1l6KKaFxylaKNalxwk6KPbFxukaKQbl1tj6GScF1rjKGUc15piqCVdV5oiJ+Xd19nhp6YeWBlg52ZfGJkgZyafmNkf5qbgGRjfZmbgmZie5echGdieZachmlid5SciGtidZKcim1ic5Cci25ico+cjXBicI2cj3Jjb4ubkHRjbYmbkXZkbIeaknhla4WZk3plaoOYlHxmaYGXlX1oaYCWln9paH6VloFqaHyTloNrZ3uSl4RtZ3mRl4ZuZ3ePl4dwZ3aOl4lxZ3WMl4pzaHOLlot0aHKJlox2aXGHlY13aXCGlY55anCElI96a2+Dk5B8a26BkpB9bG6AkZF/bW1/kJGAbm19j5GBb218jpGDcW17jZGEcm16jJGFc215i5GGdG14iZGHdW13iJGIdm52h5CJeG51hpCJeW50hY+Kem90g4+Le3Bzgo6LfHBzgY2LfXFygIyMfnJyf4yMf3NyfouMgHRyfYqMgXRyfImMgnVye4iMg3Zye4eMhHdyeoaLhHhzeYaLhXlzeYWLhXpzeISKhnt0eIOKhnt0eIKJhnx1d4GJh312d4GIh352d4CIh353d3+Hh393d3+Gh4B4d36Gh4B5d36Fh4F5eH2EhoF6eH2EhoF6eHyDhoJ7eHyDhoJ8eXyChYJ8eXyChYJ9eXyBhIJ9enyBhIJ+enyAhIJ+e3yAg4J+e3x/g4J/fHx/goJ/fHx/goJ/fHx/gYJ/fX1/gYF/fX1/gYGAfn1+gIGAfn1+gIB/fn5/gIB/f35/f4B/f39/f39/f38=",
	Slide = "UklGRhQBAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YfAAAAB/gIB+fH6Cg395eoKHgnh2f4mHenJ6iY1/cHOGkoZxbH+Tj3ZndpGXf2ZripyKaWJ/nJVzYXSTmX9mbImZiW1of5WQdmh2j5N/bHCHk4Zxbn+QjHhueYuOf3F0hY6EdXJ/i4h6c3qHin91d4OJg3h2f4iFfHZ8hYZ/eHqChoJ6eX+Fg315fYOEf3p8gYSBfHt/g4J+e36Bgn98fYCCgH19f4GBfn1+gIF/fn6AgIB+fn+AgH9+f4CAf35+f4B/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f39/f38=",
}


local luv298 = {}
for luv299 = 1, 64 do
	local luv300 = string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", luv299, luv299)
	luv298[luv300] = luv299 - 1
end
local luv301 = true
local luv302: Instance? = nil
local luv303: {[string]: string?} = {}
local luv304: {[string]: number} = {}
local function luv305(luv306: string): string?
	local luv307 = {}
	local luv308, luv309 = 0, 0
	for luv310 = 1, #luv306 do
		local luv311 = string.sub(luv306, luv310, luv310)
		if luv311 == "=" then
			break
		end
		local luv312 = luv298[luv311]
		if luv312 then
			luv308 = luv308 * 64 + luv312
			luv309 += 6
			if luv309 >= 8 then
				luv309 -= 8
				table.insert(luv307, string.char(math.floor(luv308 / 2 ^ luv309) % 256))
				luv308 = luv308 % 2 ^ luv309
			end
		end
	end
	return table.concat(luv307)
end
local luv313 = "iVBORw0KGgoAAAANSUhEUgAAALAAAACsCAMAAADsfdaMAAABgFBMVEXaoaigoJ1iXVgkJBtjX1wyIRYjm6if4uXh39s0JR0ny9+PaWZh0NlPHh/apMdINCnfxrprFBBXURwoW1tZmJ03HROhKl1HLSOfoqMqrcNmSDfWMHhqMEeahndcTkiqcpFRQzZJucbmMIIgiJOuvcCr7+r/AAAajpqRineLc20hRTodiJR2l5vU5+Mbfod1gnynsbEnO0Ogut55eYustrexwb7j2a4wUlIvgX0UpckrutEruNAM//9QQjlRQkJ2uuzEgnvKzcw7O0QAAP8qamowc3cAf58Xfol/AH9/v39///+PKD+2wrbAfrTatrb/v////wAAAAAjjpoiwNH89ukkvc4jkJsuFwomlqQyNTAtKSUwJBivu7srCAKw+vvsnpYbusssZ2otprQcjZosdHgYFgosV1QXBgIsSUdLOC6Wpab58d706dodlaQwFwuPmpi2xsdVAAD2NYkte4VFJRTt189RRDkdkZzOKXPH+/wqQzrqyccvGhFLKC1tWUz+//9R6DwUAAAAgHRSTlP+9/3rG53s/f1k/f79+P5d/RMY/f0Y/qEQ+v79/v5L/ln9/p37BgEdFBT+WwwH0f6d/ggPZv4JSf4bZZsFh58F/lseAQyzCKsCBAL/Ff4OBAEA/f39/f38/f39/P39/f7+/v39/f3+/f79/f39/tH9/gP9/f79/f7+/f7+r/3+Axk5EecAACTOSURBVHjatZ2HY9vGlu5R2CmqUlax5ZI49Sab3L1le3v9vd33dgkQmAFGcESwSyRlhxJlyyr/+jtnZlAJUEqcxb2RLJIAfjj4ThsAQ6X1wLL//B/3Xj4vfHPf+k9d/t83hecbe3v/sP/QB5XVb79rbdzeurcucxt7G4U//OfAfvN8b6/RIC4uG63dTwJu3eu3Y+e28eRfG43G7e3e9m+PW9i7vYWNP3ly6ziOq99/koW3WgV3vHCcJz///PPTW8bYHtj8N13etfZuXbcB2//5CQKzQmv7E4B3WxvuGCz8NADeeBTw1uOPiu/BuY2Aqw/s4SFJFN2F3N5795HA/BP3hcJ/eyQwGzvue24RJC5+mtPt667mOM+4AZjrsi1QSZZJt7d3d7m38J+F6s3M8/SbqhTku60VR7dFnLH75DPYwzMu4n//BGDAY4GEf37GwMTby8BLJt+48Ygz2ukMHHLzxaoPyl2EwEITW59k4SoqwkUJv78FYFLIPg+F7SosRViqGzOP7diWiYtGbuBVeGerkO/82wjceP9ZJOJPAS4GiviMA+t/XrJYYaN4MyOwsIvxYsHgd69kmhYupk+IgxDEI7Ob4kYhMyt8w1wJ/NktAt98CnCBjQPgJxDVWRQl+YkrVIuzIWEL7YdztVwufyhrgGtJXFz8Ehra8o3eYOS6QF2tLp2jP+sQJnSuCe51s8KvBn4Xk/BT7nPFmHH3qzf9vqv9oJY/fPjwBheVDQd+RIs2NsVPid0ZuaR/U03lMt1dOO6Tp6gJQHfJ1icAV9kCNwa8759FwLjFQhFOt6aW30TLD0NmAxeHjLDNCB6pbYDu6wnmIsN9vH8qgR+IxKslAduCKAzH/h4lHFm4UPSIdlr+IFHLa7CMhtclMzCnGegC/2FGKsE3/PkgZN7iOwHMZwj81H04EiurCwlnISQMwKjhaoDram8/hLCWdWJRd7jDzWvGiZPmDXwRmI2B3p9xPe8K4Nv36Ha3zviTgLfR54Qi0OcA+B3H1TVp3DLCnlhWjZJhL8WbELM0dczwljFipIjIVQKUoInPMHWgiAu/Ejgm4ffv0efQwl/vEaIJ5YJpT4AWZWATYteSuGlgK/Uy2rnDkQPgmIh/rYWrTONp46kAZqzwXCdCDOU1blqxb9rv27UT01wmTnAHpyD62++4pPgSgjUCAzEX8ScAQ9pAnwPe9w1uYZ04pxjD1tZOQlzkzbBvQMZ9LmHmWPgQVmaQ6sDr3r/nqeMBESsrKx8HJPwMeXmQcAlronjXTE4rkc0DvZ/Nm6uOGLtplgZA7Lq3YOL3Anh2/yuBhc9xYJ7n+lwNAa4VmFgfGjVLBrTa44EjcNCFBH7/zMVMvvurgLnPaSAuCUzcc1CDxLVCXHMA8WG1fR8gtsxShxBd7udXAr979273HQCPuTegz/UxlJVBu8mdm8ZwEKULK8fCtdXEEGZcLzAMDxO7rXfbW79YEkUGitAR+ImuN1ENUrsxh7N0BvkNiQTxr7Sy6Y+gDRXSWx0mlOWKmteMUMTu6gCs3z59//SJ55QFL/f4WmQwszP865rIvcH/M1mDXyuUvOM1njx9yhNqcRd2/7LwGOAt0eBAVXsLpa27gHDz9EljiKmibJ4EoTXKslbfsR5WcGTjFZY2DQLEGD6xqMYfN9XCIyy8DXXNM+30bbncxFbAfQK8XA7WSbwyCA0MESJ8yTQfj57GRVnoIAsePjXLKhkdh3jF3QeACzdQ18iaUR2OEbjhqlwOS7RCwVYiD3wisdtoYM1CmnjWaiYdsOHNdi7wVut+z3ObErdc1ryxw1zi4AucN2SKnHvYqcV2+IuWLFVYrseBO+LdWs3quV41B3i7tb8X1DVYM5ojAgbua4LXXKpecAc7fd9MFQrmp5nZwSE2Moi2Cokw0XuHwIXWfpGcf5BFIxjUdAC4r1XgBfMk1jPEPVvXzWQp9qnIgpg48dxtkOJ3WRYG3tMIF1ZlzOlreASBu6X3YPqhIkzzN0GGs1RiOP4Rlx8Qx2wcAt8LXo5rih4dvBV4y9aJmQPcG1LzE3nNdNNq+owx4ptWkjgN/K4l9LAW0UFRvsSbOn/f9k3rk4HTsqgZhBHbjDdWQFxNW/g50kFuCJNRrTPU0OIhaLKx5L/6o98CeMnMUAoZQHISS5SD4W4S+A/QpvFcFkWs/qIs7ZsZYlFww4752/CmlDzwDHglDmw5eiEBXGRvgTdqDky/Pw5584Dp0MgArn06sKk7ye1iV1OMAz/vQ/ZdO4m6mgPdFeXDchMZbqQ2H/rm0jtWunT4NcS+PHfRcAE4+G4EvK+jgK3YYILTD/NbPnBnuCohW786V8Ome0PbTJrYdPS/DIGr7PjDm0DAJu8i1Ddlkd9yia3aYLgCy/qkWAEpKTJGTYqiGgDfo4HXguhlncDxiXLdtFYCj1ZGtdLc+gRgOtyJJFXj3nXNx04RuNA/jwwMbkZ5gkvyZuyg5qwAPjGvh7+oIEpH4wEmpcQZ+2tvVwIXwcHKoYHNV7peFgF4lYHNCDhTEP5jetMV40QlonOXj7ZYIkUB/H1CESdmp6/KAkI4ekieJOKSyGM6EWn7kaxZhRu4tJ2wh1W71qGkUApcEZE9QT3ND2UR42RIrVk5wGRpvDICHvR/Qe+ULoGEiQdRlYh2qxneFrdw1ZV8Im3oDgY0K22EJDDvRQdDK9/CzrfmL+ibrGTjIlTcL5lhZ8BLY6woALgYKcLELk0VAq6lGdODqRBM/ODV5ePrD2rWI6Nb2lukibkXBCbhG7su3gNwAbJcOfpUXxMdxlI4XQY2RKbLBPb7vZr12EydbhcDE+uJVgYs5BUAuEqOP6wFg/rmDkYI4AWXE6NnmalLuKIvWuZMN7L7Rs36xQo+OYkN0uL2A68Xiw/9ndIqOpUw5sJ+migIHpTLlfIrKyfXihPHG45sCRt9Wnt0FA6B1+RggiQOOzChVtOCwKaghMthlaZfc0HAsvah3W5XrETzmYbv75jZ7TIky77/+MY/gCrDHoN+1wqdJKZtB4Cx8FmTvGavrwoDn6y1+RITs5W2NmQOPdRcLQXc6Vu/ENg8KQe7tMKCu2cmY7P+T0qhf/pBVmVmCVPIG37l4oMALp+E1wUzgHPLNQDWfwkwbjCwUSWqKmsj3UwNlf4XpUrevokGnrjHAbE4WAQ2rawoIbsvnozMZJwQ4XAggR9tYzO+z0B0RtjlyjrZ2wXg8ptw4IkbODpYPD8BZy1jH7zNjx0K93Lxa7BsYeuRwJUoFlm8ZguvTGLqUIpupRx07f2yLNrLy8CZQ5FkZMaAYT2ueTwrI305mwv/zCufrUqw08Ah4BxeO2ai/3WLys1YShgV/CZl4IpV4xcHcohr18SMXe3C9bjLQCIa6Yko+IAicIT8JGalsN4xwmQqjh+AZxAkROwTBk4Al3k8LlsnOcA9z4/BhMBwoNd6VkWax7tWTuowKimHvZoVeSbENSWKavqIFxFxRbw6CSiyNeEP59H2LIwtr05AjWtr0B5EZUwghPxu6gMPR2lg9Gt9FM8E5qioEO1DEDJOwcAl/PeHwMAlk/tC+SQvGpHf12KJ5UQOJoDTcWB5Kf/hSAHAMa8La3PQxA5L7HCgA/AbcRFrx4UQ8cqHPw4kcMUvlaxSGQ2dM8wPJbGVfQ3A0a3HL4Bahh2/ksClROSl8fHdDgCrbw6m0ytqDLHKnNJu1+g2xYrNK0ptSsvN7jRzueqWep6NSutSWKbTknx1WqIO86fdbvcKFvjVndKVS7cJ+6FXTR4oyl3YK1/xCrD6HX96dTUtlXAzFIHP38Arhr3Tf/vmTRP2bNt2F9cETtsw4A84BKMrF/EvA37BO7ZBO96gBjqHT8JnxXJVgn/Ta7JDp8iLH7bFm7ZYEv+SS5e/37Wb5fJrI75Q/ZqKd/FDdMeTwFc2NhrlKbcwQBpNALVjG+4aGcvUIJ6LKWVqoJ1KBv8FxjLoyPPcObW7V8EmlhgTi3jD5uZIfIjuuLEVBXDZB14DC/c1OBncfrimbUtLGLkL1Rt1oQnDLpVK4jVEBmB4ZzgyaNeIrZ+7KbkXO70gYt+gIcW0I4G7Nu+M/K4tgOUhr7YKHu+LdW8EceKka5QCJr4GWHhdeeaRHl1xvGkDR7qJXqCdfo+GuqEB8BVYvvym3I2AjbjqsndqG8PG+vozzxKaSNiRDrz/u77+ojHcib3xOPTkPsHrdqIthMC2rXNF2BGwWMdOHn7SwI6nAJSHuQjPTUJ6HTD++rpS9/odugotD9cOVaKPksAeBzagNSrHBSdOS3h6MqBh5TowrTfQ7axpcu+0B8CVCiDfopJXmTIXWOyVOg6Ni1BaGFsNbmBbyNCI/Dqpqdi2SWNdaV+uh26XsLABR/MRcg8aWZ8/ljgLeKRHHxHAayWQMFTFr0RAoVwI9vLZSToJuNULBZDW173fY/qdpvY81NbX25N2+yMo2duh9BcDSzHSgR6ddzogCmki8O+dD2W/K+KILtwyn5ib3PCegYHb3MRUmDghGAYO2W6ftdsTDBeOtEMG8UoJI2M/FjMGM6glANjGmo1bgRr6dTykZdsXDOw0FOUSM6miSBOnPLKhAHD77Ewck9eh+fE3FUbjPodxbRl4ij73SgDrOkDbq4C5gXvocaJEWq/z1i5pYohrinifG1lteKPMaGMbmRkjcBxbBmI7BYw+51MuCNBbRsKBd+wEsBsYGE0MgQJKqamRjmsTWfWh70lZ5IU4amcvHDisVOj1DXQcayX0uTXKAwTRaRawbc+DlWTRExgYz/gLb47DaXET0zl8YhJ0WuB7EC3ceT7xqEPzgcPVbOcGOg6wMOS5tSmPIai1DAPTebgaf0mPDIyBoqHjyOg0RgxxTYs+IQ9rmJdEqEFG6f0aOcA3DgBDqVYCYFiPGeGKoalD4CDW0N4wMjBIVHnh7aDfxSsd6t5C1JvEiZVGHrEETgfiJDBuG3q6G8cqUUjMIGEbDHxNo7UC4jiwOOqEgdHEz7jf+d0Y8Ai9LmzdhZBvh4NM18sAltkAgElPZlv4ICsqRVY6gahWBmDaI2RAU1WPBO4BcHjgaGAldrrB73QuChqL8eh18c+AsdeV8TAzWASSSKQTW4Y1MqdhYGNVpcr8EyiGQcJgYEI6NFWZhBbuhPa2oerBJBc73coLMUYzjcUrT0sAC9fTgJhmAQ9ozKvDUGpjchMqxb/mCExsAG6uTa8wRJDew8BQVmpJA4OJIRj3uCgiYhDxJPmpMwwWw4zwBjGFA9uRkcMSAICD2hEksKtsE8MUwGDgb8l8GViWpRHwiBv4LEUsZBxFCticepkEblfOkNhdIqZzdEfbiIGGEXTEgoCB8kDgudnrN02wMHM6xIgHr/g56w9oaGCsIs6SwJdSxgeJ1JECPgOLV7KIaWco0tlSFSDKy7BfIgWlQDo1ALamUML2QuBEwZQEpoMh1OZpYHCoF55jmlYpiBRwmrWP7bSJ7xwsONPEEjirubEDYFGsFZTvZwHwiNBl4NDC+k5gYYxplTQviuLFcGSehH5no4hTuNpwqE0mWCIniYFkHmKl6lg2oqEnjWZfKK3ZQACDIg6gMsqWhA1FnGheZdJY4oVzva4NO+bJyTSKxC8SXnc+JPUJTzRp4jAULNVZED92aOh017OW0rpxanME7nk7B53hnC71sfxP6up20A+rae8PZAyO1+PEtmyT6glNqBpoegLnBondeHSDs5sFjMmrJyOtaJdu8CqSawHwwRTOis+llFmcILDYIrlV1tuZy0dlveEZtRMZKvhHUx/hShLETmwEgDpM9rt2uu6GvDENMrPt8MtezIKwZtnMpRBdcoEdDizqtMt2HrHSwPYDu1rD6EKCUTM/h8SQQegDwCIMs6Bmhv+5CFztHyAw5hoebfN6ep2vwnv7ymTCrXW2rGPVw5vkRKiwB149SzxnsPoEKqEBjbbu0hxgx7GleREYr4Ru9H0KwDv9OS1h8MoeM6HXRLRl3rO4ItLI6+tAjDbGwg1qjmdLgS0o4CpQVwTWoQZz6LLncKdh3NllH8kQeItQH4C/7RslMVaYDTzooz9yRVQ2j+4ODw+1urJsvXVFEl+hJlyiZOAqdVz97pAEhaOofTI0LIqMoAaz52Q3AtbxGKnu5gHv8K1jb/miQTyPEPjhjdV2O3XSoa0PbIwRJaUJ+Esde2J1+K8vghKdyyoxLQmsHnqRhXsceNszrL7mc0VheEmFQir6c6ij4QTCAd82YHcX+NQqaQD5opKWxeW6ivdOIjHEbO1j8u3NQ4+vK37yfoEXNR0ajY8lArRuhLW83eHAX0ND1u80eXwQxWdyDV6VYEGMwB0Pd+V5bKEdXgB5w4OTvkzcGEKThyNfoImEiRWx+gUI4oLbmRPDZoU4aMdJDW+Az8WB8X6JP3u9mj5q8hzHq8ikivrCHXgxgecYrbNQK9xt6sQDW2+miXlr0UFiqDvqlzEPVYDQI3WFr65qHmGcWGbmMOPFNMFEryf+G8wQ+F7v1L51tL7Nzz2IqZsYNHAdsSle/RiwA0Ki4FoZexde4zIj6T3zBtCAgAHGMbe7vADecdQ2gXYYcUtBokNJsuT55ec1BIZSggPv1HbYQOeBEE9BN6FgAOYDFob+rQ0GAOJK3JiHQHy3HCwmyp3n+Ca1R8N6FPzu4IQsEqvDCYLSnToBMCSQ+BA4jlPRoKxHYLznpzUb1ebMEZkSz8k0HEsHC3VcsQmb6row8HHy9F+AjpdkLJIvuJ7f67uX4l0QBOjpopIs8dDzoMNm0t0cNuoEfi7tZ8SB+V1VeyPTIMShMox0pkEMtDuO2J64nqHbYGCvnrKlCibWMpJvewKuN3j1yhmqIvKdtTWPLeXqusfINWVCdxBoYXFHaCJe7BhsQOPANwHw1BXA8KoY8OZ1pEuY67iyzaPXehP4WSXNNgazZVZvbci+TrM5HE+EiSdw/sdLyRwRNXIdmIs5LpzGHRobRAm79wjY8kfetRwGuEa3LZUwwvHn3F0ZIulI7zFGlo1Z9xreZnaJc1kf9puaMPFZezPj/LTB7Ig8oHIMgonZB+Tf1yy6eBG3sDWdyxEUDIkAiCOR7FbTcG2ZhKCf2oE9Hi3tUQURqxkFvTDy7XDBeOA7A/GwjOqtzoE7VHbIjiOIe7Y43TI+2HHgBgBTVzQiRqAJODtjzusQUV7ACwNGMvaoEJYP3J5oQxACtzACHy8fr4exrSeDRAiMPToYvHOVATxD4LDNAEui5uHDiwVfmblyZII4jAyPcoBzFjiOY9dDr8wDPoJEPw7ShctCYBnk5NUpXl5SGSX0gUmNsCSSeT0Chrhmi7oJvGG4LMJjAFba7XzkSZ15lyDjXElcjJmN6QqCRBwYS6IrIz4IJOIwZDpTyIH/B32CIwZZAmBxvjAIo0NnmYhU2quIISjzugeSxPLxHhIE9vHyIBjJiTTMc0IaeB+AvwDgq3Ak1ejicCHFw5MadqTL2jwok6ywNm6vXM5iAbCSEdYOxzoHtkcJYKzqu1eUxobZeC1RgGrtKlbrQz3h8EIyBHaEghyvATbSlpwGg9VZ+8HlDJPEkiY0yNZ1NuJjcnbgcw5jsnLs2mFzbfOBHw5sWIkr7XTAiz3GtHDtKzE6X8daR10O/JX2o5aMz6rgGGPV6/jCUiwAdnnZxS8Ix4BFebnl0SSwMcdIBi6qhednKiL0kYpGjntYZUwuHmdgYU7Ai9d2CpZv6tHQ8HkxTFwnOKm4O8en8Qtj+IEt0SJZyX4IMnoPS74QeIcD97x6BeutWHl5PAYL5STmrKB8Ab3KRXTAKvwFtd7d0PbFaEoIDAkDCgNKu/EeBAIBAm8Q30qNzMGpMUpRXANN440lhqddYgEcFvDHdxjzyeZjeTE7Y3d1J1ZXF/CXN55UxtC3447dyOc6ECL+kRh+4vYUOuddc5X5fuy6JNf2P8AaQarDiTDsKR/zGVcqlwvvApDJeDHmPY53oTxWELzCZHjAEMgWY/xFPFDIZOxaNB6FAXg+d4tfk57fTfakAti15BW2AHhE/q3IMKpIYBmJqeutVyqTOk6aROTi3V0u857xpd1eHmiZtEFUJFygW5pUKh89Hfs/sJPrBj7XdPqFb0jHT/Xurril3PKTl1EhA26DDH6PcwnwhYz8K2hENPUjLBPlUO7OI4dq+/H2lSEZlCBHCcihcnn58fLjkdrs8qDGd4YS1rR+tVWYDVLOZYixtWuLxoDBzA5kwA3S2SELCQzlxJVxWrlE3o+bl5fKUf1wfKgdZan3bFNR6/X6nQY/jtTNSUYS2TzSYPW7I8Dd3Py4+RGokZixAJhpbvG+dQ/AFFOvHQ3w4ejlDEuJxE1Czo2Yq4E5EtiFvsm+/Ahb58SAnBsYJg0PlwYs/B+L3Lw3QVwExh8V7OHlzsBnxn18TupmZNHE3TB8fPh+tmOmOnsHH1L6WmewYgA8ODAqITH8zhkMPOPVYl1RfsL//zPIPb/yvJSwyHsJwNeEBbxMPGR7I859DBiqH6Uw65nRhTv+DwTeahVgRSfUhD9tHsOGxS4+TsKx3uX0e6tEyz9jv5cn8kuJC5Y+BkkwFgLLx5hRrLEbjmxxjaNADMs2EvcWuFX+pPM2w5ZOmtgG/Te1OugN9DARY6ZZJGMPbAsL/wF29lYURpMJbu2yrjWvsOSSwMAr51KqOlZwuTjKzcoWAsdqOAweG+LZ7G09NDFB/ePl49yB1kDCDbTsTxL3J6VBHsqDyrBn8ouEEfAGTsyxi8C+Ebs5hedmZQMyc2IMjqKF33Hib3QWacLnyTlo2fNOs1eXtJK57q2ujCbto2HTuqKYieWuBG9ru7XhHPiJ66L8SugGJLr4JSPbnktgOMaXkYkN7KNAkZPVmWwZePMB4Lu+bwlFsIB3tyWBJVp4ERqvNSOwEb+6S0NgfGKfBSIeWf7Udm8nq/euekoSWMlo41Kqd0y/C+2n5GVFOXvrO1402Mkrz25VKaaARYkhVP8lhoogOvpWCUS8ucrEcH6XgdVVuRByNdkxfehvmLAw0wuw25XAoVCCEao525DAsNLLgJj0zIPSDg78TfKzRrve4PEhhFZ+8o5WHOIZDhAaJsVRRg4cm1nzXStUqx0LYAqWEombB2mPPQ+AUUgun6GC4awapR70b5vtXIKz9l0jYWCwcENb8fH25qIPTj9FlxPLRjjXLADrvpW2cDEBLK/NQhgsRDNWbRdxQ7qOl7MoBsmjST7y4UUS+CflYpEjCeym6wQNcQAup2NiZcXtaG5cMHU/BA5uw3MAmKeT+G1MCWA+fcru1vZ9AUKxZY3I8yJpqLmR7aKRBm6MczUMDUfxuTcwfcMh3329nZo7Cdj7NAIWlzUTwMGtSSngrXDmKmqZPcjyL2dkgcgZmW7SOFwCZtln40yF9uplawNaYH8eTve4lQDGFJG4TZPifWtLwJ20hVtb77YgJpOOZfmk+F9b+xsMkCcZ5cSE1NPAdTLJMDHikpf7YAZo0PwB2W692y4UtlMWBuCrZeBBEhgl8bKVMUnU/cxtWub17B7CJCKPeTmcLNkqMm8o8cyR6En4PzePxh7H3b2fYfp1s+ZrBX9HC3djt/PnAmdPi7xBejh/SYHPhFrY0Am7O6+0E3XbprdsYcjNk3j1sXl0SLzZxj5O6tba9iAKD0g1e4K6ZeBRBjA0g9lThX+hu75phxv//vkedHeLenQn0mQJWBG5OYzcl2odGqRZ8fk9AH2J0ztDyqfZkwRC8QNysZP98WimzHYsasTvqgPgvZwZ1jF5BKePzzf7sjhDaO18UzBVvCOs3eOLrH4mk02AhaA420MtIC6v0SG6d8hG3gR1vnXVNRIWzgI2SM60iN/NnJI58ArhZFF8ruyNoo5XNMfQxalHgYVljcmBj9T63WKMjfasuCFmTg68C2Kl6buzLzJ39390AO4mgQcA3LH8ODDeFtQI8nl64k4w8TyucLHj7wsvq3LWZLwALZo50drB37xHxvmSX8ppnrfjKp2vdUjOjHsF4voH3a5hJ4EhWPmp+2DdbK/7srWPPk2S82huh58sNHAqOu2W3GnBQtw7Rjyy93XIuJU66c1X7mw/T4HugR97cCcA7pnLwMW87wkgnVfO7LvlEAROipFOU9XXd/g4Cj50AgvRjs9VbUxmoNLd5WkWCzNnrTPMm9KwCFnbTzxplANsu0T/PmeuUYjFPS/L/oUbRrTT09PzU82rrwt/+1gfNk9VeFEjOKnsu4zjn7/SiznziP6lLoDt2MNgAfBVMq5BMb2VOUE/7mKnmWX/DZTv+en5uaqeklsIF7C028xFXvX0HN/dyAoDr6JJqJbCGmMji3bt+L1A3OlCYCMEZk4xb2L4PdIcke+WjsMb3xGwMAcGEwtgbQivqKf4CrkbLztGgYya/WL+rJtsEAAbMQsDsJWo4PAegGt9P+/LGMhIS+0a7X6hAPACBKEC8QK6DIjLKvCquJyOcYh1vLRalWjXw7zZkf8w0ySwHb/zSABfJe4WpgOm5X1pAcJpafsjb4UsFqCJU1SAOsbrCsfeWPKee+B3l5fj9PzjN0zrV/MnjtX0TiYw3jpiR/ca85sU5s5N/rza7pgly+VGQ4Hu80j1QAHc784ZUVWPwT+A9/z0zlPxgvMm079JnC7CWP5Uw0Wn2TeST7MkgcP7PvAa+hwLvuyvWcABobj9UdYqXtI6P2WAqIKMkdjzLs4DA5OL01MyrrRVyPlb8TTE8ubBRen1aJ8eGIlhygjYCC6PinKt3zNyZ2PH3pCxr+ObvsOLX3cQvdDEEph4DQF8zl9GK+NFxNjXgxQgNVZXzIZtGX3qpx4ptbGWGJhWcriVP9U4ykgPoSgSJt7DixxgYEBjGNkQkZB6nZAfTqWB+U8wsRKVVXDcFyT/awv28a5m3U8+IsYvj3PgxEM54iaPvKJYikL/OmVgtC3YcoG/foAMfXeHdzNhVFt4P6CuQxN/GSj/YsWXAFQZrQ30A9pN3Z97XVRmI5xHPnkPLN5J5eTUUMI40I1tyy8sIcftS1TvOScGZaiQo5k3ZGOCeeNuiAkQkBm7BBNLM2yjgfO/A+B+NrKsa8eiV+n7y4tKIwKOHsPUcaAw9+tY3rX2oJ77Dxmb4FTfgYEhpQHxwtPUhUeasEXaJPAyGv1Upuy79mQsE/GXrW19xbTIWNf77uggdZe4AL42sZiIgMVl9JLh5BUU3ASRIrT2kXd3LKjU87HHPEaMg1LpwCDMu/DGEDfQE9VjDURxB5rYevCLZr5AA1OWvojEx9qVPZzx2E7fFd2j8ONl66GvQdpuPSeqQsbHfFHRyhrTNM84mE4PDK9+xzQsfsTbx2OiqOT5gxvF5GRbBwYz/PRTwBLYsmgSWNzjIWcVfGDbF/WLW/Ut4LzmUK/fHlc0r2NZB9aOVy8fv319/Ke3gvctBOr6RfWhr5aCOm02sCy/w2xq2BkWhs5SZI6wFRG389LOg99RhEHtgoxVSSSXt5o31K+v9T7RUm/g2EnxEUZg1PLpQPepvSQJPj6cAsYnMBwDVHzNCg/KbQ+oklivj8m18a2u78D6x8cp4kV2g5tKcnCCplS/FrfSx4HnLgDjIJ+fsLC8X4zOHzYHWLhSSVGdez2cnMis9bzzt2litvfwJh3fOpga+sBfuu+6x7b5w1MRsEzOHTIv8fsBHvRpfVxJQ2lylhCTDlOaQMfbe8iNC6yHBp73lx94wBuIla+h5YgBy3u35W3ED36Z2T67WwYmwZQmTAC/fv32rdTN28Xs+4e+ru0an3LjjzMvAQ/IvnKPufkgXhDzh1QHfD6OTmxsO0dv9cqfUsDsOpgsx7n40/G4QS4uxpp2/loeTaH1v1Z8rxF4nA0G7tId3V5+9muk3+OjPeLZyBgx2L7DZxAxRu7+CuIChuG0hE89OcmvVeuQ42NyUa8fHl54FwIYA/GqDfJhaB+nb+llPIrJr+ZXmWVZ1EhOOhA88jp391ZsHyqJi81ln5OT/J7UDPA6cnQ2geXuVqhDZau+4w+SvkvFU4SZU3+4G/iUAXodTT7vGg3HD9yVoiiOl4KE5olp6E5OagdEq7ikcdFoHHqB/63yOjhjFxDSaPQQa+LRM1CovAceHzTMe9Q8rx+VHnK3BLwIJ98/Mdni7TmOAy0Wmhp6Xa4ff9nab0AR4WfPk4E+p/Nbyos8OecA07mzt9rn0pHrIphYGzQxIMdv5fI6jCGF/FOGgjigOcC24Wy0WsouH+hOj6/FhlU6bn69sl9UU8Bvj0k0zx+kDnUp2d0Uco//OYZgepUx7wK/KPPf8dsjFNwrPpJs5y3GqPpP+aL4lzTwuRdNLmX6S7nu9Y+7udXaNw2MEFd2JrDx+ed/FUznu/tXf/d3FjXspXlR+K/S57uFfNW1/kVN1BKxtMG/riOV69Q/rvCIraJvBW1nOkaUPv/dV++iSb+/+pu//byEj0EsLXbpd189kOx+VN9GS2XhxmYXrDGtEnvz+Mc/rvym1b//21LmLFwc96vkxPV/89VXv/scllJq+fwhXrD+/h9/VMNF1w+itQ+Kxegd9ccf9/936+9Xbey73/3Pv/iLUgn+w18hA0D8j+Aj/x/l47K/PAMzxwAAAABJRU5ErkJggg=="
local luv314 = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAACh0lEQVR42u1bSZKFIAw1lkfA+x9Q7pBetHZRdIAMDA5k6xdeHpnxL8uUKVOmfFhg1MaIiH8gAIbhWDspe9zVAtZeynNJ6E1WcwIAYOcqJyXrUTGAUMqFMSB8HpL2uiAYEeGWZfEpi3ltFqBMvLfiXbNASdlRyg89cfyVI6wHHmEBJ+hDqnziHWdNg1I8Mw1aCdD4a0xCwiXUadASQ1aGiSHHr0umCAB7BPRKf56jPLV+bj9ubNkkjUuNpgUA9gC4r50JpEF1lS6e2kCigDYN5n6Xw2YiAE4pRW9FFHeltThrnhaFDMw2C6AWrRCtncHUD2quIHXTVbGpD31Xa3q1/Vwbn8BSsycU9xyflkyEEPGgTD1upDTBdLMEngt4DOwCXHmggqUTp1JlCcdWo8CI+/kLcItZX27NGC8nRkGtE0pF5MxpIfd5y5kBWJVOASoRkSKA8V7VyZGaAO7mlgyRM3eprw+fCEmIkMYOS9DtOhLjkND7kmTISOxOMgmokQVqxoDeZXWzNNg6C9wmCKbycqs64LZpsHT1ZawEyZK7eSEkNa0AtJe4RqHgwZal8FbD31sGrujUnaTR4hwgGM3831TnAlzaWPqFyLm34/YJXGvRZgGMujQXzAYOzsZKAuKOs/1ApOU4ypoeY9fQ4FglilOnZgxI3kjEnsNYhQBqUWoCpDBDLyGhsKbXErFKTU/So3N/p7ltlmIzEaBdnAJPfCKj7i9qYAWLMsIiKTc7NBU6ll6gSzdYKl/jm2Nlt3l0I0AbrYtFiZGER0nuG6FXfigpdYtXj8QsafDRFpCYGfiRlgCjTL7X1dctCKD8neorRsSFmQYHp0H8chq8xX+GpkyZMmXKl+UH1N+hw724KKsAAAAASUVORK5CYII="
local luv315: {[string]: string?} = {}
local function luv316(luv317: string, luv318: string): string?
	if luv315[luv317] then
		return luv315[luv317]
	end
	if type(writefile) ~= "function" or type(getcustomasset) ~= "function" then
		return nil
	end
	local luv319, luv320 = pcall(function()
		local luv321 = "luvcattt_" .. luv317 .. ".png"
		writefile(luv321, luv305(luv318))
		local luv322 = getcustomasset(luv321)
		if type(luv322) == "string" and luv322 ~= "" then
			return luv322
		end
		return nil
	end)
	if luv319 and luv320 then
		luv315[luv317] = luv320
	end
	return luv320
end
local luv323 = luv316("miku", luv313)
local luv324 = luv316("snow", luv314)

local function luv325(): Instance?
	if luv302 and luv302.Parent then
		return luv302
	end
	local luv326, luv327 = pcall(function()
		local luv328
		if type(gethui) == "function" then
			luv328 = gethui()
		end
		if not luv328 then
			luv328 = game:GetService("CoreGui")
		end
		local luv329 = Instance.new("Folder")
		luv329.Name = "luvcattt_SFX"
		luv329.Parent = luv328
		return luv329
	end)
	if luv326 and luv327 then
		luv302 = luv327
	end
	return luv302
end
local function luv330(luv331: string): string?
	if luv303[luv331] then
		return luv303[luv331]
	end
	local luv332 = luv297[luv331]
	if type(luv332) ~= "string" then
		return nil
	end
	local luv333 = luv305(luv332)
	local luv334, luv335 = pcall(function()
		if type(writefile) ~= "function" or type(getcustomasset) ~= "function" then
			return nil
		end
		local luv336 = "luvcattt_sfx_" .. luv331 .. ".wav"
		writefile(luv336, luv333)
		local luv337 = getcustomasset(luv336)
		if type(luv337) == "string" and luv337 ~= "" then
			return luv337
		end
		return nil
	end)
	if luv334 and luv335 then
		luv303[luv331] = luv335
	end
	return luv303[luv331]
end
local function luv338(luv339: string, luv340: number?, luv341: number?)
	if not luv301 then
		return
	end
	local luv342 = luv341 or 0.05
	local luv343 = os.clock()
	if luv304[luv339] and luv343 - luv304[luv339] < luv342 then
		return
	end
	local luv344 = luv330(luv339)
	if not luv344 then
		return
	end
	local luv345 = luv325()
	if not luv345 then
		return
	end
	luv304[luv339] = luv343
	pcall(function()
		local luv346 = Instance.new("Sound")
		luv346.Name = "Sfx_" .. luv339
		luv346.SoundId = luv344
		luv346.Volume = luv340 or 0.4
		luv346.Parent = luv345
		luv346:Play()
		task.delay(1.6, function()
			if luv346.Parent then
				luv346:Destroy()
			end
		end)
	end)
end

luv86.SetSoundEnabled = function(luv347: boolean)
	luv301 = luv347 and true or false
end
luv86.PlaySound = function(luv348: string, luv349: number?)
	luv338(luv348, luv349)
end
local luv350: {[Instance]: {any}} = {}

local function luv351(luv352: Instance, luv353: number, luv354: {[string]: any}, luv355: any?, luv356: any?)
	local luv357 = luv350[luv352]
	if luv357 then
		for luv358 = #luv357, 1, -1 do
			local luv359 = luv357[luv358]
			if luv359.PlaybackState == Enum.PlaybackState.Playing then
				luv359:Cancel()
			end
			table.remove(luv357, luv358)
		end
	end
	local luv360 = luv4:Create(luv352, TweenInfo.new(luv353, luv355 or Enum.EasingStyle.Quint, luv356 or Enum.EasingDirection.Out), luv354)
	local luv361 = luv350[luv352]
	if not luv361 then
		luv361 = {}
		luv350[luv352] = luv361
	end
	table.insert(luv361, luv360)
	luv360.Completed:Connect(function()
		for luv362, luv363 in ipairs(luv361) do
			if luv363 == luv360 then
				table.remove(luv361, luv362)
				break
			end
		end
		luv360:Destroy()
	end)
	luv360:Play()
	return luv360
end

local function luv364(luv365: Instance, luv366: number, luv367: {[string]: any})
	return luv351(luv365, luv366, luv367, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
end

local function luv368(luv369: GuiObject, luv370: {[string]: any}?)
	luv370 = luv370 or {}
	local luv371 = luv370.Target or luv369
	local luv372 = luv370.HoverScale or 1.018
	local luv373 = luv370.PressScale or 0.955
	local luv374 = luv370.HoverDuration or 0.16
	local luv375 = luv370.PressDuration or 0.08
	local luv376 = luv370.BaseScale or 1
	local luv377 = luv371:FindFirstChildOfClass("UIScale")
	if not luv377 then
		luv377 = luv149("UIScale", { Scale = luv376, Parent = luv371 }) :: UIScale
	else
		luv376 = luv370.BaseScale or luv377.Scale
	end
	local luv378 = false
	local luv379 = false
	local function luv380(luv381: number?)
		local luv382 = luv376
		if luv379 then
			luv382 = luv376 * luv373
		elseif luv378 then
			luv382 = luv376 * luv372
		end
		luv351(luv377, luv381 or (luv379 and luv375 or luv374), { Scale = luv382 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
	end
	local luv383 = {
		luv369.MouseEnter:Connect(function()
			luv378 = true
			if luv370.OnHover then
				luv370.OnHover(true)
			end
			luv380()
		end),
		luv369.MouseLeave:Connect(function()
			luv378 = false
			luv379 = false
			if luv370.OnHover then
				luv370.OnHover(false)
			end
			luv380()
		end),
		luv369.MouseButton1Down:Connect(function()
			luv379 = true
			luv380()
		end),
		luv369.MouseButton1Up:Connect(function()
			luv379 = false
			luv380()
		end),
	}
	luv369.Destroying:Connect(function()
		for luv384, luv385 in ipairs(luv383) do
			luv385:Disconnect()
		end
	end)
	return {
		Scale = luv377,
		SetBase = function(luv386: number)
			luv376 = luv386
			luv380(0.01)
		end,
		Disconnect = function()
			for luv387, luv388 in ipairs(luv383) do
				luv388:Disconnect()
			end
		end,
	}
end




local luv389 = {
	{ Name = "Original", Top = Color3.fromRGB(22, 23, 26), Bottom = Color3.fromRGB(8, 9, 10) },
	{ Name = "Aurora", Top = Color3.fromRGB(26, 30, 52), Bottom = Color3.fromRGB(10, 12, 22), Url = "https://img.scdn.io/i/6b1e05fa39e66_1797129722.webp" },
}
local luv390: string? = nil
local function luv391(luv392: string): string?
	if luv390 then
		return luv390
	end
	local luv393, luv394 = pcall(function()
		if type(writefile) ~= "function" or type(getcustomasset) ~= "function" then
			return nil
		end
		local luv395 = luv114(luv392)
		if type(luv395) ~= "string" or #luv395 < 64 then
			return nil
		end
		local luv396 = "luvcattt_background_v2.png"
		writefile(luv396, luv395)
		local luv397 = getcustomasset(luv396)
		if type(luv397) == "string" and luv397 ~= "" then
			return luv397
		end
		return nil
	end)
	if luv393 and luv394 then
		luv390 = luv394
		return luv394
	end
	return nil
end
local function luv398(luv399: Color3, luv400: Color3): ColorSequence
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0, luv399),
		ColorSequenceKeypoint.new(1, luv400),
	})
end

local function luv401(luv402: string): {[number]: boolean}
	local luv403: {[number]: boolean} = {}
	local luv404, luv405 = pcall(function() return getgenv() end)
	if luv404 and type(luv405) == "table" then
		local luv406 = luv405[luv402]
		if type(luv406) == "table" then
			for luv407, luv408 in pairs(luv406) do
				if type(luv407) == "number" and luv408 == true then
					luv403[luv407] = true
				end
			end
		end
	end
	return luv403
end

local function luv409(luv410: ((...any) -> ())?, ...: any)
	if not luv410 then
		return
	end
	task.spawn(function(...)
		local luv411, luv412 = pcall(luv410 :: any, ...)
		if not luv411 then
			warn("[luvcattt.cc] Callback error:", luv412)
		end
	end, ...)
end

local function luv413(): Instance
	local luv414, luv415 = pcall(function()
		if type(gethui) == "function" then
			return gethui()
		end
		return nil
	end)
	if luv414 and luv415 then
		return luv415
	end
	return game:GetService("CoreGui")
end

local function luv416(luv417: InputObject): boolean
	return luv417.UserInputType == Enum.UserInputType.MouseButton1
		or luv417.UserInputType == Enum.UserInputType.Touch
end

local function luv418(luv419: InputObject): boolean
	return luv419.UserInputType == Enum.UserInputType.MouseMovement
		or luv419.UserInputType == Enum.UserInputType.Touch
end

local function luv420(luv421: {(InputObject, boolean) -> ()}, luv422: InputObject, luv423: boolean)
	for luv424, luv425 in ipairs(luv421) do
		local luv426, luv427 = pcall(luv425, luv422, luv423)
		if not luv426 then
			warn("[luvcattt.cc] Input handler error:", luv427)
		end
	end
end

local function luv428(luv429: {RBXScriptConnection})
	for luv430, luv431 in ipairs(luv429) do
		if luv431.Connected then
			luv431:Disconnect()
		end
	end
	table.clear(luv429)
end

local luv432 = {}
luv432.__index = luv432

local luv433 = {}
luv433.__index = luv433

local luv434 = {}
luv434.__index = luv434

local function luv435(luv436: any, luv437: GuiObject, luv438: GuiObject)
	local luv439 = false
	local luv440 = false
	local luv441 = Vector2.zero
	local luv442 = luv438.Position
	local luv443 = luv436._shadow and luv436._shadow.Position or nil

	table.insert(luv436._connections, luv437.InputBegan:Connect(function(luv444)
		if luv416(luv444) then
			luv439 = true
			luv440 = false
			luv441 = luv444.Position
			luv442 = luv438.Position
			luv443 = luv436._shadow and luv436._shadow.Position or nil
		end
	end))

	table.insert(luv436._inputEnded, function(luv445)
		if luv416(luv445) then
			luv439 = false
		end
	end)

	local function luv446()
		local luv447 = workspace.CurrentCamera
		if luv447 and luv447.ViewportSize and luv447.ViewportSize.X > 0 then
			return luv447.ViewportSize
		end
		return Vector2.new(1920, 1080)
	end

	local function luv448(luv449: UDim2): UDim2
		local luv450 = luv446()
		local luv451 = luv438:FindFirstChildOfClass("UIScale")
		local luv452 = luv451 and luv451.Scale or 1
		local luv453 = (luv438.Size.X.Offset + luv438.Size.X.Scale * luv450.X) * luv452
		local luv454 = (luv438.Size.Y.Offset + luv438.Size.Y.Scale * luv450.Y) * luv452
		local luv455 = luv438.AnchorPoint.X
		local luv456 = luv438.AnchorPoint.Y
		local luv457 = 12
		local luv458 = luv457 + luv453 * luv455
		local luv459 = luv450.X - luv457 - luv453 * (1 - luv455)
		local luv460 = luv457 + luv454 * luv456
		local luv461 = luv450.Y - luv457 - luv454 * (1 - luv456)
		local luv462 = luv450.X * luv449.X.Scale + luv449.X.Offset
		local luv463 = luv450.Y * luv449.Y.Scale + luv449.Y.Offset
		if luv459 < luv458 then
			luv462 = (luv458 + luv459) / 2
		else
			luv462 = math.clamp(luv462, luv458, luv459)
		end
		if luv461 < luv460 then
			luv463 = (luv460 + luv461) / 2
		else
			luv463 = math.clamp(luv463, luv460, luv461)
		end
		return UDim2.new(
			luv449.X.Scale,
			luv462 - luv450.X * luv449.X.Scale,
			luv449.Y.Scale,
			luv463 - luv450.Y * luv449.Y.Scale
		)
	end

	table.insert(luv436._inputChanged, function(luv464)
		if not luv439 or not luv418(luv464) then
			return
		end
		local luv465 = luv464.Position - luv441
		if luv465.Magnitude > 6 then
			luv440 = true
		end
		local luv466 = luv448(UDim2.new(
			luv442.X.Scale,
			luv442.X.Offset + luv465.X,
			luv442.Y.Scale,
			luv442.Y.Offset + luv465.Y
		))
		luv438.Position = luv466
		if luv436._shadow and luv443 then
			luv436._shadow.Position = UDim2.new(
				luv443.X.Scale,
				luv443.X.Offset + (luv466.X.Offset - luv442.X.Offset),
				luv443.Y.Scale,
				luv443.Y.Offset + (luv466.Y.Offset - luv442.Y.Offset)
			)
		end
	end)
	return function()
		return luv440
	end
end

local function luv467(luv468: any)
	local luv469 = luv12.Sense()
	local luv470 = luv12.Scale(luv468._baseSize, luv468._designScale, luv469)
	local luv471 = luv470 * (luv468._uiScaleFactor or 1)
	local luv472 = luv468._uiScale.Scale
	luv468._uiScale.Scale = luv471
	luv468.Device = luv469
	if luv468._shadow then
		luv468._shadow.Size = UDim2.fromOffset((luv468._baseSize.X + 18) * luv471, (luv468._baseSize.Y + 18) * luv471)
	end
	if math.abs(luv471 - luv472) > 0.004 then
		luv468:ClosePopups()
	end
end

function luv86:CreateWindow(luv473: {[string]: any}?)
	luv473 = luv473 or {}
	local luv474 = luv473.Size or Vector2.new(1280, 760)
	local luv475 = luv473.Scale or 0.78
	local luv476 = luv473.Title or "luvcattt.cc"
	local luv477 = luv473.ToggleKey or Enum.KeyCode.RightShift
	local luv478 = luv473.Assets or {}
	luv478.Logo = luv478.Logo or luv473.Icon or luv86.DefaultAssets.Logo
	
	
	for luv479, luv480 in pairs(luv86.DefaultAssets) do
		if luv478[luv479] == nil then
			luv478[luv479] = luv480
		end
	end
	luv478.RowIcon = luv478.RowIcon or luv478.Logo

	local luv481 = luv413():FindFirstChild("LuvcatUI")
	if luv481 then
		luv481:Destroy()
	end

	local luv482 = luv149("ScreenGui", {
		Name = "LuvcatUI",
		DisplayOrder = 999,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		Parent = luv413(),
	}) :: ScreenGui

	local luv483 = luv149("Frame", {
		Name = "Veil",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(6, 6, 8),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 0,
		Parent = luv482,
	}) :: Frame

	
	
	
	local luv484: Frame? = nil
	if not luv159.Shadow then
		luv484 = luv149("Frame", {
			Name = "WindowShadow",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 8),
			Size = UDim2.fromOffset(luv474.X + 18, luv474.Y + 18),
			BackgroundColor3 = luv148.Shadow,
			BackgroundTransparency = 0.6,
			BorderSizePixel = 0,
			Parent = luv482,
		}, { luv163(24) }) :: Frame
	end

	local luv485 = luv149("Frame", {
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(luv474.X, luv474.Y),
		BackgroundColor3 = luv148.Background,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = luv482,
	}, {
		luv163(16),
		luv171(luv148.Border, luv141.Window, true),
		luv185(Color3.fromRGB(18, 18, 20), Color3.fromRGB(11, 11, 13), 115),
	}) :: Frame
	luv165(luv485, 64, 8, 0.26, 16)
	local luv486 = luv149("ImageLabel", {
		Name = "BackgroundImage",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(10, 10, 12),
		BorderSizePixel = 0,
		Image = "",
		ImageTransparency = 0.24,
		ScaleType = Enum.ScaleType.Crop,
		Visible = false,
		ZIndex = 0,
		Parent = luv485,
	}, { luv163(16) }) :: ImageLabel

	local luv487 = luv149("UIScale", { Scale = 1, Parent = luv485 }) :: UIScale
	local luv488: UIGradient? = nil

	local luv489 = luv149("Frame", {
		Name = "Topbar",
		Size = UDim2.new(1, 0, 0, 72),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = luv485,
	}) :: Frame

	luv149("Frame", {
		Name = "TopDivider",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 286, 1, 0),
		Size = UDim2.new(1, -300, 0, 1),
		BackgroundColor3 = luv148.Divider,
		BorderSizePixel = 0,
		Parent = luv489,
	})

	local luv490 = luv149("Frame", {
		Name = "Brand",
		Size = UDim2.fromOffset(286, 72),
		BackgroundTransparency = 1,
		Parent = luv489,
	}) :: Frame

	local luv491 = luv149("ImageLabel", {
		Name = "BrandCrown",
		Position = UDim2.fromOffset(16, 21),
		Size = UDim2.fromOffset(30, 30),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = luv86.IconLibrary.crown,
		ImageColor3 = Color3.new(1, 1, 1),
		ImageTransparency = 0,
		ZIndex = 3,
		Parent = luv490,
	}) :: ImageLabel
	luv488 = luv191()
	luv488.Parent = luv491

	luv273({
		Name = "Title",
		Position = UDim2.fromOffset(54, 12),
		Size = UDim2.new(1, -68, 0, 30),
		FontFace = luv137.Bold,
		Text = luv476,
		TextSize = 22,
		Parent = luv490,
	})
	luv273({
		Name = "Subtitle",
		Position = UDim2.fromOffset(54, 42),
		Size = UDim2.new(1, -68, 0, 18),
		FontFace = luv137.Medium,
		Text = "v" .. luv86.Version,
		TextColor3 = luv148.FaintText,
		TextSize = 11,
		Parent = luv490,
	})

	local luv492 = luv149("Frame", {
		Name = "TopSearch",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -140, 0.5, 0),
		Size = UDim2.fromOffset(180, 30),
		BackgroundColor3 = luv148.Selected,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = luv489,
	}, { luv163(8), luv171(luv148.Border, 0.78), luv178(0, 10, 0, 10) }) :: Frame
	luv237(luv492, {
		Name = "SearchIcon",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		ImageColor3 = luv148.FaintText,
		ImageTransparency = 0.2,
		TextColor3 = luv148.FaintText,
		TextSize = 12,
		ZIndex = 2,
		Parent = luv492,
	}, luv86.IconLibrary.search, "⌕")
	local luv493 = luv149("TextBox", {
		Name = "SearchInput",
		Position = UDim2.fromOffset(20, 0),
		Size = UDim2.new(1, -20, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		FontFace = luv137.Body,
		PlaceholderText = luvcatttPair("搜索", "Search"),
		PlaceholderColor3 = luv148.FaintText,
		Text = "",
		TextColor3 = luv148.Text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = luv492,
	}, { luv178(0, 0, 0, 0) }) :: TextBox
	
	
	
	local luv494 = luv149("Frame", {
		Name = "WindowControls",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, 0),
		Size = UDim2.fromOffset(112, 72),
		BackgroundTransparency = 1,
		Parent = luv489,
	}) :: Frame

	luv149("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		
		
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 2),
		Parent = luv494,
	})

	
	
	
	
	local luv495, luv496, luv497, luvcatttLangButton, luvcatttLangIcon
	local luv498: {{ Plate: Frame, Icon: Frame, Danger: boolean }} = {}
	do
		local function luv499(luv500: string, luv501: number, luv502: boolean?)
			local luv503 = luv279({
				Name = luv500,
				Size = UDim2.fromOffset(32, 32),
				BackgroundTransparency = 1,
				Text = "",
				LayoutOrder = luv501,
				Parent = luv494,
			}, { luv163(9) })

			local luv504 = luv149("Frame", {
				Name = "Plate",
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = luv502 and luv148.Danger or luv148.SurfaceHover,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = luv503,
			}, { luv163(9) }) :: Frame

			local luv505 = luv149("Frame", {
				Name = "Icon",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(12, 12),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = luv503,
			}) :: Frame

			table.insert(luv498, { Plate = luv504, Icon = luv505, Danger = luv502 == true })
			return luv503, luv504, luv505
		end

		local function luv506(luv507: Instance, luv508: UDim2, luv509: UDim2, luv510: number?)
			return luv149("Frame", {
				Position = luv508,
				Size = luv509,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Rotation = luv510 or 0,
				BackgroundColor3 = luv148.MutedText,
				BorderSizePixel = 0,
				Parent = luv507,
			}, { luv163(1) }) :: Frame
		end

		local luv511, luv512, luv513
		luv495, _, luv511 = luv499("Minimize", 1)
		luv506(luv511, UDim2.new(0.5, 0, 0.5, 2), UDim2.fromOffset(11, 1.6))

		luvcatttLangButton, _, luvcatttLangIcon = luv499("Language", 2)
		luv149("ImageLabel", {
			Name = "LanguageIcon",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(15, 15),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = luv86.IconLibrary["global-linear"],
			ImageColor3 = luv148.MutedText,
			ImageTransparency = 0,
			Parent = luvcatttLangIcon,
		})

		luv496, _, luv512 = luv499("Settings", 3)
		luv149("ImageLabel", {
			Name = "SettingsIcon",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(15, 15),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = luv86.IconLibrary.settings,
			ImageColor3 = luv148.MutedText,
			ImageTransparency = 0,
			Parent = luv512,
		})

		luv497, _, luv513 = luv499("Close", 4, true)
		luv506(luv513, UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(11, 1.6), 45)
		luv506(luv513, UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(11, 1.6), -45)
	end

	local luv514 = luv149("Frame", {
		Name = "Sidebar",
		Position = UDim2.fromOffset(14, 88),
		Size = UDim2.new(0, 250, 1, -102),
		BackgroundColor3 = luv148.Surface,
		BorderSizePixel = 0,
		Parent = luv485,
	}, {
		luv163(14),
		luv171(luv148.Border, luv141.Panel),
		luv185(Color3.fromRGB(30, 30, 33), Color3.fromRGB(18, 18, 20), 110),
	}) :: Frame
	luv165(luv514, 16, 0, 0.7, 5)
	luv149("Frame", {
		Name = "SidebarDivider",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = luv514,
	})

	local luv515 = luv149("ScrollingFrame", {
		Name = "TabList",
		Position = UDim2.fromOffset(10, 16),
		Size = UDim2.new(1, -20, 1, -112),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = luv148.Border,
		ScrollBarImageTransparency = 0.35,
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Parent = luv514,
	}, { luv183(4), luv178(0, 2, 0, 2) }) :: ScrollingFrame

	local luv516 = luv149("Frame", {
		Name = "Footer",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 12, 1, -12),
		Size = UDim2.new(1, -24, 0, 72),
		BackgroundColor3 = luv148.SurfaceHover,
		BorderSizePixel = 0,
		Parent = luv514,
	}, { luv163(12), luv171(luv148.Border, luv141.Panel) }) :: Frame
	luv165(luv516, 10, 0, 0.74, 3)

	local luv517 = luv473.UserName or (luv9 and luv9.DisplayName) or "Player"
	if type(luv517) ~= "string" or luv517 == "" then
		luv517 = "Player"
	end
	local luv518 = 0
	if luv9 then
		local luv519, luv520 = pcall(function()
			return tonumber(luv9.UserId)
		end)
		if luv519 and luv520 then
			luv518 = luv520
		end
	end
	local luv521 = luv149("Frame", {
		Name = "LocalAvatar",
		Position = UDim2.fromOffset(10, 16),
		Size = UDim2.fromOffset(40, 40),
		BackgroundColor3 = luv148.Selected,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = luv516,
	}, { luv163(20), luv171(luv148.Border, 0.72) }) :: Frame
	luv273({
		Name = "LocalAvatarFallback",
		Size = UDim2.fromScale(1, 1),
		FontFace = luv137.Bold,
		Text = string.upper(string.sub(luv517, 1, 1)),
		TextColor3 = luv148.MutedText,
		TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		Parent = luv521,
	})
	if luv518 > 0 then
		luv149("ImageLabel", {
			Name = "LocalAvatarImage",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", luv518),
			ImageTransparency = 0,
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = 2,
			Parent = luv521,
		}, { luv163(20) })
	end

	luv273({
		Position = UDim2.fromOffset(60, 10),
		Size = UDim2.new(1, -72, 0, 24),
		FontFace = luv137.Bold,
		Text = luv517,
		TextSize = 14,
		Parent = luv516,
	})
	
	
	
	luv273({
		Name = "FooterStatus",
		Position = UDim2.fromOffset(60, 34),
		Size = UDim2.new(1, -72, 0, 20),
		FontFace = luv137.Medium,
		Text = luv473.UserStatus or ("luvcattt.cc v" .. luv86.Version),
		TextColor3 = luv148.MutedText,
		TextSize = 11,
		Parent = luv516,
	})
	
	

	local luv522 = luv149("Frame", {
		Name = "Content",
		Position = UDim2.fromOffset(276, 88),
		Size = UDim2.new(1, -290, 1, -102),
		BackgroundColor3 = luv148.Surface,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = luv485,
	}, {
		luv163(14),
		luv171(luv148.Border, luv141.Panel),
		luv185(Color3.fromRGB(29, 29, 32), Color3.fromRGB(17, 17, 19), 105),
	}) :: Frame
	luv165(luv522, 16, 0, 0.7, 5)
	
	
	
	local luv523 = luv149("Frame", {
		Name = "Pages",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = luv522,
	}) :: Frame


	
	
	
	local luv524 = luv149("Frame", {
		Name = "Overlay",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 40,
		Parent = luv482,
	}) :: Frame

	local luv525: UIGradient? = nil
	local luv526 = luv279({
		Name = "MiniDock",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 24),
		Size = UDim2.fromOffset(156, 36),
		BackgroundTransparency = 1,
		Text = "",
		Visible = false,
		ClipsDescendants = true,
		ZIndex = 60,
		Parent = luv482,
	}, { luv163(18) }) :: TextButton
	luv149("UIScale", { Scale = 1, Parent = luv526 })

	local luv527 = luv149("Frame", {
		Name = "MiniContent",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 60,
		Parent = luv526,
	}) :: Frame

	local luv528 = luv149("Frame", {
		Name = "MiniPlate",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = luv148.Surface,
		BackgroundTransparency = 0.04,
		BorderSizePixel = 0,
		ZIndex = 60,
		Parent = luv527,
	}, {
		luv163(18),
		luv171(luv148.Border, luv141.Panel, true),
		luv185(Color3.fromRGB(29, 29, 32), Color3.fromRGB(18, 18, 20), 115),
	}) :: Frame
	luv165(luv526, 28, 2, 0.28, 8)

	local luv529 = luv149("ImageLabel", {
		Name = "MiniCrown",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 6, 0.5, 0),
		Size = UDim2.fromOffset(24, 24),
		BackgroundColor3 = luv148.Selected,
		BorderSizePixel = 0,
		Image = luv86.IconLibrary.crown,
		ImageColor3 = Color3.new(1, 1, 1),
		ImageTransparency = 0,
		ZIndex = 62,
		Parent = luv527,
	}, { luv163(12), luv171(luv148.Border, 0.72) }) :: ImageLabel
	luv525 = luv191()
	luv525.Parent = luv529

	luv273({
		Name = "MiniTitle",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 36, 0.5, 0),
		Size = UDim2.new(1, -88, 1, 0),
		FontFace = luv137.Semibold,
		Text = luv476,
		TextSize = 12,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 62,
		Parent = luv527,
	})

	local luv530 = luv149("Frame", {
		Name = "MiniSignal",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -32, 0.5, 0),
		Size = UDim2.fromOffset(28, 16),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 62,
		Parent = luv527,
	}) :: Frame
	local luv531 = { 5, 9, 12, 8 }
	local luv532: {Frame} = {}
	for luv533, luv534 in ipairs(luv531) do
		local luv535 = luv149("Frame", {
			Name = "Bar" .. luv533,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(3 + (luv533 - 1) * 6.5, 10),
			Size = UDim2.fromOffset(2.5, luv534),
			BackgroundColor3 = luv148.Text,
			BackgroundTransparency = 0.12,
			BorderSizePixel = 0,
			ZIndex = 62,
			Parent = luv530,
		}, { luv163(1.5) }) :: Frame
		table.insert(luv532, luv535)
		table.insert(luvcatttAccentTargets, { luv535, "accent" })
	end
	luv273({
		Name = "MiniCount",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -9, 0.5, 0),
		Size = UDim2.fromOffset(18, 16),
		FontFace = luv137.Bold,
		Text = tostring(#luv7:GetPlayers()),
		TextColor3 = luv148.Text,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 62,
		Parent = luv527,
	})

	local luv536 = luv528:FindFirstChildOfClass("UIStroke")
	local luv537 = luv536 and (luv536:FindFirstChildOfClass("UIGradient") :: UIGradient?)
	if luv536 then
		luv536.Thickness = 1.8
	end
	if luv537 then
		luv537.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.12),
			NumberSequenceKeypoint.new(0.55, 0.2),
			NumberSequenceKeypoint.new(1, 0.3),
		})
	end
	local function luv538(luv539: boolean)
		if luv536 then
			luv364(luv536, 0.2, { Transparency = luv539 and 0 or 0.14 })
		end
	end
	luv368(luv526, { Target = luv527, HoverScale = 1.02, PressScale = 0.97, OnHover = luv538 })

	local luv540 = setmetatable({
		Gui = luv482,
		Root = luv485,
		Overlay = luv524,
		_shadow = luv484,
		Sidebar = luv514,
		TabList = luv515,
		Pages = luv523,
		Theme = luv148,
		Assets = luv478,
		Tabs = {},
		Flags = {},
		_connections = {},
		_inputBegan = {},
		_inputChanged = {},
		_inputEnded = {},
		_popups = {},
		
		
		PageTitle = luv473.PageTitle,
		_baseSize = luv474,
		_designScale = math.clamp(luv475, 0.48, 1),
		Device = luv12.Sense(),
		_uiScale = luv487,
		_selectedTab = nil,
		_visible = true,
		_minimized = false,
		_destroyed = false,
		_veilFrame = luv483,
		_miniDock = luv526,
		_veilStrength = (luv18.Kind == "Phone" or luv18.Kind == "Tablet") and 12 or 18,
		_fontIndex = 7,
		_fontName = "Marker",
		_accentIndex = 0,
		_settingsPopup = nil,
		_whitelist = luv401("__LuvcatWhitelist"),
		_blacklist = luv401("__LuvcatBlacklist"),
		_uiScaleFactor = luvcatttMobileUi and 1.22 or 1,
		_bgIndex = 1,
	}, luv432)

	local luv544 = { 4, 5, 6, 5 }
	table.insert(luv540._connections, luv5.Heartbeat:Connect(function(luv546)
		if luv540._destroyed or not luv540._visible then
			return
		end
		local luv547 = math.clamp(luv546, 0, 0.05)
		local luv548 = tick()
		local luvcatttOn = false
		local luvcatttEase = math.clamp(luv547 * 7, 0, 1)
		for luv549, luv550 in ipairs(luv532) do
			local luv551
			if luvcatttOn then
				luv551 = 5 + (math.sin(luv548 * (1.25 + luv549 * 0.32) + luv549 * 1.1) * 0.6 + math.sin(luv548 * (2.1 - luv549 * 0.18) + luv549 * 2.2) * 0.4) * 2.4
			else
				luv551 = 4 + (math.sin(luv548 * 0.9 + luv549 * 1.05) * 0.5 + 0.5) * 1.5
			end
			luv544[luv549] += (luv551 - luv544[luv549]) * luvcatttEase
			luv550.Size = UDim2.fromOffset(2.5, luv544[luv549])
			luv550.Position = UDim2.fromOffset(3 + (luv549 - 1) * 6.5, 13 - luv544[luv549] / 2)
		end
	end))
	table.insert(luv540._connections, luv3.InputBegan:Connect(function(luv552, luv553)
		if not luv553 and luv552.KeyCode == luv477 then
			luv540:Toggle()
		end
		luv420(luv540._inputBegan, luv552, luv553)
	end))
	table.insert(luv540._connections, luv3.InputChanged:Connect(function(luv554, luv555)
		luv420(luv540._inputChanged, luv554, luv555)
	end))
	table.insert(luv540._connections, luv3.InputEnded:Connect(function(luv556, luv557)
		luv420(luv540._inputEnded, luv556, luv557)
	end))
	table.insert(luv540._connections, luv493:GetPropertyChangedSignal("Text"):Connect(function()
		local luv558 = string.lower(tostring(luv493.Text or ""))
		for luv559, luv560 in ipairs(luv540.Tabs) do
			local luv561 = luv558 == "" or string.find(string.lower(luv560.Name), luv558, 1, true) ~= nil
			luv560.Button.Visible = luv561
			luv560.Button.LayoutOrder = luv560.Order
		end
	end))

	luv435(luv540, luv489, luv485)
	local luv562 = luv435(luv540, luv526, luv526)
	luv467(luv540)

	local luv563 = getgenv()
	luv563.__LuvcatFontIndex = 7
	if type(luv563.__LuvcatIconPack) == "number" then
		luv540:SetIconPack(luv563.__LuvcatIconPack)
	end
	luv563.__LuvcatUIScale = luv540._uiScaleFactor
	if type(luv563.__LuvcatBackground) == "number" then
		luv540._bgIndex = math.clamp(math.floor(luv563.__LuvcatBackground), 1, #luv389)
	end
	do
		luv487.Scale = luv487.Scale * luv540._uiScaleFactor
		local luv564 = luv389[luv540._bgIndex]
		local luv565 = luv485:FindFirstChildOfClass("UIGradient")
		if luv565 and luv564 then
			luv565.Color = luv398(luv564.Top, luv564.Bottom)
		end
	end

	luv83(luv540._veilStrength)
	luv364(luv483, 0.4, { BackgroundTransparency = 0.46 })

	luv12.WatchCapabilities(function()
		if not luv540._destroyed then
			luv467(luv540)
		end
	end)

	if workspace.CurrentCamera then
		table.insert(luv540._connections, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
			luv467(luv540)
		end))
	end

	
	
	
	
	table.insert(luv540._connections, luv495.MouseButton1Click:Connect(function()
		luv540:SetMinimized(true)
	end))

	table.insert(luv540._connections, luv526.MouseButton1Click:Connect(function()
		if luv562 and luv562() then
			return
		end
		luv540:SetMinimized(false)
	end))


	table.insert(luv540._connections, luvcatttLangButton.MouseButton1Click:Connect(function()
		luv338("Confirm", 0.4)
		luvcatttSetLang(luvcatttLang == "zh" and "en" or "zh")
	end))

	table.insert(luv540._connections, luv496.MouseButton1Click:Connect(function()
		luv540:ToggleSettings()
	end))

	table.insert(luv540._connections, luv497.MouseButton1Click:Connect(function()
		luv540:PlayClose()
	end))

	for luv566, luv567 in ipairs({ luv495, luvcatttLangButton, luv496, luv497 }) do
		local luv568 = luv498[luv566]
		local luv569: UIScale? = nil
		if luv566 == 2 then
			for luv570, luv571 in ipairs(luv568.Icon:GetChildren()) do
				if luv571:IsA("Frame") then
					local luv572 = luv571:FindFirstChildOfClass("UIScale")
					if luv572 then
						luv569 = luv572
						break
					end
				end
			end
		end
		local function luv573(luv574: boolean)
			local luv575 = 1
			if luv574 then
				luv575 = luv568.Danger and 0.24 or 0.12
			end
			luv364(luv568.Plate, 0.16, { BackgroundTransparency = luv575 })
			local luv576 = luv574 and (luv568.Danger and luv148.White or luv148.Text) or luv148.MutedText
			for luv577, luv578 in ipairs(luv568.Icon:GetChildren()) do
				if luv578:IsA("Frame") then
					luv364(luv578, 0.14, { BackgroundColor3 = luv576 })
					local luv579 = luv578:FindFirstChildOfClass("UIStroke")
					if luv579 then
						luv364(luv579, 0.14, { Color = luv576 })
					end
				elseif luv578:IsA("ImageLabel") then
					luv364(luv578, 0.14, { ImageColor3 = luv576 })
				end
			end
			if luv569 then
				luv351(luv569, luv574 and 0.42 or 0.3, { Scale = luv574 and 1.08 or 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			end
		end
		luv368(luv567, { HoverScale = 1.03, PressScale = 0.94, OnHover = luv573 })
		if luv566 == 2 then
			table.insert(luv540._connections, luv567.MouseButton1Click:Connect(function()
				if luv569 then
					luv569.Scale = 0.86
					luv351(luv569, 0.44, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
				end
			end))
		end
	end

	if luv473.AnimatedBorder ~= false then
		local luv580 = luv485:FindFirstChildOfClass("UIStroke") :: UIStroke?
		if luv580 then
			luv580.Enabled = false
		end
		if luv536 then
			luv536.Enabled = false
		end
		if luv159.Shadow then
			luv149("UIShadow", {
				BlurRadius = UDim.new(0, 26),
				Spread = UDim2.fromOffset(1, 1),
				Offset = UDim2.fromOffset(0, 0),
				Color = Color3.fromRGB(226, 228, 234),
				Transparency = 0.88,
				Parent = luv485,
			})
			luv149("UIShadow", {
				BlurRadius = UDim.new(0, 14),
				Spread = UDim2.fromOffset(0, 0),
				Offset = UDim2.fromOffset(0, 0),
				Color = Color3.fromRGB(226, 228, 234),
				Transparency = 0.9,
				Parent = luv526,
			})
		end
	end

	table.insert(luv540._connections, luv5.Heartbeat:Connect(function()
		if luv540._destroyed or not luv540._visible then
			return
		end
		local luv581 = tick()
		local luv582 = luv488
		if luv582 then
			luv582.Rotation = (luv581 * 42) % 360
			luv582.Offset = Vector2.new(math.sin(luv581 * 1.2) * 0.16, math.cos(luv581 * 0.9) * 0.16)
		end
	local luv583 = luv525
	if luv583 then
		luv583.Rotation = (luv581 * -48) % 360
		luv583.Offset = Vector2.new(math.cos(luv581 * 1.1) * 0.16, math.sin(luv581 * 0.8) * 0.16)
	end
end))

do
	local luv584 = luv149("Frame", {
		Name = "SnowLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 90,
		Parent = luv485,
	}) :: Frame
	local luv585: { { Instance: ImageLabel, X: number, Y: number, Speed: number, Drift: number, Phase: number, Spin: number } } = {}
	for luv586 = 1, 26 do
		local luv587 = 8 + (luv586 % 4) * 3
		local luv588 = luv149("ImageLabel", {
			Name = "Flake" .. luv586,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(luv587, luv587),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = luv324 or "",
			ImageColor3 = luv148.White,
			ImageTransparency = 0.25 + (luv586 % 5) * 0.09,
			ZIndex = 91,
			Parent = luv584,
		}) :: ImageLabel
		table.insert(luv585, {
			Instance = luv588,
			X = ((luv586 * 137) % 1000) / 1000,
			Y = ((luv586 * 73) % 1000) / 1000,
			Speed = 0.025 + (luv586 % 7) * 0.008,
			Drift = 0.008 + (luv586 % 4) * 0.004,
			Phase = luv586 * 0.7,
			Spin = (luv586 % 2 == 0 and 1 or -1) * (12 + luv586 % 18),
		})
	end
	table.insert(luv540._connections, luv5.Heartbeat:Connect(function(luv589)
		if luv540._destroyed or not luv540._visible or luv540._minimized then
			return
		end
		local luv590 = tonumber(luv584.AbsoluteSize.X) or 0
		local luv591 = tonumber(luv584.AbsoluteSize.Y) or 0
		if luv590 <= 0 or luv591 <= 0 then
			return
		end
		local luv592 = tick()
		local luv593 = math.clamp(luv589, 0, 0.05)
		for luv594, luv595 in ipairs(luv585) do
			luv595.Y += luv595.Speed * luv593
			if luv595.Y > 1.02 then
				luv595.Y = -0.02
				luv595.X = ((luv595.X + 0.37) % 1)
			end
			local luv596 = math.sin(luv592 * 0.9 + luv595.Phase) * luv595.Drift
			luv595.Instance.Position = UDim2.new((luv595.X + luv596) % 1, 0, luv595.Y, 0)
			luv595.Instance.Rotation = (luv595.Instance.Rotation + luv595.Spin * luv593) % 360
		end
	end))
end

	return luv540
end

local luv597 = {
	{ Name = "Frost", Color = Color3.fromRGB(126, 168, 255) },
	{ Name = "Rose", Color = Color3.fromRGB(236, 143, 158) },
	{ Name = "Amber", Color = Color3.fromRGB(238, 185, 108) },
	{ Name = "Mint", Color = Color3.fromRGB(126, 214, 182) },
	{ Name = "Sky", Color = Color3.fromRGB(126, 181, 232) },
	{ Name = "Violet", Color = Color3.fromRGB(181, 150, 232) },
	{ Name = "Coral", Color = Color3.fromRGB(240, 128, 128) },
	{ Name = "Lime", Color = Color3.fromRGB(178, 224, 110) },
}

local function luv598(luv599: any)
	if luv599._settingsPopup then
		return luv599._settingsMenu
	end
	local luv600 = luv599.Overlay
	local luv601 = luv149("Frame", {
		Name = "SettingsMenu",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, 54),
		Size = UDim2.fromOffset(248, 520),
		BackgroundColor3 = luv148.SurfaceHover,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Visible = false,
		ZIndex = 30,
		Parent = luv599.Root,
	}, {
		luv163(12),
		luv171(luv148.Border, 0.76),
		luv185(Color3.fromRGB(37, 37, 41), Color3.fromRGB(23, 23, 26), 105),
	}) :: Frame
	local luv602 = luv149("UIScale", { Scale = 0.9, Parent = luv601 }) :: UIScale
	luv165(luv601, 16, 0, 0.62, 5)

	local luv603 = luv149("ScrollingFrame", {
		Name = "List",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = luv148.Border,
		ScrollBarImageTransparency = 0.4,
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 31,
		Parent = luv601,
	}, { luv178(10, 10, 12, 10), luv183(5) }) :: ScrollingFrame

	local function luv604(luv605: string, luv606: number)
		return luv273({
			Name = "Caption",
			LayoutOrder = luv606,
			Size = UDim2.new(1, 0, 0, 18),
			FontFace = luv137.Semibold,
			Text = luv605,
			TextColor3 = luv148.FaintText,
			TextSize = 9,
			ZIndex = 32,
			Parent = luv603,
		})
	end

	luv604(luvcatttPair("字体", "TYPEFACE"), 1)
	local luv607 = luv133()
	local luv608: { { Index: number, Row: Frame, Surface: Frame, Indicator: Frame, Check: TextLabel, Face: Font } } = {}
	for luv609, luv610 in ipairs(luv607) do
		local luv611 = luv610.Build()
		local luv612 = luv610.Pixel and (luv611.Mono or luv611.Body) or luv611.Medium
		local luv613 = luv279({
			Name = "FontOption" .. luv609,
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundTransparency = 1,
			Text = "",
			LayoutOrder = luv609 + 1,
			ZIndex = 32,
			Parent = luv603,
		}, { luv163(7) }) :: TextButton
		local luv614 = luv149("Frame", {
			Name = "Surface",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = luv148.Selected,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 32,
			Parent = luv613,
		}, { luv163(7) }) :: Frame
		local luv615 = luv149("Frame", {
			Name = "Indicator",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.new(0, 2, 0, 0),
			BackgroundColor3 = luv148.Accent,
			BorderSizePixel = 0,
			ZIndex = 34,
			Parent = luv613,
		}, { luv163(2) }) :: Frame
		luv273({
			Name = "FontName",
			Position = UDim2.fromOffset(10, 0),
			Size = UDim2.new(1, -38, 1, 0),
			FontFace = luv612,
			Text = luv610.Name,
			TextSize = luv610.Pixel and 11 or 12,
			TextColor3 = luv148.Text,
			ZIndex = 34,
			Parent = luv613,
		})
		local luv616 = luv237(luv613, {
			Name = "Check",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(14, 14),
			ImageColor3 = luv148.Accent,
			TextColor3 = luv148.Accent,
			TextSize = 11,
			ZIndex = 34,
			Parent = luv613,
		}, luv86.IconLibrary.check, "✓")
		luv368(luv613, { HoverScale = 1.005, PressScale = 0.985, HoverDuration = 0.16, PressDuration = 0.08 })
		table.insert(luv599._connections, luv613.MouseButton1Click:Connect(function()
			luv338("Tap", 0.4)
			luv599:SetFont(luv609, true)
		end))
		table.insert(luv608, { Index = luv609, Row = luv613, Surface = luv614, Indicator = luv615, Check = luv616, Face = luv612 })
	end

	local luv617 = luv604(luvcatttPair("强调色", "ACCENT"), #luv607 + 2)
	luv617.Visible = false
	local luv618: { { Index: number, Swatch: Frame, Ring: Frame } } = {}
	local luv619 = luv149("Frame", {
		Name = "AccentRow",
		Visible = false,
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = #luv607 + 3,
		ZIndex = 32,
		Parent = luv603,
	}) :: Frame
	do
		local luv620 = luv149("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 10),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
		luv620.Parent = luv619
	end
	for luv621, luv622 in ipairs(luv597) do
		local luv623 = luv279({
			Name = "Swatch" .. luv621,
			Size = UDim2.fromOffset(26, 26),
			BackgroundTransparency = 1,
			Text = "",
			LayoutOrder = luv621,
			ZIndex = 33,
			Parent = luv619,
		}, { luv163(15) }) :: TextButton
		local luv624 = luv149("Frame", {
			Name = "Ring",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = luv148.Border,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 33,
			Parent = luv623,
		}, { luv163(15), luv171(luv148.Border, luv141.Control) }) :: Frame
		local luv625 = luv149("Frame", {
			Name = "Color",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(16, 16),
			BackgroundColor3 = luv622.Color,
			BorderSizePixel = 0,
			ZIndex = 34,
			Parent = luv623,
		}, { luv163(8) }) :: Frame
		luv625:SetAttribute("__accentSwatch", true)
		luv623:SetAttribute("__accentSwatch", true)
		luv149("UIScale", { Scale = 1, Parent = luv625 })
		table.insert(luv618, { Index = luv621, Holder = luv623, Swatch = luv625, Ring = luv624, Color = luv622.Color })

		local luv626 = false
		local luv627: any = nil
		local function luv628()
			local luv629 = luv625:FindFirstChildOfClass("UIScale")
			if luv629 then
				luv629.Scale = 0.82
				luv351(luv629, 0.32, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			end
			luv364(luv624, 0.18, { BackgroundTransparency = 0 })
		end
		table.insert(luv599._connections, luv623.MouseButton1Down:Connect(function()
			luv626 = true
			luv628()
		end))
		table.insert(luv599._connections, luv623.MouseButton1Up:Connect(function()
			luv626 = false
		end))
		table.insert(luv599._connections, luv623.MouseEnter:Connect(function()
			luv364(luv624, 0.16, { BackgroundTransparency = 0.5 })
		end))
		table.insert(luv599._connections, luv623.MouseLeave:Connect(function()
			luv626 = false
			luv364(luv624, 0.18, { BackgroundTransparency = 1 })
		end))
		table.insert(luv599._connections, luv623.MouseButton1Click:Connect(function()
			luv338("Confirm", 0.4)
			luv599:SetAccent(luv621)
			luv628()
		end))
		table.insert(luv599._connections, luv5.Heartbeat:Connect(function()
			if luv626 then
				local luv630 = luv625:FindFirstChildOfClass("UIScale")
				if luv630 and luv630.Scale < 1.06 then
					luv630.Scale = math.min(1.06, luv630.Scale + 0.02)
				end
			end
		end))
	end

	luv604(luvcatttPair("界面缩放", "UI SCALE"), #luv607 + 4)
	local luv631 = luv149("Frame", {
		Name = "UIScaleRow",
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = #luv607 + 5,
		ZIndex = 32,
		Parent = luv603,
	}) :: Frame
	do
		local luv632 = luv149("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
		luv632.Parent = luv631
	end
	local luv633: { { Index: number, Btn: TextButton, Surface: Frame } } = {}
	local luv634 = { 1.0, 1.2, 1.4, 1.6 }
	for luv635, luv636 in ipairs(luv634) do
		local luv637 = luv279({
			Name = "ScaleOption" .. luv635,
			Size = UDim2.fromOffset(44, 26),
			BackgroundTransparency = 1,
			Text = math.floor(luv636 * 100) .. "%",
			FontFace = luv137.Medium,
			TextColor3 = luv148.Text,
			TextSize = 10,
			LayoutOrder = luv635,
			ZIndex = 33,
			Parent = luv631,
		}, { luv163(7) }) :: TextButton
		local luv638 = luv149("Frame", {
			Name = "Surface",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = luv148.Selected,
			BackgroundTransparency = 0.75,
			BorderSizePixel = 0,
			ZIndex = 33,
			Parent = luv637,
		}, { luv163(7), luv171(luv148.Border, 0.76) }) :: Frame
		table.insert(luv599._connections, luv637.MouseButton1Click:Connect(function()
			luv338("Tap", 0.38)
			luv599:SetUIScale(luv636)
		end))
		table.insert(luv633, { Index = luv635, Btn = luv637, Surface = luv638 })
	end

	local luv639 = luv604(luvcatttPair("图标包", "ICON PACK"), #luv607 + 6)
	luv639.Visible = false
	local luv640 = luv149("Frame", {
		Name = "IconPackRow",
		Visible = false,
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = #luv607 + 7,
		ZIndex = 32,
		Parent = luv603,
	}) :: Frame
	do
		local luv641 = luv149("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
		luv641.Parent = luv640
	end
	local luv642: { { Index: number, Surface: Frame } } = {}
	for luv643, luv644 in ipairs(luv86.IconPacks) do
		local luv645 = luv279({
			Name = "IconPack" .. luv643,
			Size = UDim2.fromOffset(48, 26),
			BackgroundTransparency = 1,
			Text = luv644.Name,
			FontFace = luv137.Medium,
			TextColor3 = luv148.Text,
			TextSize = 10,
			LayoutOrder = luv643,
			ZIndex = 33,
			Parent = luv640,
		}, { luv163(7) }) :: TextButton
		local luv646 = luv149("Frame", {
			Name = "Surface",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = luv148.Selected,
			BackgroundTransparency = 0.75,
			BorderSizePixel = 0,
			ZIndex = 33,
			Parent = luv645,
		}, { luv163(7) }) :: Frame
		table.insert(luv642, { Index = luv643, Surface = luv646 })
		luv368(luv645, { HoverScale = 1.02, PressScale = 0.97, HoverDuration = 0.14, PressDuration = 0.08 })
		table.insert(luv599._connections, luv645.MouseButton1Click:Connect(function()
			luv599:SetIconPack(luv643)
		end))
	end
	local function luv647(luv648: number)
		for luv649, luv650 in ipairs(luv642) do
			luv364(luv650.Surface, 0.18, { BackgroundTransparency = (luv650.Index == luv648) and 0.35 or 0.78 })
		end
	end

	local luv651 = luv604(luvcatttPair("背景", "BACKGROUND"), #luv607 + 8)
	luv651.Visible = false
	local luv652 = luv149("Frame", {
		Name = "BackgroundRow",
		Visible = false,
		Size = UDim2.new(1, 0, 0, 56),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = #luv607 + 9,
		ZIndex = 32,
		Parent = luv603,
	}) :: Frame
	do
		local luv653 = luv149("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
		luv653.Parent = luv652
	end
	local luv654: { { Index: number, Holder: TextButton, Stroke: UIStroke, Color: Color3 } } = {}
	for luv655 = 1, luv599:GetBackgroundCount() do
		local luv656 = luv389[luv655]
		local luv657 = luv279({
			Name = "BackgroundOption" .. luv655,
			Size = UDim2.new(0.5, -4, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			LayoutOrder = luv655,
			ZIndex = 33,
			Parent = luv652,
		}, { luv163(12) }) :: TextButton
		local luv658 = luv149("Frame", {
			Name = "Color",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = luv656.Top,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ZIndex = 34,
			Parent = luv657,
		}, { luv163(12) }) :: Frame
		luv149("UIGradient", {
			Color = luv398(luv656.Top, luv656.Bottom),
			Rotation = 115,
			Parent = luv658,
		})
		if luv656.Url and luv652.Visible then
			local luv659 = luv149("ImageLabel", {
				Name = "Preview",
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = "",
				ImageTransparency = 1,
				ScaleType = Enum.ScaleType.Crop,
				ZIndex = 35,
				Parent = luv658,
			}, { luv163(12) }) :: ImageLabel
			if luv390 then
				luv659.Image = luv390
				luv659.ImageTransparency = 0
			else
				pcall(function()
					task.spawn(function()
						local luv660 = luv391(luv656.Url)
						if luv660 and luv659.Parent then
							luv659.Image = luv660
							luv364(luv659, 0.35, { ImageTransparency = 0 })
						end
					end)
				end)
			end
		end
		luv273({
			Name = "BgName",
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 9, 1, -7),
			Size = UDim2.new(1, -18, 0, 16),
			FontFace = luv137.Semibold,
			Text = luv656.Name,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 10,
			TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
			TextStrokeTransparency = 0.55,
			ZIndex = 37,
			Parent = luv658,
		})
		local luv661 = luv171(luv148.Accent, 1, false)
		luv149("Frame", {
			Name = "Ring",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 36,
			Parent = luv657,
		}, { luv163(12), luv661 })
		table.insert(luv599._connections, luv657.MouseButton1Click:Connect(function()
			luv338("Whoosh", 0.36)
			luv599:SetBackground(luv655)
		end))
		table.insert(luv654, { Index = luv655, Holder = luv657, Stroke = luv661, Color = luv656.Top })
	end

	local luv662 = {}
	function luv662.Close()
		if not luv601.Visible then
			return
		end
		luv602.Scale = 1
		luv351(luv602, 0.18, { Scale = 0.9 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		luv364(luv601, 0.16, { BackgroundTransparency = 1 })
		task.delay(0.19, function()
			luv601.Visible = false
			luv601.Position = UDim2.new(1, -14, 0, 54)
		end)
	end
	function luv662.Open()
		luv599:ClosePopups(luv662)
		luv662.RefreshFont(luv599._fontIndex or 0)
		luv662.RefreshAccent(luv599._accentIndex or 0)
		luv662.RefreshIconPack(luv599._iconPack or 1)
		luv662.RefreshUIScale(luv599._uiScaleFactor or 1)
		luv662.RefreshBackground(luv599._bgIndex or 1)
		luv601.Visible = true
		luv364(luv601, 0.18, { BackgroundTransparency = 0 })
		luv602.Scale = 0.86
		luv601.Position = UDim2.new(1, -14, 0, 48)
		luv351(luv602, 0.42, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		luv351(luv601, 0.36, { Position = UDim2.new(1, -14, 0, 54) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	end
	function luv662.RefreshFont(luv663: number)
		for luv664, luv665 in ipairs(luv608) do
			local luv666 = luv665.Index == luv663
			luv364(luv665.Surface, 0.2, { BackgroundTransparency = luv666 and 0.62 or 1 })
			if luv665.Check:IsA("ImageLabel") then
				luv364(luv665.Check, 0.2, { ImageTransparency = luv666 and 0 or 1 })
			else
				luv364(luv665.Check, 0.2, { TextTransparency = luv666 and 0 or 1 })
			end
			luv351(luv665.Indicator, 0.34, { Size = luv666 and UDim2.new(0, 2, 0, 18) or UDim2.new(0, 2, 0, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		end
	end
	function luv662.RefreshAccent(luv667: number)
		for luv668, luv669 in ipairs(luv618) do
			local luv670 = luv669.Index == luv667
			luv364(luv669.Ring, 0.2, { BackgroundTransparency = luv670 and 0 or 1 })
		end
	end
	function luv662.RefreshIconPack(luv671: number)
		if luv647 then
			luv647(luv671)
		end
	end
	function luv662.RefreshUIScale(luv672: number)
		for luv673, luv674 in ipairs(luv633) do
			local luv675 = math.abs(luv634[luv674.Index] - luv672) < 0.01
			luv364(luv674.Surface, 0.18, { BackgroundTransparency = luv675 and 0.35 or 0.78 })
		end
	end
	function luv662.RefreshBackground(luv676: number)
		for luv677, luv678 in ipairs(luv654) do
			local luv679 = luv678.Index == luv676
			if luv678.Stroke then
				luv364(luv678.Stroke, 0.2, { Transparency = luv679 and 0 or 1 })
			end
		end
	end
	function luv662.IsOpen()
		return luv601.Visible
	end
	table.insert(luv599._popups, luv662)
	luv599._settingsPopup = luv662
	luv599._refreshFontOptions = function(luv680: number)
		luv662.RefreshFont(luv680)
	end
	luv599._refreshAccentOptions = function(luv681: number)
		luv662.RefreshAccent(luv681)
	end
	luv599._refreshIconPack = function(luv682: number)
		luv662.RefreshIconPack(luv682)
	end
	luv599._refreshUIScale = function(luv683: number)
		luv662.RefreshUIScale(luv683)
	end
	luv599._refreshBackground = function(luv684: number)
		luv662.RefreshBackground(luv684)
	end
	luv604(luvcatttPair("语言", "LANGUAGE"), #luv607 + 10)
	local luvcatttLangRow = luv149("Frame", {
		Name = "LanguageRow",
		Size = UDim2.new(1, 0, 0, 34),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = #luv607 + 11,
		ZIndex = 32,
		Parent = luv603,
	}) :: Frame
	do
		local luvcatttLangLayout = luv149("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
		luvcatttLangLayout.Parent = luvcatttLangRow
	end
	local luvcatttLangBtns = {}
	for luvcatttLi, luvcatttLp in ipairs({ { "zh", "中文 / Chinese" }, { "en", "English / 英文" } }) do
		local luvcatttLb = luv279({
			Name = "LangOption" .. luvcatttLi,
			Size = UDim2.fromOffset(120, 28),
			BackgroundTransparency = 1,
			Text = luvcatttLp[2],
			FontFace = luv137.Medium,
			TextColor3 = luv148.Text,
			TextSize = 11,
			LayoutOrder = luvcatttLi,
			ZIndex = 33,
			Parent = luvcatttLangRow,
		}, { luv163(7) }) :: TextButton
		local luvcatttLs = luv149("Frame", {
			Name = "Surface",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = luv148.Selected,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 33,
			Parent = luvcatttLb,
		}, { luv163(7) }) :: Frame
		luvcatttLangBtns[luvcatttLp[1]] = luvcatttLs
		luv368(luvcatttLb, { HoverScale = 1.02, PressScale = 0.97, HoverDuration = 0.14, PressDuration = 0.08 })
		table.insert(luv599._connections, luvcatttLb.MouseButton1Click:Connect(function()
			luv338("Confirm", 0.4)
			luvcatttSetLang(luvcatttLp[1])
		end))
	end
	luvcatttLangRefresh = function(luvcatttCur)
		for luvcatttK, luvcatttS in pairs(luvcatttLangBtns) do
			luv364(luvcatttS, 0.18, { BackgroundTransparency = (luvcatttK == luvcatttCur) and 0.35 or 1 })
		end
	end
	luvcatttLangRefresh(luvcatttLang)
	luv599._settingsMenu = luv662
	return luv662
end

function luv432:ToggleSettings()
	if self._destroyed then
		return
	end
	local luv685 = luv598(self)
	if luv685.IsOpen() then
		luv685.Close()
	else
		luv685.Open()
	end
end

local function luv686(luv687: Color3, luv688: Color3): boolean
	return math.abs(luv687.R - luv688.R) < 0.004 and math.abs(luv687.G - luv688.G) < 0.004 and math.abs(luv687.B - luv688.B) < 0.004
end

function luv432:SetAccent(luv689: number)
	if self._destroyed then
		return
	end
	local luv690 = luv597
	if luv689 < 1 or luv689 > #luv690 then
		return
	end
	self._accentIndex = luv689
	local luv691 = luv690[luv689].Color
	local luv692 = luv691:Lerp(Color3.new(1, 1, 1), 0.32)
	local luv693 = luv148.Accent
	local luv694 = luv148.AccentSoft
	local luv695 = getgenv()
	luv695.__LuvcatAccentIndex = luv689
	if self._refreshAccentOptions then
		self._refreshAccentOptions(luv689)
	end
	if luv686(luv693, luv691) and luv686(luv694, luv692) then
		return
	end
	for luv696, luv697 in ipairs(self.Gui:GetDescendants()) do
		if not luv697:GetAttribute("__accentSwatch") then
			if luv697:IsA("Frame") or luv697:IsA("TextButton") or luv697:IsA("TextBox") or luv697:IsA("ImageLabel") then
				local luv698 = luv697:GetAttribute("__aBg")
				if luv698 == nil then
					if luv686(luv697.BackgroundColor3, luv693) then
						luv698 = 1
					elseif luv686(luv697.BackgroundColor3, luv694) then
						luv698 = 2
					end
					if luv698 then
						luv697:SetAttribute("__aBg", luv698)
					end
				end
				if luv698 == 1 then
					luv364(luv697, 0.26, { BackgroundColor3 = luv691 })
				elseif luv698 == 2 then
					luv364(luv697, 0.26, { BackgroundColor3 = luv692 })
				end
			end
			if luv697:IsA("TextLabel") or luv697:IsA("TextButton") or luv697:IsA("TextBox") then
				local luv699 = luv697:GetAttribute("__aTx")
				if luv699 == nil then
					if luv686(luv697.TextColor3, luv693) then
						luv699 = 1
					elseif luv686(luv697.TextColor3, luv694) then
						luv699 = 2
					end
					if luv699 then
						luv697:SetAttribute("__aTx", luv699)
					end
				end
				if luv699 == 1 then
					luv364(luv697, 0.26, { TextColor3 = luv691 })
				elseif luv699 == 2 then
					luv364(luv697, 0.26, { TextColor3 = luv692 })
				end
			end
			if luv697:IsA("UIStroke") then
				local luv700 = luv697:GetAttribute("__aS")
				if luv700 == nil then
					if luv686(luv697.Color, luv693) then
						luv700 = 1
					elseif luv686(luv697.Color, luv694) then
						luv700 = 2
					end
					if luv700 then
						luv697:SetAttribute("__aS", luv700)
					end
				end
				if luv700 == 1 then
					luv364(luv697, 0.26, { Color = luv691 })
				elseif luv700 == 2 then
					luv364(luv697, 0.26, { Color = luv692 })
				end
			end
		end
	end
	luv148.Accent = luv691
	luv148.AccentSoft = luv692
end

function luv432:SetIconPack(luv701: number)
	if self._destroyed then
		return
	end
	local luv702 = luv86.IconPacks
	luv701 = math.clamp(math.floor(luv701 or 1), 1, #luv702)
	self._iconPack = luv701
	local luv703, luv704 = pcall(function() return getgenv() end)
	if luv703 and type(luv704) == "table" then
		luv704.__LuvcatIconPack = luv701
	end
	local luv705 = luv702[luv701]
	for luv706, luv707 in ipairs(self.Gui:GetDescendants()) do
		local luv708 = luv707:GetAttribute("__iconRole")
		if luv708 then
			local luv709 = (luv705.Glyphs and luv705.Glyphs[luv708]) or luv707:GetAttribute("__iconGlyph") or ""
			if luv707:IsA("ImageLabel") then
				local luv710 = luv705.Assets and luv705.Assets[luv708]
				if not luv710 then
					local luv711 = luv705.Icons and luv705.Icons[luv708]
					if luv711 then
						luv710 = luv87(luv711)
					else
						luv710 = luv86.DefaultAssets[luv708]
					end
				end
				local luv712 = type(luv710) == "string" and luv710 ~= ""
				luv707.Image = luv712 and luv710 or ""
				luv707.ImageColor3 = luv705.Tint and luv148.Accent or Color3.new(1, 1, 1)
				if luv705.Icons then
					local luv713 = luv707:FindFirstChildOfClass("UIScale")
					if luv713 then
						luv713.Scale = 1
					end
				end
				local luv714 = luv707.Parent and luv707.Parent:FindFirstChild(luv707.Name .. "Fallback")
				if luv714 and luv714:IsA("TextLabel") then
					luv714.Text = luv709
					luv714.TextColor3 = luv148.Text
					luv714.Visible = not luv712
				end
			elseif luv707:IsA("TextLabel") then
				luv707.Text = luv709
			end
		end
	end
	if self._refreshIconPack then
		self._refreshIconPack(luv701)
	end
end

function luv432:GetWhitelist(): {[number]: boolean}
	return self._whitelist or {}
end

function luv432:GetBlacklist(): {[number]: boolean}
	return self._blacklist or {}
end

function luv432:SaveLists()
	local luv715, luv716 = pcall(function() return getgenv() end)
	if not luv715 or type(luv716) ~= "table" then
		return
	end
	luv716.__LuvcatWhitelist = self._whitelist or {}
	luv716.__LuvcatBlacklist = self._blacklist or {}
end

function luv432:SetUIScale(luv717: number)
	if self._destroyed then
		return
	end
	luv717 = math.clamp(tonumber(luv717) or 1, 0.6, 1.4)
	self._uiScaleFactor = luv717
	local luv718 = getgenv()
	luv718.__LuvcatUIScale = luv717
	local luv719 = self._uiScale
	if luv719 then
		local luv720 = luv12.Scale(self._baseSize, self._designScale, luv12.Sense())
		luv351(luv719, 0.28, { Scale = luv720 * luv717 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	end
	if self._refreshUIScale then
		self._refreshUIScale(luv717)
	end
end

function luv432:GetUIScale(): number
	return self._uiScaleFactor or 1
end

local function luv721(luv722: Color3): boolean
	local luv723, luv724, luv725 = luv722.R, luv722.G, luv722.B
	return (luv723 + luv724 + luv725) / 3 < 0.16
end

local function luv726(luv727: any, luv728: boolean)
	local luv729 = luv727.Root
	if not luv729 then
		return
	end
	for luv730, luv731 in ipairs(luv729:GetDescendants()) do
		if luv731:IsA("Frame") or luv731:IsA("TextButton") or luv731:IsA("ScrollingFrame") or luv731:IsA("TextBox") then
			if luv731.Name ~= "BackgroundImage" then
				if luv728 then
					local luv732 = luv731:GetAttribute("__bgOriginalTransparency")
					if luv732 == nil then
						luv732 = luv731.BackgroundTransparency
						luv731:SetAttribute("__bgOriginalTransparency", luv732)
					end
					if luv721(luv731.BackgroundColor3) then
						luv731.BackgroundTransparency = math.clamp(math.max(luv732, 0.62), 0.62, 0.88)
					end
				else
					local luv733 = luv731:GetAttribute("__bgOriginalTransparency")
					if luv733 ~= nil then
						luv731.BackgroundTransparency = luv733
						luv731:SetAttribute("__bgOriginalTransparency", nil)
					end
				end
			end
		end
	end
	local luv734 = luv727._veilFrame
	if luv734 then
		if luv728 then
			luv734.BackgroundTransparency = 0.72
		else
			luv734.BackgroundTransparency = luv727._visible and not luv727._minimized and 0.46 or 1
		end
	end
end

function luv432:SetBackground(luv735: number)
	if self._destroyed then
		return
	end
	if luv735 < 1 or luv735 > #luv389 then
		return
	end
	self._bgIndex = luv735
	local luv736 = luv389[luv735]
	local luv737 = getgenv()
	luv737.__LuvcatBackground = luv735
	local luv738 = self.Root
	if luv738 then
		local luv739 = luv738:FindFirstChildOfClass("UIGradient")
		if luv739 then
			luv739.Color = luv398(luv736.Top, luv736.Bottom)
		end
		local luv740 = luv738:FindFirstChild("BackgroundImage")
		if luv736.Url then
			local luv741 = luv391(luv736.Url)
			if luv740 and luv740:IsA("ImageLabel") and luv741 then
				luv740.Image = luv741
				luv740.Visible = true
				luv740.BackgroundTransparency = 0
			end
			luv726(self, true)
		elseif luv740 then
			luv740.Visible = false
			luv740.Image = ""
			luv726(self, false)
		end
		luv738:SetAttribute("__bgName", luv736.Name)
	end
	if self._refreshBackground then
		self._refreshBackground(luv735)
	end
end

function luv432:GetBackgroundCount(): number
	return #luv389
end

function luv432:GetBackgroundName(luv742: number): string
	local luv743 = luv389[luv742]
	return luv743 and luv743.Name or "Original"
end

function luv432:SetMinimized(luv744: boolean)
	if self._destroyed then
		return
	end
	luv338("Whoosh", 0.4)
	self._minimized = luv744
	if luv744 then
		self:ClosePopups()
	end
	local luvcatttToMini = luv744
	local luvcatttRoot = self.Root
	local luvcatttDock = self._miniDock
	local luvcatttRootScale = luvcatttRoot and luvcatttRoot:FindFirstChildOfClass("UIScale")
	local luvcatttDockScale = luvcatttDock and luvcatttDock:FindFirstChildOfClass("UIScale")
	local luvcatttBase = luv12.Scale(self._baseSize, self._designScale, luv12.Sense()) * (self._uiScaleFactor or 1)
	if luvcatttToMini then
		if luvcatttRoot and luvcatttRoot.Visible then
			if luvcatttRootScale then
				luv351(luvcatttRootScale, 0.18, { Scale = luvcatttBase * 0.92 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			end
			task.delay(0.16, function()
				if self._destroyed or not self._minimized then return end
				luvcatttRoot.Visible = false
				if luvcatttRootScale then luvcatttRootScale.Scale = luvcatttBase end
			end)
		elseif luvcatttRoot then
			luvcatttRoot.Visible = false
			if luvcatttRootScale then luvcatttRootScale.Scale = luvcatttBase end
		end
		if luvcatttDock then
			luvcatttDock.Visible = self._visible
			if self._visible then
				if luvcatttDockScale then luvcatttDockScale.Scale = 0.82 end
				luv351(luvcatttDockScale, 0.34, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
				for _, luvcatttChild in ipairs(luvcatttDock:GetDescendants()) do
					if luvcatttChild:IsA("GuiObject") and luvcatttChild.Name ~= " UICorners" then
						local luvcatttOrig = luvcatttChild:GetAttribute("MiniBaseTransparency")
						if luvcatttOrig == nil then
							luvcatttOrig = luvcatttChild.BackgroundTransparency
							if luvcatttChild:IsA("ImageLabel") and luvcatttChild.BackgroundTransparency >= 1 then
								luvcatttOrig = luvcatttChild.ImageTransparency
							end
							luvcatttChild:SetAttribute("MiniBaseTransparency", luvcatttOrig)
						end
						if luvcatttOrig and luvcatttOrig < 1 then
							luvcatttChild.BackgroundTransparency = 1
							luv351(luvcatttChild, 0.24, { BackgroundTransparency = luvcatttOrig }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
						end
					end
				end
			end
		end
	else
		if luvcatttDock and luvcatttDock.Visible then
			if luvcatttDockScale then
				luv351(luvcatttDockScale, 0.14, { Scale = 0.84 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			end
			task.delay(0.12, function()
				if self._destroyed or self._minimized then return end
				luvcatttDock.Visible = false
				if luvcatttDockScale then luvcatttDockScale.Scale = 1 end
			end)
		elseif luvcatttDock then
			luvcatttDock.Visible = false
			if luvcatttDockScale then luvcatttDockScale.Scale = 1 end
		end
		if luvcatttRoot then
			luvcatttRoot.Visible = self._visible
			luvcatttRoot.Rotation = 0
			if luvcatttRootScale then
				luvcatttRootScale.Scale = luvcatttBase * 0.9
				luv351(luvcatttRootScale, 0.34, { Scale = luvcatttBase }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			end
		end
	end
	if self._veilFrame then
		luv351(self._veilFrame, luv744 and 0.24 or 0.32, { BackgroundTransparency = luv744 and 1 or 0.46 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	end
	luv76(self._visible and not luv744, self._veilStrength)
end

function luv432:Toggle(luv748: boolean?)
	if self._destroyed then
		return
	end
	luv338("Whoosh", 0.38)
	if luv748 == nil then
		self._visible = not self._visible
	else
		self._visible = luv748
	end
	if not self._visible then
		self:ClosePopups()
		self.Gui.Enabled = false
		if self.Root then
			self.Root.Rotation = 0
		end
		if self._miniDock then
			self._miniDock.Visible = false
		end
	else
		self.Gui.Enabled = true
		if self.Root then
			self.Root.Rotation = 0
		end
	end
	if self._visible and not self._minimized then
		if self.Root then
			local luv749 = self.Root:FindFirstChildOfClass("UIScale")
			if luv749 then
				luv749.Scale = luv12.Scale(self._baseSize, self._designScale, luv12.Sense()) * (self._uiScaleFactor or 1)
			end
		end
	end
	if self._miniDock then
		self._miniDock.Visible = self._visible and self._minimized
		if self._visible and self._minimized then
			local luv750 = self._miniDock:FindFirstChildOfClass("UIScale")
			if luv750 then
				luv750.Scale = 0.84
				luv351(luv750, 0.3, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			end
		end
	end
	if self._veilFrame then
		local luv751 = self._visible and not self._minimized
		luv364(self._veilFrame, luv751 and 0.34 or 0.26, { BackgroundTransparency = luv751 and 0.46 or 1 })
	end
	luv76(self._visible and not self._minimized, self._veilStrength)
end

function luv432:ClosePopups(luv752: any?)
	for luv753, luv754 in ipairs(self._popups) do
		if luv754 ~= luv752 then
			luv754.Close()
		end
	end
end

function luv432:SetFont(luv755: number, luv756: boolean?)
	if self._destroyed then
		return
	end
	local luv757 = luv133()
	if luv755 < 1 or luv755 > #luv757 then
		return
	end
	if self._fontIndex == luv755 and not luv756 then
		return
	end
	local luv758 = luv757[luv755]
	local luv759 = luv758.Build()
	for luv760, luv761 in pairs(luv759) do
		luv137[luv760] = luv761
		luv138[luv761] = luv760
	end
	self._fontIndex = luv755
	self._fontName = luv758.Name
	local luv762 = getgenv()
	luv762.__LuvcatFontIndex = luv755
	local luv763: { [string]: any } = {}
	for luv764, luv765 in ipairs(self.Gui:GetDescendants()) do
		if luv765:IsA("TextLabel") or luv765:IsA("TextButton") or luv765:IsA("TextBox") then
			local luv766 = luv765:GetAttribute("__fontRole")
			if type(luv766) ~= "string" then
				luv766 = luv138[luv765.FontFace]
			end
			if type(luv766) == "string" and luv759[luv766] then
				table.insert(luv763, { Instance = luv765, Face = luv759[luv766], Role = luv766 })
			end
		end
	end
	local function luv767()
		for luv768, luv769 in ipairs(luv763) do
			if luv769.Instance.Parent then
				luv769.Instance.FontFace = luv769.Face
				luv769.Instance:SetAttribute("__fontRole", luv769.Role)
			end
		end
	end
	luv767()
	if self._refreshFontOptions then
		self._refreshFontOptions(luv755)
	end
end

function luv432:Notify(luv770: {[string]: any}?)
	if self._destroyed then
		return
	end
	luv338("Notify", 0.42)
	luv770 = luv770 or {}

	local luv771 = luv770.Title or "luvcattt.cc"
	local luv772 = luv770.Content or "Notification"

	local luv773 = os.clock()
	local luv774 = luv771 .. "\0" .. tostring(luv772)
	if luv774 == self._lastNotifySignature and luv773 - (self._lastNotifyAt or 0) < 2.5 then
		return
	end
	if luv773 - (self._lastNotifyAt or 0) < 0.3 then
		return
	end
	self._lastNotifySignature = luv774
	self._lastNotifyAt = luv773

	local luv775 = self.Gui:FindFirstChild("Notifications") :: Frame?
	if not luv775 then
		luv775 = luv149("Frame", {
			Name = "Notifications",
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -14, 0, 88),
			Size = UDim2.fromOffset(252, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 50,
			Parent = self.Gui,
		}, {
			luv149("UIListLayout", {
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				VerticalAlignment = Enum.VerticalAlignment.Top,
				Padding = UDim.new(0, 8),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}) :: UIListLayout,
		}) :: Frame
	end

	local luv776 = {}
	for luv777, luv778 in ipairs((luv775 :: Frame):GetChildren()) do
		if luv778:IsA("Frame") then
			table.insert(luv776, luv778)
		end
	end
	for luv779 = 1, #luv776 - (luv142 - 1) do
		luv776[luv779]:Destroy()
	end

	local luv780 = luv149("Frame", {
		Name = "NotificationSlot",
		Size = UDim2.fromOffset(252, 62),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 51,
		Parent = luv775,
	}) :: Frame
	local luv781 = luv149("Frame", {
		Name = "Notification",
		Position = UDim2.fromOffset(272, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = luv148.Surface,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 52,
		Parent = luv780,
	}, {
		luv163(10),
		luv171(luv148.Border, 0.78),
		luv185(Color3.fromRGB(34, 34, 38), Color3.fromRGB(22, 22, 25), 105),
	}) :: Frame
	luv149("Frame", {
		Name = "Accent",
		Size = UDim2.new(0, 2, 0, 18),
		Position = UDim2.fromOffset(0, 10),
		BackgroundColor3 = luv148.AccentSoft,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ZIndex = 54,
		Parent = luv781,
	}, { luv163(1) })
	luv273({
		Name = "Title",
		Position = UDim2.fromOffset(14, 8),
		Size = UDim2.new(1, -28, 0, 18),
		FontFace = luv137.Semibold,
		Text = luv771,
		TextSize = 12,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 55,
		Parent = luv781,
	})
	luv273({
		Name = "Content",
		Position = UDim2.fromOffset(14, 25),
		Size = UDim2.new(1, -28, 0, 28),
		Text = luv772,
		TextColor3 = luv148.MutedText,
		TextSize = 10,
		TextWrapped = true,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 55,
		Parent = luv781,
	})
	local luv782 = luv149("Frame", {
		Name = "ProgressTrack",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 2),
		BackgroundColor3 = luv148.Track,
		BackgroundTransparency = 0.55,
		BorderSizePixel = 0,
		ZIndex = 55,
		Parent = luv781,
	}) :: Frame
	local luv783 = luv149("Frame", {
		Name = "Progress",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = luv148.Accent,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ZIndex = 56,
		Parent = luv782,
	}, { luv163(1) }) :: Frame

	local luv784 = math.max(1, tonumber(luv770.Duration) or 4)
	local luv785 = false
	local luv786 = 0
	local luv787 = false
	local luv788: RBXScriptConnection? = nil
	local luv789: RBXScriptConnection? = nil
	local luv790 = luv4:Create(luv783, TweenInfo.new(luv784, Enum.EasingStyle.Linear), { Size = UDim2.fromScale(0, 1) })
	local function luv791()
		if luv785 or not luv780.Parent then
			return
		end
		luv785 = true
		if luv788 then
			luv788:Disconnect()
			luv788 = nil
		end
		if luv789 then
			luv789:Disconnect()
			luv789 = nil
		end
		luv790:Cancel()
		luv351(luv781, 0.24, { Position = UDim2.fromOffset(272, 0) }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
		task.delay(0.26, function()
			if luv780.Parent then
				luv780:Destroy()
			end
		end)
	end
	local luv792 = luv279({
		Name = "Dismiss",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 57,
		Parent = luv781,
	})
	luv788 = luv792.MouseButton1Click:Connect(luv791)
	luv780.Destroying:Connect(function()
		if luv788 then
			luv788:Disconnect()
			luv788 = nil
		end
		if luv789 then
			luv789:Disconnect()
			luv789 = nil
		end
		luv790:Cancel()
	end)
	luv781.MouseEnter:Connect(function()
		if luv785 then
			return
		end
		luv787 = true
		if luv790.PlaybackState == Enum.PlaybackState.Playing then
			luv790:Pause()
		end
	end)
	luv781.MouseLeave:Connect(function()
		if luv785 then
			return
		end
		luv787 = false
		if luv790.PlaybackState == Enum.PlaybackState.Paused then
			luv790:Play()
		end
	end)
	luv351(luv781, 0.42, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	luv790:Play()
	luv789 = luv5.Heartbeat:Connect(function(luv793: number)
		if luv785 or luv787 then
			return
		end
		luv786 += luv793
		if luv786 >= luv784 then
			luv791()
		end
	end)
end

function luv432:AddTab(luv794: any)
	if type(luv794) == "string" then
		luv794 = { Name = luv794 }
	end
	luv794 = luv794 or {}
	local luvcatttTabName = luv794.Name or "New Tab"
	local luv795 = (type(luvcatttTabName) == "table" and luvcatttTabName.__bilingual) and ((luvcatttLang == "en") and luvcatttTabName.En or luvcatttTabName.Zh) or luvcatttTabName
	local luv796 = luv794.Icon or ""
	local luv797 = luv794.IconRole
	local luv798 = if type(luv796) == "string" and string.find(luv796, "rbxasset", 1, true) == 1
		then luv796
		elseif luv797 then self.Assets[luv797]
		else nil
	local luv799 = #self.Tabs + 1
	
	
	local luv800 = luv794.PageTitle or (luv799 == 1 and self.PageTitle) or luv795
	local luv801 = luv171(luv148.Border, 1)

	local luv802 = luv279({
		Name = luv795,
		Size = UDim2.new(1, 0, 0, 46),
		BackgroundColor3 = luv148.Selected,
		BackgroundTransparency = 1,
		Text = "",
		LayoutOrder = luv799,
		Parent = self.TabList,
	}, {
		luv163(10),
		luv801,
		luv185(Color3.fromRGB(46, 46, 51), Color3.fromRGB(29, 29, 32), 100),
	})

	luv368(luv802, { HoverScale = 1.0, PressScale = 0.98 })

	local luv803 = luv794.IconFallback
	if luv803 == nil then
		luv803 = if luv798 and type(luv796) == "string" and string.find(luv796, "rbxasset", 1, true) == 1
			then ""
			else tostring(luv796)
	end
	luv237(luv802, {
		Name = "Icon",
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.fromOffset(20, 46),
		ImageTransparency = 0.15,
		ImageColor3 = luv148.MutedText,
		TextColor3 = luv148.MutedText,
		TextTransparency = 0,
		TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Center,
	}, luv798, luv803)

	luv273({
		Name = "TabName",
		Position = UDim2.fromOffset(42, 0),
		Size = UDim2.new(1, -56, 1, 0),
		FontFace = luv137.Semibold,
		Text = luvcatttTabName,
		TextColor3 = luv148.MutedText,
		TextSize = 14,
		Parent = luv802,
	})

	local luv804 = luv149("ScrollingFrame", {
		Name = luv795 .. "Page",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = luv148.Border,
		ScrollBarImageTransparency = 0.15,
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Visible = false,
		Parent = self.Pages,
	}, { luv178(24, 24, 24, 24), luv183(16) }) :: ScrollingFrame

	local luv805 = luv149("Frame", {
		Name = "PageHeader",
		Size = UDim2.new(1, 0, 0, 56),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = 0,
		Parent = luv804,
	}) :: Frame
	luv273({
		Name = "PageTitle",
		Position = UDim2.fromOffset(2, 0),
		Size = UDim2.new(1, -160, 0, 48),
		FontFace = luv137.Semibold,
		Text = luv800,
		TextSize = 30,
		Parent = luv805,
	})
	local luv806 = luv192(luv805, 48, 0, 0)
	luv806.LayoutOrder = 0

	local luv807 = setmetatable({
		Window = self,
		Name = luv795,
		Button = luv802,
		PageTitle = luv800,
		Page = luv804,
		Sections = {},
		Order = luv799,
		Stroke = luv801,
	}, luv433)
	table.insert(self.Tabs, luv807)

	table.insert(self._connections, luv802.MouseEnter:Connect(function()
		if self._selectedTab ~= luv807 then
			luv364(luv802, 0.18, { BackgroundTransparency = 0.78 })
		end
	end))
	table.insert(self._connections, luv802.MouseLeave:Connect(function()
		if self._selectedTab ~= luv807 then
			luv364(luv802, 0.18, { BackgroundTransparency = 1 })
		end
	end))
	table.insert(self._connections, luv802.MouseButton1Click:Connect(function()
		luv338("Whoosh", 0.36)
		self:SelectTab(luv807)
	end))

	if not self._selectedTab then
		self:SelectTab(luv807)
	end
	return luv807
end

function luv432:SelectTab(luv808: any)
	if self._selectedTab == luv808 then
		return
	end
	self:ClosePopups()
	for luv809, luv810 in ipairs(self.Tabs) do
		local luv811 = luv810 == luv808
		luv810.Page.Visible = luv811
		if luv811 then
			local luv812 = luv810.Page:FindFirstChildOfClass("UIScale")
			if not luv812 then
				luv812 = luv149("UIScale", { Scale = 1, Parent = luv810.Page }) :: UIScale
			end
			luv812.Scale = 1
		end
		luv364(luv810.Button, 0.18, { BackgroundTransparency = luv811 and 0.16 or 1 })
		if luv810.Stroke then
			luv364(luv810.Stroke, 0.18, { Transparency = luv811 and luv141.TabSelected or 1 })
		end
		local luv813 = luv810.Button:FindFirstChild("Icon")
		if luv813 and luv813:IsA("TextLabel") then
			luv813.TextColor3 = luv811 and luv148.Text or luv148.MutedText
		elseif luv813 and luv813:IsA("ImageLabel") then
			luv813.ImageColor3 = luv811 and luv148.Text or luv148.MutedText
			luv813.ImageTransparency = luv811 and 0 or 0.15
		end
		local luv814 = luv810.Button:FindFirstChild("TabName")
		if luv814 and luv814:IsA("TextLabel") then
			luv814.TextColor3 = luv811 and luv148.Text or luv148.MutedText
		end
	end
	self._selectedTab = luv808
end

function luv432:GetFlag(luv815: string)
	local luv816 = self.Flags[luv815]
	return luv816 and luv816.Value or nil
end

function luv432:PlayClose()
	if self._destroyed or self._closing then
		return
	end
	self._closing = true
	self:ClosePopups()
	self:Destroy()
end

function luv432:Destroy()
	if self._destroyed then
		return
	end
	self._destroyed = true
	
	
	for luv817, luv818 in ipairs(self._popups) do
		if luv818.Destroy then
			luv818.Destroy()
		else
			luv818.Close()
		end
	end
	luv428(self._connections)
	table.clear(self._inputBegan)
	table.clear(self._inputChanged)
	table.clear(self._inputEnded)
	table.clear(self._popups)
	table.clear(self.Flags)
	luv85()
	if self.Gui then
		self.Gui:Destroy()
	end
end

function luv433:SetPageTitle(luv819: string)
	self.PageTitle = luv819
	local luv820 = self.Page:FindFirstChild("PageHeader")
	local luv821 = luv820 and luv820:FindFirstChild("PageTitle") :: TextLabel?
	if luv821 then
		luv821.Text = luv819
	end
	return self
end

function luv433:AddSection(luv822: any)
	if type(luv822) == "string" then
		luv822 = { Name = luv822 }
	end
	luv822 = luv822 or {}
	local luvcatttSecTitle = luv822.Text or luv822.Name or "Section"
	local luv823 = (type(luvcatttSecTitle) == "table" and luvcatttSecTitle.__bilingual) and ((luvcatttLang == "en") and luvcatttSecTitle.En or luvcatttSecTitle.Zh) or luvcatttSecTitle
	local luv824 = #self.Sections + 2

	local luv825 = luv149("Frame", {
		Name = luv823,
		Size = UDim2.new(1, -2, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = luv824,
		Parent = self.Page,
	}) :: Frame

	luv273({
		Name = "SectionTitle",
		Position = UDim2.fromOffset(4, 0),
		Size = UDim2.new(1, -4, 0, 24),
		FontFace = luv137.Semibold,
		Text = luvcatttSecTitle,
		TextColor3 = luv148.MutedText,
		TextSize = 12,
		Parent = luv825,
	})

	local luv826 = luv149("Frame", {
		Name = "Card",
		Position = UDim2.fromOffset(0, 30),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = luv148.Surface,
		BorderSizePixel = 0,
		Parent = luv825,
	}, {
		luv163(12),
		luv171(luv148.Border, luv141.Card),
		luv178(6, 0, 6, 0),
		luv183(6),
		luv185(Color3.fromRGB(33, 33, 37), Color3.fromRGB(24, 24, 27), 105),
	}) :: Frame

	local luv827 = setmetatable({
		Tab = self,
		Window = self.Window,
		Name = luv823,
		Wrapper = luv825,
		Card = luv826,
		Controls = {},
	}, luv434)
	table.insert(self.Sections, luv827)
	return luv827
end

local function luv828(luv829: any, luv830: number, luv831: string, luv832: string?, luv833: string?, luv834: number?): Frame
	luv831 = luvcatttText(luv831)
	luv832 = luvcatttText(luv832)
	luv833 = luvcatttText(luv833)
	luv834 = luv834 or 150
	local luv835 = #luv829.Controls + 1
	local luv836 = luv149("Frame", {
		Name = luv831,
		Size = UDim2.new(1, 0, 0, luv830),
		BackgroundColor3 = luv148.SurfaceHover,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = luv835,
		Parent = luv829.Card,
	}) :: Frame
	local luv837 = 4 + luv834
	if luv832 then
		local luv838 = if luv830 >= 84 then 10 else math.max(2, math.floor((luv830 - 44) / 2))
		luv273({
			Name = "Title",
			Position = UDim2.fromOffset(4, luv838),
			Size = UDim2.new(1, -luv837, 0, 22),
			FontFace = luv137.Semibold,
			Text = luv831,
			TextSize = 13,
			TextWrapped = true,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = luv836,
		})
		luv273({
			Name = "Description",
			Position = UDim2.fromOffset(4, luv838 + 20),
			Size = UDim2.new(1, -luv837, 0, 18),
			Text = luv832,
			TextColor3 = luv148.MutedText,
			TextSize = 11,
			TextWrapped = true,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = luv836,
		})
	else
		luv273({
			Name = "Title",
			Position = UDim2.fromOffset(4, 0),
			Size = UDim2.new(1, -luv837, 0, luv830),
			FontFace = luv137.Semibold,
			Text = luv831,
			TextSize = 13,
			TextWrapped = true,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = luv836,
		})
	end
	luv149("UICorner", { CornerRadius = UDim.new(0, 8), Parent = luv836 })
	table.insert(luv829.Window._connections, luv836.MouseEnter:Connect(function()
		luv364(luv836, 0.16, { BackgroundTransparency = 0.82 })
	end))
	table.insert(luv829.Window._connections, luv836.MouseLeave:Connect(function()
		luv364(luv836, 0.16, { BackgroundTransparency = 1 })
	end))
	table.insert(luv829.Controls, luv836)
	return luv836
end
local function luv839(luv840: any, luv841: string?, luv842: any)
	if luv841 and luv841 ~= "" then
		luv840.Window.Flags[luv841] = luv842
	end
	return luv842
end

function luv434:AddLabel(luv843: any)
	if type(luv843) == "string" then
		luv843 = { Text = luv843 }
	end
	luv843 = luv843 or {}
	local luv844 = luv843.Text or "Label"
	local luv845 = luv828(self, luv843.Description and 56 or 46, luv844, luv843.Description, luv843.IconRole or "Logo", 34)
	local luv846 = { Type = "Label", Value = luv844, Instance = luv845 }
	function luv846:Set(luv847: string)
		self.Value = luv847
		local luv848 = luv845:FindFirstChild("Title") :: TextLabel
		luv848.Text = luv847
	end
	return luv839(self, luv843.Flag, luv846)
end

function luv434:AddButton(luv849: any)
	if type(luv849) == "string" then
		luv849 = { Text = luv849 }
	end
	luv849 = luv849 or {}
	local luv850 = luv849.Text or "Button"
	local luv851 = luv828(self, luv849.Description and 68 or 56, luv850, luv849.Description, luv849.IconRole or "Bell", 122)
	local luv852 = luv279({
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -5, 0.5, 0),
		Size = UDim2.fromOffset(110, 32),
		BackgroundTransparency = 1,
		Text = "",
		Parent = luv851,
	}, {
		luv163(8),
		luv171(luv148.Border, 0.78),
	})
	local luv853 = luv149("Frame", {
		Name = "Surface",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = luv148.Selected,
		BorderSizePixel = 0,
		ZIndex = luv852.ZIndex,
		Parent = luv852,
	}, {
		luv163(8),
	}) :: Frame
	luv368(luv852, {
		HoverScale = 1.01,
		PressScale = 0.98,
		OnHover = function(luv854: boolean)
			luv364(luv853, 0.18, { BackgroundColor3 = luv854 and luv148.SurfaceHover or luv148.Selected })
		end,
	})
	luv273({
		Name = "ButtonText",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromScale(1, 1),
		FontFace = luv137.Semibold,
		Text = luv849.ButtonText or "Run",
		TextColor3 = luv148.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Center,
		ZIndex = luv852.ZIndex + 2,
		Parent = luv852,
	})
	table.insert(self.Window._connections, luv852.MouseEnter:Connect(function()
		luv364(luv853, 0.15, { BackgroundTransparency = 0.12 })
	end))
	table.insert(self.Window._connections, luv852.MouseLeave:Connect(function()
		luv364(luv853, 0.15, { BackgroundTransparency = 0 })
	end))
	table.insert(self.Window._connections, luv852.MouseButton1Click:Connect(function()
		luv338("Confirm", 0.42)
		luv409(luv849.Callback)
	end))
	local luv855 = { Type = "Button", Instance = luv851 }
	function luv855:Fire()
		luv409(luv849.Callback)
	end
	return luv839(self, luv849.Flag, luv855)
end

function luv434:AddToggle(luv856: any)
	luv856 = luv856 or {}
	local luv857 = luv856.Text or "Toggle"
	local luv858 = luv828(self, luv856.Description and 68 or 56, luv857, luv856.Description, luv856.IconRole or "Sleeping", 82)
	local luv859 = luv279({
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -6, 0.5, 0),
		Size = UDim2.fromOffset(52, 28),
		BackgroundColor3 = luv148.Selected,
		BackgroundTransparency = 0,
		Parent = luv858,
	}, { luv163(14), luv171(luv148.Border, 0.62) })
	local luv860 = luv859:FindFirstChildOfClass("UIStroke")
	luv149("Frame", {
		Name = "TrackSheen",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 0.88,
		BorderSizePixel = 0,
		ZIndex = 1,
		Parent = luv859,
	}, {
		luv163(14),
		luv185(Color3.fromRGB(255, 255, 255), Color3.fromRGB(180, 182, 190), 90),
	})
	local luv861 = luv237(luv859, {
		Name = "TrackDeco",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -15, 0.5, 0),
		Size = UDim2.fromOffset(24, 24),
		ImageColor3 = luv148.White,
		ImageTransparency = 0.45,
		TextTransparency = 0.45,
		ZIndex = 2,
		Parent = luv859,
	}, luv323, "")
	local luv862 = luv149("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(22, 22),
		BackgroundColor3 = luv148.MutedText,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = luv859,
	}, { luv163(11) }) :: Frame
	if luv159.Shadow then
		luv149("UIShadow", {
			BlurRadius = UDim.new(0, 6),
			Offset = UDim2.fromOffset(0, 1),
			Color = luv148.Shadow,
			Transparency = 0.55,
			Parent = luv862,
		})
	end
	local luv863 = luv149("UIScale", { Scale = 1, Parent = luv862 }) :: UIScale
	luv368(luv859, {
		HoverScale = 1.02,
		PressScale = 0.98,
		OnHover = function(luv864: boolean)
			if luv860 then
				luv364(luv860, 0.18, { Transparency = luv864 and 0.42 or 0.62 })
			end
		end,
	})
	local luv865 = { Type = "Toggle", Value = luv856.Default == true, Instance = luv858 }
	function luv865:Set(luv866: boolean, luv867: boolean?)
		local luv868 = luv866 ~= self.Value
		self.Value = luv866 == true
		luv351(luv859, 0.26, { BackgroundColor3 = self.Value and luv148.Accent or luv148.Selected }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		luv351(luv862, 0.28, {
			Position = self.Value and UDim2.new(1, -25, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
			BackgroundColor3 = self.Value and luv148.Background or luv148.MutedText,
		}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		luv364(luv861, 0.22, {
			Position = self.Value and UDim2.new(0, 15, 0.5, 0) or UDim2.new(1, -15, 0.5, 0),
			ImageTransparency = self.Value and 0.06 or 0.45,
		})
		if luv868 then
			luv863.Scale = 0.88
			luv351(luv863, 0.32, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		end
		if not luv867 then
			luv409(luv856.Callback, self.Value)
		end
	end
	function luv865:OnChanged(luv869)
		luv856.Callback = luv869
		return self
	end
	luv865:Set(luv865.Value, true)
	table.insert(self.Window._connections, luv859.MouseButton1Click:Connect(function()
		luv865:Set(not luv865.Value)
		luv338(luv865.Value and "ToggleOn" or "ToggleOff", 0.46)
	end))
	return luv839(self, luv856.Flag, luv865)
end

function luv434:AddSlider(luv870: any)
	luv870 = luv870 or {}
	local luv871 = luv870.Text or "Slider"
	local luv872 = luv870.Min or 0
	local luv873 = luv870.Max or 100
	local luv874 = luv870.Increment or 1
	local luv875 = luv828(self, 96, luv871, luv870.Description, luv870.IconRole or "Peek", 112)
	local luv876 = luv273({
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -5, 0, 3),
		Size = UDim2.fromOffset(100, 28),
		Text = "",
		FontFace = luv137.Value,
		TextColor3 = luv148.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = luv875,
	})
	local luvcatttHit = luv149("Frame", {
		Name = "SliderHit",
		Position = UDim2.new(0, 44, 1, -34),
		Size = UDim2.new(1, -54, 0, 28),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 1,
		Parent = luv875,
	}) :: Frame
	local luv877 = luv279({
		Position = UDim2.new(0, 44, 1, -26),
		Size = UDim2.new(1, -54, 0, 6),
		BackgroundColor3 = luv148.Track,
		BackgroundTransparency = 0,
		ZIndex = 2,
		Parent = luv875,
	}, { luv163(3) })
	local luv878 = luv149("Frame", {
		Name = "SliderGlow",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(0, 0, 0, 14),
		BackgroundColor3 = Color3.fromRGB(230, 232, 236),
		BackgroundTransparency = 0.78,
		BorderSizePixel = 0,
		ZIndex = 1,
		Parent = luv877,
	}, {
		luv163(7),
		luv185(Color3.fromRGB(205, 209, 215), Color3.fromRGB(255, 255, 255), 0),
	}) :: Frame
	local luv879 = luv149("Frame", {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = Color3.fromRGB(235, 238, 242),
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = luv877,
	}, { luv163(3), luv185(Color3.fromRGB(206, 211, 218), Color3.fromRGB(255, 255, 255), 0) }) :: Frame
	local luv880 = luv149("ImageLabel", {
		Name = "CatKnob",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(24, 24),
		BackgroundTransparency = 1,
		Image = "rbxassetid://105384072434825",
		ImageColor3 = Color3.fromRGB(255, 255, 255),
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = 3,
		Parent = luv877,
	}) :: ImageLabel
	if luv159.Shadow then
		luv149("UIShadow", {
			BlurRadius = UDim.new(0, 6),
			Color = Color3.fromRGB(255, 255, 255),
			Transparency = 0.65,
			Parent = luv880,
		})
	end
	local luv881 = luv149("UIScale", { Scale = 1, Parent = luv880 }) :: UIScale
	table.insert(self.Window._connections, luvcatttHit.MouseEnter:Connect(function()
		luv364(luv878, 0.2, { BackgroundTransparency = 0.42 })
	end))
	table.insert(self.Window._connections, luvcatttHit.MouseLeave:Connect(function()
		luv364(luv878, 0.2, { BackgroundTransparency = 0.78 })
	end))
	local luv882 = { Type = "Slider", Value = luv870.Default or luv872, Instance = luv875 }
	local luv883 = false

	function luv882:Set(luv884: number, luv885: boolean?)
		luv884 = math.clamp(luv290(math.clamp(luv884, luv872, luv873), luv872, luv874), luv872, luv873)
		self.Value = luv884
		local luv886 = luv873 == luv872 and 0 or (luv884 - luv872) / (luv873 - luv872)
		luv879.Size = UDim2.fromScale(luv886, 1)
		luv878.Size = UDim2.new(luv886, 0, 0, 14)
		luv880.Position = UDim2.fromScale(luv886, 0.5)
		luv876.Text = tostring(luv884) .. (luv870.Suffix or "")
		if not luv885 then
			luv409(luv870.Callback, luv884)
		end
	end
	function luv882:OnChanged(luv887)
		luv870.Callback = luv887
		return self
	end
	local function luv888(luv889)
		local luv890 = luv877.AbsoluteSize.X
		if luv890 <= 0 then
			return
		end
		local luv891 = math.clamp((luv889.Position.X - luv877.AbsolutePosition.X) / luv890, 0, 1)
		luv882:Set(luv872 + ((luv873 - luv872) * luv891))
	end
	table.insert(self.Window._connections, luvcatttHit.InputBegan:Connect(function(luv892)
		if luv416(luv892) then
			luv338("Tap", 0.3, 0.08)
			luv883 = true
			luv351(luv881, 0.18, { Scale = 1.14 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			luv364(luv878, 0.16, { BackgroundTransparency = 0.36 })
			luv888(luv892)
		end
	end))
	table.insert(self.Window._inputChanged, function(luv893)
		if luv883 and luv418(luv893) then
			luv888(luv893)
		end
	end)
	table.insert(self.Window._inputEnded, function(luv894)
		if luv416(luv894) then
			luv883 = false
			luv351(luv881, 0.24, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
			luv364(luv878, 0.3, { BackgroundTransparency = 0.78 })
		end
	end)
	luv882:Set(luv882.Value, true)
	return luv839(self, luv870.Flag, luv882)
end

function luv434:AddDropdown(luv895: any)
	luv895 = luv895 or {}
	local luv896 = luv895.Text or "Dropdown"
	local luv897 = luv895.Values or {}
	local luv898 = luv828(self, luv895.Description and 68 or 56, luv896, luv895.Description, luv895.IconRole or "Peek", 178)
	local luv899 = luv279({
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -5, 0.5, 0),
		Size = UDim2.fromOffset(170, 32),
		BackgroundColor3 = luv148.Selected,
		BackgroundTransparency = 0,
		Text = "",
		Parent = luv898,
	}, {
		luv163(8),
		luv171(luv148.Border, 0.78),
	})
	local luv900 = luv899:FindFirstChildOfClass("UIStroke")
	luv368(luv899, {
		HoverScale = 1.005,
		PressScale = 0.99,
		OnHover = function(luv901: boolean)
			if luv900 then
				luv364(luv900, 0.18, { Transparency = luv901 and 0.52 or 0.72 })
			end
		end,
	})
	local luv902 = luv273({
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -42, 1, 0),
		FontFace = luv137.Medium,
		Text = luvcatttPair("选择", "Select"),
		TextSize = 12,
		Parent = luv899,
	})
	local luv903 = luv149("Frame", {
		Name = "Chevron",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 2),
		Size = UDim2.fromOffset(12, 8),
		BackgroundTransparency = 1,
		Parent = luv899,
	}) :: Frame
	for luv904, luv905 in ipairs({ 45, -45 }) do
		luv149("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = luv904 == 1 and UDim2.fromOffset(4, 4) or UDim2.fromOffset(9, 4),
			Size = UDim2.fromOffset(8, 2),
			Rotation = luv905,
			BackgroundColor3 = luv148.Text,
			BorderSizePixel = 0,
			Parent = luv903,
		}, { luv163(2) })
	end
	
	
	
	local luv906 = luv149("UIScale", { Scale = 1 }) :: UIScale
	local luv907 = luv149("Frame", {
		Name = "Options",
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromOffset(176, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = luv148.SurfaceHover,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 41,
		Parent = self.Window.Overlay,
	}, {
		luv906,
		luv163(10),
		luv171(luv148.Border, luv141.Popup),
		luv178(5, 5, 5, 5),
		
		
		luv183(4),
	}) :: Frame

	
	
	
	
	local luv908: TextBox? = nil
	if luv895.Searchable then
		luv908 = luv149("TextBox", {
			Name = "Search",
			Size = UDim2.new(1, 0, 0, luv145),
			LayoutOrder = 1,
			BackgroundColor3 = luv148.Selected,
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
			ClearTextOnFocus = false,
			FontFace = luv137.Mono,
			PlaceholderText = luv895.SearchPlaceholder or "Search...",
			PlaceholderColor3 = luv148.FaintText,
			Text = "",
			TextColor3 = luv148.Text,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 42,
			Parent = luv907,
		}, { luv163(6), luv171(luv148.Border, luv141.Inner), luv178(0, 9, 0, 9) }) :: TextBox
	end

	
	
	
	
	
	
	
	local luv909 = luv149("ScrollingFrame", {
		Name = "OptionList",
		Size = UDim2.new(1, 0, 0, 0),
		LayoutOrder = 2,
		AutomaticSize = Enum.AutomaticSize.None,
		AutomaticCanvasSize = Enum.AutomaticSize.None,
		CanvasSize = UDim2.fromOffset(0, 0),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollingEnabled = true,
		Active = true,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = luv148.Border,
		ScrollBarImageTransparency = 0.4,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 42,
		Parent = luv907,
	}, {
		luv183(luv144),
	}) :: ScrollingFrame

	
	
	local luv910 = luv273({
		Name = "NoMatch",
		Size = UDim2.new(1, 0, 0, luv143),
		
		LayoutOrder = 2147483647,
		FontFace = luv137.Medium,
		Text = luvcatttPair("无匹配", "No match"),
		TextColor3 = luv148.FaintText,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Center,
		Visible = false,
		ZIndex = 43,
		Parent = luv909,
	})
	local luv911 = { Type = "Dropdown", Value = luv895.Default or luv897[1], Values = luv897, Instance = luv898 }
	local luv912 = self.Window
	local luv913 = {}
	local luv914: RBXScriptConnection? = nil
	local luv915: {RBXScriptConnection} = {}
	
	
	local luv916: {{[string]: any}} = {}
	
	
	local luv917: () -> ()
	local luv918 = ""

	
	
	local function luv919()
		local luv920 = 0
		for luv921, luv922 in ipairs(luv916) do
			if luv922.Button.Visible then
				luv920 += 1
			end
		end
		if luv920 == 0 then
			luv920 = 1 
		end
		local luv923 = luv920 * (luv143 + luv144) - luv144
		luv909.CanvasSize = UDim2.fromOffset(0, luv923)
		luv909.Size = UDim2.new(1, 0, 0, math.min(luv923, luv146))
	end

	
	
	
	local function luv924(luv925: any): string
		local luv926 = tostring(luv925)
		if type(luv895.SearchKey) == "function" then
			local luv927, luv928 = pcall(luv895.SearchKey, luv925)
			if luv927 and luv928 ~= nil then
				luv926 ..= "\0" .. tostring(luv928)
			end
		end
		return luv926:lower()
	end

	
	
	
	local function luv929()
		local luv930 = luv918:lower()
		local luv931 = 0
		for luv932, luv933 in ipairs(luv916) do
			local luv934 = luv930 == ""
				or string.find(luv933.Search, luv930, 1, true) ~= nil
			luv933.Button.Visible = luv934
			if luv934 then
				luv931 += 1
			end
		end
		luv910.Visible = luv931 == 0
		luv910.Text = if luv930 == "" then "Empty" else ("No match for \"%s\""):format(luv918)
		luv919()
	end

	local function luv935()
		local luv936 = luv899.AbsolutePosition
		local luv937 = luv899.AbsoluteSize
		local luv938 = luv912._uiScale.Scale
		luv906.Scale = luv938
		
		luv907.Size = UDim2.fromOffset(luv937.X / luv938, 0)

		local luv939 = workspace.CurrentCamera
		local luv940 = luv939 and luv939.ViewportSize.Y or 0
		local luv941 = luv907.AbsoluteSize.Y
		local luv942 = luv940 - (luv936.Y + luv937.Y)
		if luv940 > 0 and luv942 < luv941 + (14 * luv938) then
			luv907.AnchorPoint = Vector2.new(0, 1)
			luv907.Position = UDim2.fromOffset(luv936.X, luv936.Y - (8 * luv938))
		else
			luv907.AnchorPoint = Vector2.new(0, 0)
			luv907.Position = UDim2.fromOffset(luv936.X, luv936.Y + luv937.Y + (8 * luv938))
		end
	end

	function luv913.Close()
		if not luv907.Visible then
			return
		end
		luv907.Visible = false
		if luv914 then
			luv914:Disconnect()
			luv914 = nil
		end
	end

	function luv913.Destroy()
		luv913.Close()
		luv428(luv915)
	end

	function luv913.Open()
		luv912:ClosePopups(luv913)
		luv907.Visible = true
		luv935()
		
		luv914 = luv899:GetPropertyChangedSignal("AbsolutePosition"):Connect(luv935)
		task.defer(function()
			if luv907.Visible then
				luv935()
			end
		end)
	end

	table.insert(luv912._popups, luv913)

	function luv911:Set(luv943: any, luv944: boolean?)
		if not table.find(self.Values, luv943) then
			return
		end
		self.Value = luv943
		luv902.Text = tostring(luv943)
		if luv917 then
			luv917()
		end
		
		
		
		if not luv944 then
			luv913.Close()
			luv338("Confirm", 0.4)
			luv409(luv895.Callback, luv943)
		end
	end
	function luv911:Refresh(luv945: {any}, luv946: boolean?)
		
		
		
		
		
		local luv947 = #luv945 == #self.Values
		if luv947 then
			for luv948, luv949 in ipairs(luv945) do
				if self.Values[luv948] ~= luv949 then
					luv947 = false
					break
				end
			end
		end
		if luv947 then
			
			self.Values = luv945
			if not luv946 or not table.find(luv945, self.Value) then
				local luv950 = luv945[1]
				if luv950 ~= self.Value then
					self:Set(luv950, true)
				end
			end
			return
		end

		self.Values = luv945
		
		
		
		luv428(luv915)
		for luv951, luv952 in ipairs(luv909:GetChildren()) do
			if luv952:IsA("TextButton") then
				luv952:Destroy()
			end
		end
		table.clear(luv916)
		if not luv946 or not table.find(luv945, self.Value) then
			self.Value = luv945[1]
		end
		local luv953 = luv909.CanvasPosition
		self:_build()
		if self.Value then
			self:Set(self.Value, true)
		end
		
		
		luv909.CanvasPosition = luv953
	end
	
	
	
	
	
	local function luv954(luv955: {[string]: any}, luv956: boolean)
		local luv957 = luv955.Value == luv911.Value
		local luv958 = 0.12
		luv364(luv955.Button, luv958, {
			BackgroundTransparency = if luv957 then 0.45 elseif luv956 then 0.78 else 1,
		})
		luv364(luv955.Accent, luv958, {
			BackgroundTransparency = luv957 and 0 or 1,
			Size = UDim2.fromOffset(2, luv957 and 14 or 6),
		})
		luv364(luv955.Label, luv958, {
			TextColor3 = (luv957 or luv956) and luv148.Text or luv148.MutedText,
			
			
			Position = UDim2.fromOffset(luv957 and 16 or (luv956 and 14 or 12), 0),
		})
		luv955.Label.FontFace = luv957 and luv137.Semibold or luv137.Medium
		for luv959, luv960 in ipairs(luv955.Check:GetChildren()) do
			if luv960:IsA("Frame") then
				luv364(luv960, luv958, { BackgroundTransparency = luv957 and 0 or 1 })
			end
		end
	end

	function luv961()
		for luv962, luv963 in ipairs(luv916) do
			luv954(luv963, false)
		end
	end

	function luv911:_build()
		for luv964, luv965 in ipairs(self.Values) do
			local luv966 = luv279({
				Name = "Option",
				Size = UDim2.new(1, 0, 0, luv143),
				BackgroundColor3 = luv148.Selected,
				BackgroundTransparency = 1,
				Text = "",
				LayoutOrder = luv964,
				ZIndex = 42,
				Parent = luv909,
			}, { luv163(6) })

			
			
			local luv967 = luv149("Frame", {
				Name = "Accent",
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 7, 0.5, 0),
				Size = UDim2.fromOffset(2, 6),
				BackgroundColor3 = luv148.Accent,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 43,
				Parent = luv966,
			}, { luv163(2) }) :: Frame

			local luv968 = luv273({
				Name = "OptionText",
				Position = UDim2.fromOffset(12, 0),
				Size = UDim2.new(1, -38, 1, 0),
				FontFace = luv137.Medium,
				Text = tostring(luv965),
				TextColor3 = luv148.MutedText,
				TextSize = 12,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 43,
				Parent = luv966,
			})

			
			
			local luv969 = luv149("Frame", {
				Name = "Check",
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -8, 0.5, 0),
				Size = UDim2.fromOffset(10, 10),
				BackgroundTransparency = 1,
				ZIndex = 43,
				Parent = luv966,
			}) :: Frame
			luv149("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(3, 6),
				Size = UDim2.fromOffset(2, 6),
				Rotation = -45,
				BackgroundColor3 = luv148.Accent,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 44,
				Parent = luv969,
			}, { luv163(1) })
			luv149("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(7, 4),
				Size = UDim2.fromOffset(2, 10),
				Rotation = 45,
				BackgroundColor3 = luv148.Accent,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 44,
				Parent = luv969,
			}, { luv163(1) })

			local luv970 = {
				Value = luv965,
				Button = luv966,
				Accent = luv967,
				Label = luv968,
				Check = luv969,
				Search = luv924(luv965),
			}
			table.insert(luv916, luv970)
			luv954(luv970, false)

			table.insert(luv915, luv966.MouseEnter:Connect(function()
				luv954(luv970, true)
			end))
			table.insert(luv915, luv966.MouseLeave:Connect(function()
				luv954(luv970, false)
			end))
			table.insert(luv915, luv966.MouseButton1Click:Connect(function()
				luv911:Set(luv965)
			end))
		end
		
		
		luv929()
	end
	luv911.Window = self.Window
	luv911:_build()
	if luv911.Value then
		luv911:Set(luv911.Value, true)
	end

	
	
	function luv911:SetSearch(luv971: string?)
		local luv972 = tostring(luv971 or "")
		if luv972 == luv918 then
			return
		end
		luv918 = luv972
		if luv908 and luv908.Text ~= luv972 then
			luv908.Text = luv972
		end
		luv929()
		if luv907.Visible then
			luv935()
			
			
			
			task.defer(function()
				if luv907.Visible then
					luv935()
				end
			end)
		end
	end

	if luv908 then
		
		
		
		table.insert(luv912._connections, luv908:GetPropertyChangedSignal("Text"):Connect(function()
			luv911:SetSearch(luv908.Text)
		end))
	end

	table.insert(luv912._connections, luv899.MouseButton1Click:Connect(function()
		if luv907.Visible then
			luv913.Close()
		else
			luv913.Open()
		end
	end))

	
	table.insert(luv912._inputBegan, function(luv973)
		if not luv907.Visible or not luv416(luv973) then
			return
		end
		local luv974 = Vector2.new(luv973.Position.X, luv973.Position.Y)
		local function luv975(luv976: GuiObject): boolean
			local luv977 = luv976.AbsolutePosition
			local luv978 = luv976.AbsoluteSize
			return luv974.X >= luv977.X and luv974.X <= luv977.X + luv978.X
				and luv974.Y >= luv977.Y and luv974.Y <= luv977.Y + luv978.Y
		end
		if not luv975(luv899) and not luv975(luv907) then
			luv913.Close()
		end
	end)

	return luv839(self, luv895.Flag, luv911)
end

local function luv979(): {Color3}
	local luv980: {Color3} = {}
	for luv981 = 0, 127 do
		local luv982, luv983 = pcall(BrickColor.palette, luv981)
		if luv982 and luv983 then
			table.insert(luv980, luv983.Color)
		end
	end
	return luv980
end

local function luv984(luv985: number): {Color3}
	local luv986: {Color3} = {}
	for luv987 = 0, luv985 - 1 do
		local luv988 = luv985 <= 1 and 0 or luv987 / (luv985 - 1)
		table.insert(luv986, Color3.new(luv988, luv988, luv988))
	end
	return luv986
end

local function luv989(luv990: Color3): string
	return string.format(
		"%02X%02X%02X",
		math.clamp(math.round(luv990.R * 255), 0, 255),
		math.clamp(math.round(luv990.G * 255), 0, 255),
		math.clamp(math.round(luv990.B * 255), 0, 255)
	)
end

local function luv991(luv992: string): Color3?
	local luv993 = string.gsub(string.upper(luv992), "[^0-9A-F]", "")
	
	
	if #luv993 == 3 then
		luv993 = string.gsub(luv993, "(.)", "%1%1")
	end
	if #luv993 ~= 6 then
		return nil
	end
	local luv994 = tonumber(luv993, 16)
	if not luv994 then
		return nil
	end
	return Color3.fromRGB(
		bit32.band(bit32.rshift(luv994, 16), 255),
		bit32.band(bit32.rshift(luv994, 8), 255),
		bit32.band(luv994, 255)
	)
end

local luv995 = 96
local luv996: any = nil

local luv997: any = nil
local luv998 = false

local function luv999(luv1000: Instance?): any
	if luv998 then
		return luv996
	end
	luv998 = true
	
	
	local luv1001 = pcall(function()
		local luv1002 = luv995
		local luv1003 = math.round((luv1002 * 2) / math.sqrt(3))
		local luv1004 = luv1003 / 2
		local luv1005 = luv1002 / 2
		local luv1006 = game:GetService("AssetService"):CreateEditableImage({ Size = Vector2.new(luv1002, luv1003) })
		local luv1007 = buffer.create(luv1002 * luv1003 * 4)
		for luv1008 = 0, luv1003 - 1 do
			for luv1009 = 0, luv1002 - 1 do
				
				
				local luv1010 = 0
				for luv1011 = 0, 2 do
					for luv1012 = 0, 2 do
						local luv1013 = math.abs((luv1009 + ((luv1012 + 0.5) / 3)) - luv1005)
						local luv1014 = math.abs((luv1008 + ((luv1011 + 0.5) / 3)) - luv1004)
						
						
						
						if luv1013 <= luv1005 and luv1014 <= luv1004 * (1 - (luv1013 / luv1002)) then
							luv1010 += 1
						end
					end
				end
				local luv1015 = ((luv1008 * luv1002) + luv1009) * 4
				buffer.writeu8(luv1007, luv1015, 255)
				buffer.writeu8(luv1007, luv1015 + 1, 255)
				buffer.writeu8(luv1007, luv1015 + 2, 255)
				buffer.writeu8(luv1007, luv1015 + 3, math.round((luv1010 / 9) * 255))
			end
		end
		luv1006:WritePixelsBuffer(Vector2.zero, Vector2.new(luv1002, luv1003), luv1007)
		local luv1016 = Content.fromObject(luv1006)

		local luv1017 = luv149("ImageLabel", {
			Name = "HexagonProbe",
			Size = UDim2.fromOffset(1, 1),
			BackgroundTransparency = 1,
			ImageTransparency = 1,
			ImageContent = luv1016,
			Parent = luv1000,
		}) :: ImageLabel
		
		local luv1018 = os.clock() + 0.35
		while not luv1017.IsLoaded and os.clock() < luv1018 do
			task.wait()
		end
		local luv1019 = luv1017.IsLoaded
		luv1017:Destroy()
		if luv1019 then
			luv997 = luv1006
			luv996 = luv1016
		end
	end)
	if not luv1001 then
		luv997 = nil
		luv996 = nil
	end
	return luv996
end

local luv1020 = 26
local luv1021 = 30
local luv1022 = 2
local luv1023 = luv1020 + luv1022
local luv1024 = math.floor(luv1021 * 0.75) + luv1022


local luv1025 = luv1021 + luv1022
local luv1026 = 18
local luv1027 = 12
local luv1028 = 46

function luv434:AddColorpicker(luv1029: any)
	luv1029 = luv1029 or {}
	local luv1030 = luvcatttText(luv1029.Text or "Color")
	local luv1031 = self.Window
	local luv1032 = math.max(2, luv1029.Columns or 12)
	local luv1033 = luv979()
	local luv1034 = luv984(luv1032)
	local luv1035 = luv828(self, luv1029.Description and 68 or 56, luv1030, luv1029.Description, luv1029.IconRole or "Sparkles", 152)

	local luv1036 = luv279({
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -5, 0.5, 0),
		Size = UDim2.fromOffset(126, 34),
		BackgroundColor3 = luv148.Selected,
		BackgroundTransparency = 0,
		Parent = luv1035,
	}, {
		luv163(8),
		luv171(luv148.Border, luv141.Control),
	})
	local luv1037 = luv149("Frame", {
		Name = "Fill",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 6, 0.5, 0),
		Size = UDim2.fromOffset(20, 20),
		BackgroundColor3 = luv148.White,
		BorderSizePixel = 0,
		Parent = luv1036,
	}, { luv163(6), luv171(luv148.Border, luv141.Inner) }) :: Frame
	local luv1038 = luv273({
		Name = "Hex",
		Position = UDim2.fromOffset(34, 0),
		Size = UDim2.new(1, -44, 1, 0),
		FontFace = luv137.Mono,
		Text = "#FFFFFF",
		TextSize = 12,
		Parent = luv1036,
	})

	
	
	
	local luv1039 = luv1031.Assets.Hexagon
	local luv1040 = (type(luv1039) == "string" and luv1039 ~= "") and luv1039 or nil
	local luv1041 = luv1040 == nil and luv999(luv1031.Gui) or nil
	local luv1042 = luv1040 ~= nil or luv1041 ~= nil
	local luv1043 = luv1042 and "ImageTransparency" or "BackgroundTransparency"
	local luv1044 = luv1042 and "ImageColor3" or "BackgroundColor3"
	local luv1045 = luv1042 and luv1024 or luv1025
	
	local luv1046 = luv1042 and math.floor(luv1023 / 2) or 0

	
	
	local luv1047 = math.max(1, math.ceil(#luv1033 / luv1032))
	local luv1048 = (luv1032 * luv1023) + luv1046
	local luv1049 = ((luv1047 - 1) * luv1045) + luv1021
	local luv1050 = luv1049 + luv1026
	local luv1051 = luv1050 + luv1021
	local luv1052 = luv1048 + (luv1027 * 2)
	local luv1053 = luv1051 + (luv1027 * 2) + luv1028

	
	
	local luv1054 = luv149("UIScale", { Scale = 1 }) :: UIScale
	local luv1055 = luv149("Frame", {
		Name = "ColorPalette",
		AnchorPoint = Vector2.new(0, 0),
		Size = UDim2.fromOffset(luv1052, luv1053),
		BackgroundColor3 = luv148.SurfaceHover,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 41,
		Parent = luv1031.Overlay,
	}, {
		luv1054,
		luv163(10),
		luv171(luv148.Border, luv141.Popup),
		luv185(Color3.fromRGB(40, 40, 44), Color3.fromRGB(25, 25, 28), 105),
	}) :: Frame

	local luv1056 = luv149("Frame", {
		Name = "Grid",
		Position = UDim2.fromOffset(luv1027, luv1027),
		Size = UDim2.fromOffset(luv1048, luv1051),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 43,
		Parent = luv1055,
	}) :: Frame
	luv149("Frame", {
		Name = "GreyDivider",
		Position = UDim2.fromOffset(0, luv1049 + math.floor(luv1026 / 2)),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = luv148.Divider,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ZIndex = 43,
		Parent = luv1056,
	})

	local luv1057: {{[string]: any}} = {}
	local luv1058: {[string]: any}? = nil

	local function luv1059(luv1060: Color3, luv1061: number, luv1062: number)
		local luv1063 = luv1061 + (luv1020 / 2)
		local luv1064 = luv1062 + (luv1021 / 2)
		local luv1065 = {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(luv1063, luv1064),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = luv1056,
		}
		local luv1066: GuiObject
		local luv1067: GuiObject
		if luv1042 then
			local luv1068 = table.clone(luv1065)
			luv1068.Size = UDim2.fromOffset(luv1020 + 6, luv1021 + 7)
			if luv1040 then
				luv1068.Image = luv1040
			else
				luv1068.ImageContent = luv1041
			end
			luv1068.ImageColor3 = luv148.White
			luv1068.ImageTransparency = 1
			luv1068.ZIndex = 44
			luv1066 = luv149("ImageLabel", luv1068) :: GuiObject
			local luv1069 = table.clone(luv1065)
			luv1069.Size = UDim2.fromOffset(luv1020, luv1021)
			if luv1040 then
				luv1069.Image = luv1040
			else
				luv1069.ImageContent = luv1041
			end
			luv1069.ImageColor3 = luv1060
			luv1069.ZIndex = 45
			luv1067 = luv149("ImageLabel", luv1069) :: GuiObject
		else
			local luv1070 = table.clone(luv1065)
			luv1070.Size = UDim2.fromOffset(luv1020 + 6, luv1021 + 7)
			luv1070.BackgroundColor3 = luv148.White
			luv1070.ZIndex = 44
			luv1066 = luv149("Frame", luv1070, { luv163(7) }) :: GuiObject
			local luv1071 = table.clone(luv1065)
			luv1071.Size = UDim2.fromOffset(luv1020, luv1021)
			luv1071.BackgroundColor3 = luv1060
			luv1071.BackgroundTransparency = 0
			luv1071.ZIndex = 45
			luv1067 = luv149("Frame", luv1071, { luv163(6) }) :: GuiObject
		end
		table.insert(luv1057, { Color = luv1060, Fill = luv1067, Marker = luv1066, CentreX = luv1063, CentreY = luv1064 })
	end

	for luv1072, luv1073 in ipairs(luv1033) do
		local luv1074 = luv1072 - 1
		local luv1075 = math.floor(luv1074 / luv1032)
		local luv1076 = luv1074 % luv1032
		local luv1077 = (luv1075 % 2 == 1) and luv1046 or 0
		luv1059(luv1073, (luv1076 * luv1023) + luv1077, luv1075 * luv1045)
	end
	for luv1078, luv1079 in ipairs(luv1034) do
		luv1059(luv1079, (luv1078 - 1) * luv1023, luv1050)
	end

	local luv1080 = luv149("Frame", {
		Name = "Preview",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, luv1027, 1, -luv1027),
		Size = UDim2.fromOffset(34, 30),
		BackgroundColor3 = luv148.White,
		BorderSizePixel = 0,
		ZIndex = 43,
		Parent = luv1055,
	}, { luv163(9), luv171(luv148.Border, luv141.Inner, true) }) :: Frame
	local luv1081 = luv149("TextBox", {
		Name = "HexInput",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, luv1027 + 42, 1, -luv1027),
		Size = UDim2.new(1, -(luv1027 * 2) - 42, 0, 30),
		BackgroundColor3 = luv148.Selected,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		FontFace = luv137.Mono,
		PlaceholderText = "RRGGBB",
		PlaceholderColor3 = luv148.FaintText,
		Text = "FFFFFF",
		TextColor3 = luv148.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 43,
		Parent = luv1055,
	}, { luv163(9), luv171(luv148.Border, luv141.Inner, true), luv178(0, 11, 0, 11) }) :: TextBox

	local luv1082 = { Type = "Colorpicker", Value = Color3.fromRGB(255, 255, 255), Instance = luv1035 }
	local luv1083 = {}
	local luv1084: RBXScriptConnection? = nil

	local function luv1085()
		for luv1086, luv1087 in ipairs(luv1057) do
			local luv1088 = luv1087.Color == luv1082.Value
			if luv1088 then
				luv1087.Marker[luv1044] = luv148.White
				luv1087.Marker[luv1043] = 0
			elseif luv1087 == luv1058 then
				luv1087.Marker[luv1044] = luv148.MutedText
				luv1087.Marker[luv1043] = 0.45
			else
				luv1087.Marker[luv1043] = 1
			end
		end
	end

	function luv1082:Set(luv1089: any, luv1090: boolean?)
		local luv1091: Color3? = nil
		if type(luv1089) == "Color3" then
			luv1091 = luv1089
		elseif type(luv1089) == "string" then
			luv1091 = luv991(luv1089)
		end
		if not luv1091 then
			return
		end
		self.Value = luv1091
		local luv1092 = luv989(luv1091)
		luv1037.BackgroundColor3 = luv1091
		luv1038.Text = "#" .. luv1092
		luv1080.BackgroundColor3 = luv1091
		if not luv1081:IsFocused() then
			luv1081.Text = luv1092
		end
		luv1085()
		
		
		if not luv1090 then
			luv1083.Close()
			luv338("Tap", 0.38)
			luv409(luv1029.Callback, luv1091)
		end
	end
	function luv1082:OnChanged(luv1093)
		luv1029.Callback = luv1093
		return self
	end

	
	
	
	
	
	local luv1094 = luv1021 / 2

	local function luv1095(luv1096: Vector2)
		local luv1097 = luv1054.Scale
		if luv1097 <= 0 then
			return nil
		end
		local luv1098 = (luv1096.X - luv1056.AbsolutePosition.X) / luv1097
		local luv1099 = (luv1096.Y - luv1056.AbsolutePosition.Y) / luv1097
		local luv1100, luv1101 = nil, math.huge
		for luv1102, luv1103 in ipairs(luv1057) do
			local luv1104 = luv1098 - luv1103.CentreX
			local luv1105 = luv1099 - luv1103.CentreY
			local luv1106 = (luv1104 * luv1104) + (luv1105 * luv1105)
			if luv1106 < luv1101 then
				luv1100, luv1101 = luv1103, luv1106
			end
		end
		if luv1100 and luv1101 <= (luv1094 * luv1094) then
			return luv1100
		end
		return nil
	end

	
	
	local luv1107 = luv279({
		Name = "Surface",
		Position = UDim2.fromOffset(luv1027, luv1027),
		Size = UDim2.fromOffset(luv1048, luv1051),
		BackgroundTransparency = 1,
		ZIndex = 46,
		Parent = luv1055,
	})

	local function luv1108()
		local luv1109 = luv1036.AbsolutePosition
		local luv1110 = luv1036.AbsoluteSize
		local luv1111 = luv1031._uiScale.Scale
		luv1054.Scale = luv1111

		local luv1112 = workspace.CurrentCamera
		local luv1113 = luv1112 and luv1112.ViewportSize.Y or 0
		local luv1114 = luv1112 and luv1112.ViewportSize.X or 0
		local luv1115 = luv1053 * luv1111
		local luv1116 = luv1052 * luv1111
		
		
		local luv1117 = (luv1109.X + luv1110.X) - luv1116
		if luv1114 > 0 then
			luv1117 = math.clamp(luv1117, 8, math.max(8, luv1114 - luv1116 - 8))
		end
		local luv1118 = luv1113 - (luv1109.Y + luv1110.Y)
		if luv1113 > 0 and luv1118 < luv1115 + (14 * luv1111) then
			luv1055.AnchorPoint = Vector2.new(0, 1)
			luv1055.Position = UDim2.fromOffset(luv1117, luv1109.Y - (8 * luv1111))
		else
			luv1055.AnchorPoint = Vector2.new(0, 0)
			luv1055.Position = UDim2.fromOffset(luv1117, luv1109.Y + luv1110.Y + (8 * luv1111))
		end
	end

	function luv1083.Close()
		if not luv1055.Visible then
			return
		end
		luv1055.Visible = false
		luv1058 = nil
		luv1085()
		if luv1084 then
			luv1084:Disconnect()
			luv1084 = nil
		end
	end

	function luv1083.Destroy()
		luv1083.Close()
	end

	function luv1083.Open()
		luv1031:ClosePopups(luv1083)
		luv1055.Visible = true
		luv1108()
		
		luv1084 = luv1036:GetPropertyChangedSignal("AbsolutePosition"):Connect(luv1108)
		task.defer(function()
			if luv1055.Visible then
				luv1108()
			end
		end)
	end

	table.insert(luv1031._popups, luv1083)

	table.insert(luv1031._connections, luv1036.MouseButton1Click:Connect(function()
		if luv1055.Visible then
			luv1083.Close()
		else
			luv1083.Open()
		end
	end))
	table.insert(luv1031._connections, luv1107.InputBegan:Connect(function(luv1119)
		if not luv416(luv1119) then
			return
		end
		local luv1120 = luv1095(Vector2.new(luv1119.Position.X, luv1119.Position.Y))
		if luv1120 then
			luv1082:Set(luv1120.Color)
		end
	end))
	table.insert(luv1031._connections, luv1107.InputChanged:Connect(function(luv1121)
		if not luv418(luv1121) then
			return
		end
		local luv1122 = luv1095(Vector2.new(luv1121.Position.X, luv1121.Position.Y))
		if luv1122 ~= luv1058 then
			luv1058 = luv1122
			luv1085()
		end
	end))
	table.insert(luv1031._connections, luv1107.MouseLeave:Connect(function()
		if luv1058 then
			luv1058 = nil
			luv1085()
		end
	end))
	table.insert(luv1031._connections, luv1081.FocusLost:Connect(function()
		local luv1123 = luv991(luv1081.Text)
		if luv1123 then
			luv1082:Set(luv1123)
		else
			
			luv1081.Text = luv989(luv1082.Value)
		end
	end))

	luv1082:Set(luv1029.Default or Color3.fromRGB(255, 255, 255), true)
	return luv839(self, luv1029.Flag, luv1082)
end

function luv434:AddTextbox(luv1124: any)
	luv1124 = luv1124 or {}
	local luv1125 = luv1124.Text or "Textbox"
	local luv1126 = luv828(self, 68, luv1125, luv1124.Description, luv1124.IconRole or "Logo", 202)
	local luv1127 = luv149("TextBox", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -5, 0.5, 0),
		Size = UDim2.fromOffset(176, 32),
		BackgroundColor3 = luv148.Selected,
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		FontFace = luv137.Mono,
		PlaceholderText = luv1124.Placeholder or "Type here...",
		PlaceholderColor3 = luv148.FaintText,
		Text = luv1124.Default or "",
		TextColor3 = luv148.Text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = luv1126,
	}, { luv163(8), luv171(luv148.Border, luv141.Control), luv178(0, 10, 0, 10) }) :: TextBox
	local luv1128 = { Type = "Textbox", Value = luv1127.Text, Instance = luv1126 }
	function luv1128:Set(luv1129: string, luv1130: boolean?)
		self.Value = tostring(luv1129)
		luv1127.Text = self.Value
		if not luv1130 then
			luv409(luv1124.Callback, self.Value)
		end
	end
	table.insert(self.Window._connections, luv1127.FocusLost:Connect(function(luv1131)
		luv338(luv1131 and "Confirm" or "Tap", 0.34)
		luv1128.Value = luv1127.Text
		if not luv1124.Finished or luv1131 then
			luv409(luv1124.Callback, luv1128.Value)
		end
	end))
	return luv839(self, luv1124.Flag, luv1128)
end

function luv434:AddKeybind(luv1132: any)
	luv1132 = luv1132 or {}
	local luv1133 = luv1132.Text or "Keybind"
	local luv1134 = luv828(self, 64, luv1133, luv1132.Description, luv1132.IconRole or "Logo", 96)
	local luv1135 = luv279({
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -5, 0.5, 0),
		Size = UDim2.fromOffset(74, 30),
		BackgroundColor3 = luv148.Selected,
		BackgroundTransparency = 0,
		Text = "",
		Parent = luv1134,
	}, { luv163(8), luv171(luv148.Border, luv141.Control) })
	local luv1136 = luv273({
		Size = UDim2.fromScale(1, 1),
		Text = "",
		FontFace = luv137.Mono,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Center,
		Parent = luv1135,
	})
	local luv1137 = { Type = "Keybind", Value = luv1132.Default or Enum.KeyCode.RightShift, Instance = luv1134, Listening = false }
	function luv1137:Set(luv1138: Enum.KeyCode, luv1139: boolean?)
		self.Value = luv1138
		luv1136.Text = luv1138 == Enum.KeyCode.Unknown and "None" or luv1138.Name
		if not luv1139 then
			luv409(luv1132.ChangedCallback, luv1138)
		end
	end
	luv1137:Set(luv1137.Value, true)
	table.insert(self.Window._connections, luv1135.MouseButton1Click:Connect(function()
		luv1137.Listening = true
		luv1136.Text = "..."
	end))
	table.insert(self.Window._inputBegan, function(luv1140, luv1141)
		if luv1137.Listening then
			
			
			if luv1141 or luv1140.KeyCode == Enum.KeyCode.Unknown then
				return
			end
			luv1137.Listening = false
			if luv1140.KeyCode == Enum.KeyCode.Escape then
				luv1137:Set(luv1137.Value, true)
			elseif luv1140.KeyCode == Enum.KeyCode.Backspace or luv1140.KeyCode == Enum.KeyCode.Delete then
				luv1137:Set(Enum.KeyCode.Unknown)
			else
				luv1137:Set(luv1140.KeyCode)
			end
			return
		end
		if not luv1141 and luv1137.Value ~= Enum.KeyCode.Unknown and luv1140.KeyCode == luv1137.Value then
			luv338("Confirm", 0.4)
		luv409(luv1132.Callback)
		end
	end)
	return luv839(self, luv1132.Flag, luv1137)
end

function luv434:AddPlayerList(luv1142: any)
	luv1142 = luv1142 or {}
	local luv1143 = self.Window
	local luv1144 = luv1142.MaxVisible or 6
	local luv1145 = 46
	local luv1146 = 6
	local luv1147 = {
		Color3.fromRGB(99, 102, 241),
		Color3.fromRGB(56, 189, 248),
		Color3.fromRGB(244, 114, 182),
		Color3.fromRGB(52, 211, 153),
		Color3.fromRGB(251, 191, 36),
		Color3.fromRGB(167, 139, 250),
		Color3.fromRGB(251, 113, 133),
		Color3.fromRGB(45, 212, 191),
	}

	local luv1148 = luv149("Frame", {
		Name = luv1142.Name or "PlayerList",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = #self.Controls + 1,
		Parent = self.Card,
	}, { luv178(luv1146, 0, luv1146, 0), luv183(luv1146) }) :: Frame
	table.insert(self.Controls, luv1148)

	local luv1149 = luv149("TextBox", {
		Name = "Search",
		Size = UDim2.new(1, 0, 0, 28),
		BackgroundTransparency = 0.2,
		BackgroundColor3 = luv148.SurfaceHover,
		BorderSizePixel = 0,
		FontFace = luv137.Body,
		Text = "",
		PlaceholderText = luv1142.SearchPlaceholder or "Search players...",
		PlaceholderColor3 = luv148.FaintText,
		TextColor3 = luv148.Text,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		LayoutOrder = 1,
		ZIndex = 3,
		Parent = luv1148,
	}, { luv163(8), luv171(luv148.Border, luv141.Control), luv178(0, 9, 0, 9) }) :: TextBox

	local luv1150 = luv149("ScrollingFrame", {
		Name = "Viewport",
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = luv148.Border,
		ScrollBarImageTransparency = 0.4,
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ClipsDescendants = true,
		LayoutOrder = 2,
		Parent = luv1148,
	}, { luv183(luv1146), luv178(2, 2, 2, 2) }) :: ScrollingFrame

	local luv1151 = luv273({
		Name = "Empty",
		Size = UDim2.new(1, 0, 0, 44),
		FontFace = luv137.Body,
		Text = luv1142.EmptyText or "No players in this server.",
		TextColor3 = luv148.FaintText,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Center,
		LayoutOrder = 1,
		Parent = luv1150,
	})

	local function luv1152(luv1153: number)
		local luv1154 = math.max(1, math.min(luv1153, luv1144))
		local luv1155 = luv1154 * luv1145 + math.max(0, luv1154 - 1) * luv1146 + 4
		luv1150.Size = UDim2.new(1, 0, 0, luv1155)
	end
	luv1152(0)

	local luv1156 = {
		Type = "PlayerList",
		Selected = nil :: any,
		Rows = {} :: { any },
		Instance = luv1148,
		Viewport = luv1150,
		SearchBox = luv1149,
	}

	local function luv1157()
		for luv1158, luv1159 in ipairs(luv1156.Rows) do
			if luv1159.Frame and luv1159.Frame.Parent then
				luv1159.Frame:Destroy()
			end
		end
		luv1156.Rows = {}
	end

	local function luv1160(luv1161: any)
		for luv1162, luv1163 in ipairs(luv1156.Rows) do
			local luv1164 = luv1163.Player == luv1161
			luv364(luv1163.Surface, 0.18, { BackgroundTransparency = luv1164 and 0.42 or 0.94 })
			if luv1163.Accent then
				luv364(luv1163.Accent, 0.18, { BackgroundTransparency = luv1164 and 0 or 1 })
			end
		end
		luv1156.Selected = luv1161
		luv338("Tap", 0.4)
		luv409(luv1142.Callback, luv1161)
	end

	local function luv1165(luv1166: any)
		if not luv1166 then
			return
		end
		for luv1167, luv1168 in ipairs(luv1156.Rows) do
			if luv1168.Player == luv1166 then
				return
			end
		end
		local luv1169 = 0
		pcall(function()
			luv1169 = tonumber(luv1166.UserId) or 0
		end)
		local luv1170 = "Player"
		local luv1171, luv1172 = pcall(function()
			return (luv1166.DisplayName or luv1166.Name or "Player")
		end)
		if luv1171 and type(luv1172) == "string" and luv1172 ~= "" then
			luv1170 = luv1172
		end
		local luv1173 = "player"
		pcall(function()
			luv1173 = tostring(luv1166.Name or "player")
		end)
		local luv1174 = luv279({
			Name = "PlayerRow",
			Size = UDim2.new(1, 0, 0, luv1145),
			BackgroundTransparency = 1,
			Text = "",
			LayoutOrder = #luv1156.Rows + 2,
			ZIndex = 3,
			Parent = luv1150,
		}, { luv163(10) }) :: TextButton
		local luv1175 = luv149("Frame", {
			Name = "Surface",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = luv148.Selected,
			BackgroundTransparency = 0.94,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = luv1174,
		}, { luv163(10), luv171(luv148.Border, luv141.Control) }) :: Frame
		local luv1176 = luv149("Frame", {
			Name = "Accent",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.fromOffset(2, 16),
			BackgroundColor3 = luv148.Accent,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 5,
			Parent = luv1174,
		}, { luv163(2) }) :: Frame
		local luv1177 = luv149("Frame", {
			Name = "Avatar",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 0.5, 0),
			Size = UDim2.fromOffset(30, 30),
			BackgroundColor3 = luv1147[(luv1169 % #luv1147) + 1],
			BorderSizePixel = 0,
			ZIndex = 4,
			Parent = luv1174,
		}, { luv163(15), luv171(Color3.new(1, 1, 1), 0.86, false) }) :: Frame
		luv273({
			Name = "Initial",
			Size = UDim2.fromScale(1, 1),
			FontFace = luv137.Bold,
			Text = string.upper(string.sub(luv1170, 1, 1)),
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Center,
			ZIndex = 5,
			Parent = luv1177,
		})
		local luv1178 = luv149("ImageLabel", {
			Name = "Thumb",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = luv1169 > 0 and string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", luv1169) or "",
			ImageTransparency = 0,
			ZIndex = 6,
			Parent = luv1177,
		}, { luv163(15) }) :: ImageLabel
		luv273({
			Name = "Name",
			Position = UDim2.fromOffset(50, 5),
			Size = UDim2.new(1, -62, 0, 20),
			FontFace = luv137.Medium,
			Text = luv1170,
			TextSize = 12,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 4,
			Parent = luv1174,
		})
		luv273({
			Name = "UserName",
			Position = UDim2.fromOffset(50, 24),
			Size = UDim2.new(1, -62, 0, 16),
			FontFace = luv137.Body,
			Text = "@" .. luv1173,
			TextColor3 = luv148.FaintText,
			TextSize = 10,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 4,
			Parent = luv1174,
		})
		local luv1179 = {
			Player = luv1166,
			Frame = luv1174,
			Surface = luv1175,
			Accent = luv1176,
			Avatar = luv1178,
			Name = string.lower(luv1170),
			UserName = string.lower(luv1173),
			UserId = luv1169,
		}
		luv368(luv1174, { HoverScale = 1.003, PressScale = 0.99, HoverDuration = 0.12 })
		table.insert(luv1143._connections, luv1174.MouseButton1Click:Connect(function()
			luv1160(luv1166)
		end))
		table.insert(luv1156.Rows, luv1179)
	end

	local function luv1180()
		local luv1181 = string.lower(tostring(luv1149.Text or ""))
		local luv1182 = 0
		for luv1183, luv1184 in ipairs(luv1156.Rows) do
			local luv1185 = luv1181 == "" or string.find(luv1184.Name, luv1181, 1, true) ~= nil or string.find(luv1184.UserName, luv1181, 1, true) ~= nil
			luv1184.Frame.Visible = luv1185 and true or false
			if luv1185 then luv1182 += 1 end
		end
		luv1151.Visible = luv1182 == 0
		luv1152(luv1182)
	end

	local function luv1186()
		local luv1187 = {}
		local luv1188 = pcall(function()
			for luv1189, luv1190 in ipairs(luv7:GetPlayers()) do
				table.insert(luv1187, luv1190)
			end
		end)
		luv1157()
		if luv1188 then
			for luv1191, luv1192 in ipairs(luv1187) do
				luv1165(luv1192)
			end
		end
		for luv1193, luv1194 in ipairs(luv1156.Rows) do
			luv1194.Frame.LayoutOrder = luv1193 + 1
		end
		luv1180()
		if luv1156.Selected then
			for luv1195, luv1196 in ipairs(luv1156.Rows) do
				if luv1196.Player == luv1156.Selected then
					luv1196.Surface.BackgroundTransparency = 0.12
					if luv1196.Accent then
						luv1196.Accent.BackgroundTransparency = 0
					end
				end
			end
		end
	end

	luv1186()
	pcall(function()
		table.insert(luv1143._connections, luv7.PlayerAdded:Connect(function(luv1197)
			luv1186()
		end))
		table.insert(luv1143._connections, luv7.PlayerRemoving:Connect(function(luv1198)
			if luv1156.Selected == luv1198 then
				luv1156.Selected = nil
			end
			luv1186()
		end))
		table.insert(luv1143._connections, luv1149:GetPropertyChangedSignal("Text"):Connect(luv1180))
	end)

	function luv1156:Refresh()
		luv1186()
	end
	function luv1156:SetCallback(luv1199)
		luv1142.Callback = luv1199
	end
	return luv839(self, luv1142.Flag, luv1156)
end


function luv86.BuildDashboard(luv1362: any, luv1363: Instance)
	local luv1364 = #luv7:GetPlayers()
	local luv1365 = 0
	local luv1366, luv1367 = pcall(function()
		return luv7.MaxPlayers
	end)
	if luv1366 and type(luv1367) == "number" then
		luv1365 = luv1367
	end
	local luv1368 = "0"
	local luv1369, luv1370 = pcall(function()
		return tostring(game.PlaceId)
	end)
	if luv1369 and type(luv1370) == "string" then
		luv1368 = luv1370
	end
	local luv1371 = ""
	local luv1372, luv1373 = pcall(function()
		return tostring(game.JobId)
	end)
	if luv1372 and type(luv1373) == "string" then
		luv1371 = luv1373
	end
	local luv1374 = "Roblox"
	local luv1375 = "Roblox"
	local luv1376 = ""
	local luv1377, luv1378 = pcall(function()
		local luv1379 = game:GetService("MarketplaceService")
		local luv1380 = Enum.InfoType and Enum.InfoType.Asset
		if luv1380 then
			return luv1379:GetProductInfo(tonumber(luv1368) or 0, luv1380)
		end
		return luv1379:GetProductInfo(tonumber(luv1368) or 0)
	end)
	if luv1377 and type(luv1378) == "table" then
		if type(luv1378.Name) == "string" and luv1378.Name ~= "" then
			luv1374 = luv1378.Name
		end
		local luv1381 = luv1378.Creator
		if type(luv1381) == "table" and type(luv1381.Name) == "string" and luv1381.Name ~= "" then
			luv1375 = luv1381.Name
		elseif type(luv1378.CreatorName) == "string" and luv1378.CreatorName ~= "" then
			luv1375 = luv1378.CreatorName
		end
		local luv1382 = tonumber(luv1378.IconImageAssetId) or 0
		if luv1382 > 0 then
			luv1376 = "rbxassetid://" .. tostring(luv1382)
		end
	end
	local luv1383 = (luv9 and type(luv9.DisplayName) == "string" and luv9.DisplayName) or "Player"
	local luv1384 = (luv9 and type(luv9.Name) == "string" and luv9.Name) or "player"
	local luv1385 = luv9 and tonumber(luv9.UserId) or 0

	local luv1386 = luv149("Frame", {
		Name = "WelcomeCard",
		Size = UDim2.new(1, 0, 0, 140),
		BackgroundColor3 = luv148.Surface,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = 1,
		Parent = luv1363,
	}, {
		luv163(12),
		luv171(luv148.Border, luv141.Card),
		luv185(Color3.fromRGB(33, 33, 37), Color3.fromRGB(24, 24, 27), 105),
		luv178(16, 16, 14, 16),
	}) :: Frame
	luv273({
		Name = "WelcomeCaption",
		Position = UDim2.fromOffset(16, 14),
		Size = UDim2.new(1, -100, 0, 14),
		FontFace = luv137.Semibold,
		Text = luvcatttPair("欢迎回来", "WELCOME BACK"),
		TextColor3 = luv148.FaintText,
		TextSize = 10,
		Parent = luv1386,
	})
	luv273({
		Name = "WelcomeName",
		Position = UDim2.fromOffset(16, 30),
		Size = UDim2.new(1, -100, 0, 30),
		FontFace = luv137.Bold,
		Text = luv1383,
		TextSize = 22,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = luv1386,
	})
	luv273({
		Name = "WelcomeHandle",
		Position = UDim2.fromOffset(16, 58),
		Size = UDim2.new(1, -100, 0, 16),
		FontFace = luv137.Medium,
		Text = "@" .. luv1384,
		TextColor3 = luv148.MutedText,
		TextSize = 11,
		Parent = luv1386,
	})
	local luv1387 = {
		{ Text = "v" .. luv86.Version, Icon = luv86.IconLibrary.activity },
		{ Text = luvcatttPair("名称", "Name"), Icon = luv86.IconLibrary.user },
		{ Text = luvcatttPair("头像", "Avatar"), Icon = luv86.IconLibrary.cat },
	}
	for luv1388, luv1389 in ipairs(luv1387) do
		local luv1390 = luv149("Frame", {
			Name = "Pill" .. luv1388,
			Position = UDim2.fromOffset(16 + (luv1388 - 1) * 78, 86),
			Size = UDim2.fromOffset(70, 24),
			BackgroundColor3 = luv148.Selected,
			BackgroundTransparency = 0.2,
			BorderSizePixel = 0,
			Parent = luv1386,
		}, { luv163(6), luv171(luv148.Border, 0.8) })
		luv237(luv1390, {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 8, 0.5, 0),
			Size = UDim2.fromOffset(12, 12),
			ImageColor3 = luv148.MutedText,
			TextColor3 = luv148.MutedText,
			TextSize = 10,
			ZIndex = 2,
			Parent = luv1390,
		}, luv1389.Icon, "")
		luv273({
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 24, 0.5, 0),
			Size = UDim2.new(1, -28, 1, 0),
			FontFace = luv137.Medium,
			Text = luv1389.Text,
			TextColor3 = luv148.MutedText,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 2,
			Parent = luv1390,
		})
	end
	local luv1391 = luv323 or (luv1385 > 0 and string.format("rbxthumb://type=Avatar&id=%d&w=420&h=420", luv1385) or "")
	if luv1391 ~= "" then
		local luv1392 = luv149("ImageLabel", {
			Name = "AvatarAmbient",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -14, 0.5, 0),
			Size = UDim2.fromOffset(214, 190),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = luv1391,
			ImageTransparency = 0.86,
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 1,
			Parent = luv1386,
		}) :: ImageLabel
		luv149("UIGradient", {
			Rotation = 0,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.45, 0.75),
				NumberSequenceKeypoint.new(1, 0.55),
			}),
			Parent = luv1392,
		})
		local luv1393 = luv149("ImageLabel", {
			Name = "WelcomeAvatar",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -4, 0.5, 4),
			Size = UDim2.fromOffset(146, 142),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = luv1391,
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 2,
			Parent = luv1386,
		}) :: ImageLabel
		luv149("UIGradient", {
			Rotation = 0,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.25, 0.6),
				NumberSequenceKeypoint.new(0.55, 0.12),
				NumberSequenceKeypoint.new(1, 0),
			}),
			Parent = luv1393,
		})
	end

	local luv1394 = luv149("Frame", {
		Name = "StatsCard",
		Size = UDim2.new(1, 0, 0, 118),
		BackgroundColor3 = luv148.Surface,
		BorderSizePixel = 0,
		LayoutOrder = 2,
		Parent = luv1363,
	}, {
		luv163(12),
		luv171(luv148.Border, luv141.Card),
		luv185(Color3.fromRGB(33, 33, 37), Color3.fromRGB(24, 24, 27), 105),
		luv178(16, 16, 12, 16),
	}) :: Frame
	luv273({
		Position = UDim2.fromOffset(16, 12),
		Size = UDim2.fromOffset(60, 14),
		FontFace = luv137.Semibold,
		Text = luvcatttPair("帧率", "FPS"),
		TextColor3 = luv148.FaintText,
		TextSize = 10,
		Parent = luv1394,
	})
	local luv1395 = luv273({
		Position = UDim2.fromOffset(0, 14),
		Size = UDim2.new(0.5, -70, 0, 14),
		FontFace = luv137.Medium,
		Text = "min 0   avg 60   max 60",
		TextColor3 = luv148.FaintText,
		TextSize = 9,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = luv1394,
	})
	local luv1396 = luv149("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(0.5, -24, 0.5, 0),
		Size = UDim2.fromOffset(44, 22),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = luv1394,
	}) :: Frame
	for luv1397 = 1, 6 do
		luv149("Frame", {
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.fromOffset(4 + (luv1397 - 1) * 7, 22),
			Size = UDim2.fromOffset(4, 8 + luv1397 * 2),
			BackgroundColor3 = luv148.Text,
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
			Parent = luv1396,
		}, { luv163(1) })
	end

	luv273({
		Name = "PingTitle",
		Position = UDim2.new(0.5, 16, 0, 12),
		Size = UDim2.fromOffset(60, 14),
		FontFace = luv137.Semibold,
		Text = luvcatttPair("延迟", "Ping"),
		TextColor3 = luv148.FaintText,
		TextSize = 10,
		Parent = luv1394,
	})
	local luv1398 = luv273({
		Name = "PingValue",
		Position = UDim2.new(0.5, 16, 0, 28),
		Size = UDim2.fromOffset(120, 30),
		FontFace = luv137.Bold,
		Text = "0 ms",
		TextSize = 22,
		Parent = luv1394,
	})
	local luv1399 = luv149("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -16, 0.5, 0),
		Size = UDim2.fromOffset(44, 22),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = luv1394,
	}) :: Frame
	for luv1400 = 1, 6 do
		luv149("Frame", {
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.fromOffset(4 + (luv1400 - 1) * 7, 22),
			Size = UDim2.fromOffset(4, 10 + ((luv1400 * 3) % 10)),
			BackgroundColor3 = luv148.Text,
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
			Parent = luv1399,
		}, { luv163(1) })
	end
	luv192(luv1394, 74, 16, 16)
	luv273({
		Position = UDim2.fromOffset(16, 82),
		Size = UDim2.fromOffset(140, 18),
		FontFace = luv137.Bold,
		Text = luv1364 .. (luv1365 > 0 and "/" .. luv1365 or "") .. "  Players",
		TextSize = 14,
		Parent = luv1394,
	})
	local luv1401 = luv149("Frame", {
		Name = "ServerCard",
		Size = UDim2.new(1, 0, 0, 128),
		BackgroundColor3 = luv148.Surface,
		BorderSizePixel = 0,
		LayoutOrder = 3,
		Parent = luv1363,
	}, {
		luv163(12),
		luv171(luv148.Border, luv141.Card),
		luv185(Color3.fromRGB(33, 33, 37), Color3.fromRGB(24, 24, 27), 105),
		luv178(16, 16, 12, 16),
	}) :: Frame
	luv237(luv1401, {
		Name = "ServerIcon",
		Position = UDim2.fromOffset(16, 14),
		Size = UDim2.fromOffset(34, 34),
		BackgroundColor3 = luv148.Selected,
		ImageColor3 = luv148.Text,
		TextColor3 = luv148.Text,
		TextSize = 16,
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 2,
		Parent = luv1401,
	}, luv1376 ~= "" and luv1376 or luv86.DefaultAssets.Sparkles, "✦")
	luv273({
		Name = "ServerName",
		Position = UDim2.fromOffset(60, 14),
		Size = UDim2.new(1, -76, 0, 18),
		FontFace = luv137.Bold,
		Text = luv1374,
		TextSize = 14,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = luv1401,
	})
	luv273({
		Name = "ServerMeta",
		Position = UDim2.fromOffset(60, 34),
		Size = UDim2.new(1, -76, 0, 16),
		FontFace = luv137.Medium,
		Text = "by " .. luv1375 .. "  ·  " .. luv1364 .. (luv1365 > 0 and "/" .. luv1365 or "") .. " players",
		TextColor3 = luv148.MutedText,
		TextSize = 10,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = luv1401,
	})
	local luv1402 = {
		{
			Name = "Rejoin",
			Icon = luv86.IconLibrary["repeat-linear"],
			Run = function()
				local luv1403 = game:GetService("TeleportService")
				if luv1371 ~= "" then
					pcall(function()
						luv1403:TeleportToPlaceInstance(tonumber(luv1368) or 0, luv1371, luv9)
					end)
				else
					pcall(function()
						luv1403:Teleport(tonumber(luv1368) or 0, luv9)
					end)
				end
			end,
		},
		{
			Name = "Hop",
			Icon = luv86.IconLibrary["shuffle-linear"],
			Run = function()
				local luv1404 = game:GetService("TeleportService")
				pcall(function()
					luv1404:Teleport(tonumber(luv1368) or 0, luv9)
				end)
			end,
		},
		{
			Name = "Lowest",
			Icon = luv86.IconLibrary.users,
			Run = function()
				local luv1405 = game:GetService("TeleportService")
				pcall(function()
					luv1405:Teleport(tonumber(luv1368) or 0, luv9)
				end)
			end,
		},
		{
			Name = "Job ID",
			Icon = luv86.IconLibrary.command,
			Run = function()
				if luv1371 ~= "" and type(setclipboard) == "function" then
					pcall(function()
						setclipboard(luv1371)
					end)
					luv1362:Notify({ Title = "luvcattt.cc", Content = "Job ID copied.", Duration = 3 })
				else
					luv1362:Notify({ Title = "luvcattt.cc", Content = luv1371 ~= "" and luv1371 or "No Job ID.", Duration = 4 })
				end
			end,
		},
	}
	for luv1406, luv1407 in ipairs(luv1402) do
		local luv1408 = luv279({
			Name = "ServerTile" .. luv1406,
			Position = UDim2.fromOffset(16 + (luv1406 - 1) * 152, 58),
			Size = UDim2.fromOffset(142, 46),
			BackgroundColor3 = luv148.Selected,
			BackgroundTransparency = 0.3,
			BorderSizePixel = 0,
			Text = "",
			Parent = luv1401,
		}, { luv163(8), luv171(luv148.Border, 0.8) })
		luv368(luv1408, { HoverScale = 1.02, PressScale = 0.96 })
		luv237(luv1408, {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 7),
			Size = UDim2.fromOffset(15, 15),
			ImageColor3 = luv148.MutedText,
			TextColor3 = luv148.MutedText,
			TextSize = 12,
			ZIndex = 2,
			Parent = luv1408,
		}, luv1407.Icon, "")
		luv273({
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 26),
			Size = UDim2.new(1, -12, 0, 16),
			FontFace = luv137.Medium,
			Text = luv1407.Name,
			TextColor3 = luv148.MutedText,
			TextSize = 9,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Center,
			ZIndex = 2,
			Parent = luv1408,
		})
		table.insert(luv1362._connections, luv1408.MouseButton1Click:Connect(luv1407.Run))
	end
	luv273({
		Name = "ServerFooter",
		Position = UDim2.fromOffset(16, 108),
		Size = UDim2.new(1, -32, 0, 14),
		FontFace = luv137.Medium,
		Text = "Job " .. (luv1371 ~= "" and string.sub(luv1371, 1, 8) .. "..." or "-") .. "  ·  Place " .. luv1368,
		TextColor3 = luv148.FaintText,
		TextSize = 9,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = luv1401,
	})

	local luv1409 = luv149("Frame", {
		Name = "StatusCard",
		Size = UDim2.new(1, 0, 0, 36),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = 5,
		Parent = luv1363,
	}) :: Frame
	local luv1410 = luv149("Frame", {
		Name = "LinksCard",
		Size = UDim2.new(1, 0, 0, 106),
		BackgroundColor3 = luv148.Surface,
		BorderSizePixel = 0,
		LayoutOrder = 4,
		Parent = luv1363,
	}, {
		luv163(12),
		luv171(luv148.Border, luv141.Card),
		luv185(Color3.fromRGB(33, 33, 37), Color3.fromRGB(24, 24, 27), 105),
		luv178(16, 16, 12, 16),
	}) :: Frame
	luv273({
		Name = "LinksTitle",
		Position = UDim2.fromOffset(16, 12),
		Size = UDim2.fromOffset(120, 14),
		FontFace = luv137.Semibold,
		Text = luvcatttPair("链接", "LINKS"),
		TextColor3 = luv148.FaintText,
		TextSize = 10,
		Parent = luv1410,
	})
	local luv1411 = 0
	for luv1412, luv1413 in ipairs(luv1362.Tabs) do
		luv1411 += #luv1413.Sections
	end
	local luv1414 = {
		{ Name = "Website", Value = "https://www.roblox.com/games/" .. luv1368, Icon = luv86.IconLibrary.info },
		{ Name = "Feature list", Value = #luv1362.Tabs .. " tabs  ·  " .. luv1411 .. " sections", Icon = luv86.IconLibrary.activity },
	}
	for luv1415, luv1416 in ipairs(luv1414) do
		local luv1417 = 34 + (luv1415 - 1) * 34
		luv237(luv1410, {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.fromOffset(20, luv1417 + 10),
			Size = UDim2.fromOffset(14, 14),
			ImageColor3 = luv148.MutedText,
			TextColor3 = luv148.MutedText,
			TextSize = 11,
			ZIndex = 2,
			Parent = luv1410,
		}, luv1416.Icon, "")
		luv273({
			Position = UDim2.fromOffset(42, luv1417),
			Size = UDim2.new(1, -110, 0, 14),
			FontFace = luv137.Semibold,
			Text = luv1416.Name,
			TextSize = 11,
			Parent = luv1410,
		})
		luv273({
			Position = UDim2.fromOffset(42, luv1417 + 15),
			Size = UDim2.new(1, -110, 0, 14),
			FontFace = luv137.Medium,
			Text = luv1416.Value,
			TextColor3 = luv148.FaintText,
			TextSize = 9,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = luv1410,
		})
		local luv1418 = luv279({
			Name = "Copy" .. luv1415,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -16, 0, luv1417 + 10),
			Size = UDim2.fromOffset(26, 26),
			BackgroundColor3 = luv148.Selected,
			BackgroundTransparency = 0.3,
			Text = "",
			Parent = luv1410,
		}, { luv163(6), luv171(luv148.Border, 0.8) })
		luv368(luv1418, { HoverScale = 1.05, PressScale = 0.94 })
		luv237(luv1418, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.fromOffset(12, 12),
			ImageColor3 = luv148.MutedText,
			TextColor3 = luv148.MutedText,
			TextSize = 10,
			ZIndex = 2,
			Parent = luv1418,
		}, luv86.IconLibrary.command, "")
		local luv1419 = luv1416.Value
		table.insert(luv1362._connections, luv1418.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				pcall(function()
					setclipboard(luv1419)
				end)
				luv1362:Notify({ Title = "luvcattt.cc", Content = "Copied.", Duration = 2 })
			end
		end))
	end
	luv149("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromOffset(16, 18),
		Size = UDim2.fromOffset(6, 6),
		BackgroundColor3 = luv148.Text,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		Parent = luv1409,
	}, { luv163(3) })
	luv273({
		Position = UDim2.fromOffset(28, 10),
		Size = UDim2.new(1, -180, 0, 16),
		FontFace = luv137.Medium,
		Text = luvcatttPair("luvcattt.cc   当前执行器已完整兼容。", "luvcattt.cc   Your executor is supported and fully compatible."),
		TextColor3 = luv148.MutedText,
		TextSize = 10,
		Parent = luv1409,
	})
	luv273({
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -56, 0, 10),
		Size = UDim2.fromOffset(100, 16),
		FontFace = luv137.Medium,
		Text = luvcatttPair("点击胶囊或", "Tap the pill or"),
		TextColor3 = luv148.FaintText,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = luv1409,
	})
	luv149("Frame", {
		Name = "Keycap",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(36, 18),
		BackgroundColor3 = luv148.Selected,
		BorderSizePixel = 0,
		Parent = luv1409,
	}, { luv163(5), luv171(luv148.Border, 0.8) })
	luv273({
		Size = UDim2.fromScale(1, 1),
		FontFace = luv137.Semibold,
		Text = "RCtrl",
		TextColor3 = luv148.Text,
		TextSize = 9,
		TextXAlignment = Enum.TextXAlignment.Center,
		ZIndex = 2,
		Parent = luv1409:FindFirstChild("Keycap"),
	})
	local luv1420 = os.clock()
	local luv1421 = 0
	local luv1422 = 0
	local luv1423 = {}
	table.insert(luv1362._connections, luv5.Heartbeat:Connect(function(luv1424)
		if luv1362._destroyed or not luv1394.Parent then
			return
		end
		luv1421 += 1
		luv1422 += luv1424
		if luv1422 >= 0.5 then
			local luv1425 = math.floor(luv1421 / luv1422)
			table.insert(luv1423, luv1425)
			if #luv1423 > 12 then
				table.remove(luv1423, 1)
			end
			local luv1426 = 0
			local luv1427 = luv1425
			local luv1428 = luv1425
			for luv1429, luv1430 in ipairs(luv1423) do
				luv1426 += luv1430
				if luv1430 < luv1427 then
					luv1427 = luv1430
				end
				if luv1430 > luv1428 then
					luv1428 = luv1430
				end
			end
			luv1395.Text = "min " .. luv1427 .. "   avg " .. math.floor(luv1426 / #luv1423) .. "   max " .. luv1428
			local luv1431 = luv1394:FindFirstChild("FPSValue")
			if luv1431 and luv1431:IsA("TextLabel") then
				luv1431.Text = luv1425 .. " fps"
			end
			luv1421 = 0
			luv1422 = 0
		end
		local luv1432 = math.max(0, math.floor(os.clock() - luv1420))
		local luv1433 = luv1394:FindFirstChild("SessionValue")
		if luv1433 and luv1433:IsA("TextLabel") then
			luv1433.Text = math.floor(luv1432 / 60) .. "m " .. (luv1432 % 60) .. "s"
		end
	end))
	luv273({
		Name = "FPSValue",
		Position = UDim2.fromOffset(16, 28),
		Size = UDim2.fromOffset(120, 30),
		FontFace = luv137.Bold,
		Text = "60 fps",
		TextSize = 22,
		ZIndex = 2,
		Parent = luv1394,
	})
	luv273({
		Name = "SessionValue",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -16, 0, 82),
		Size = UDim2.fromOffset(140, 18),
		FontFace = luv137.Bold,
		Text = "0m 0s",
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 2,
		Parent = luv1394,
	})
	local luv1434 = {}
	local luv1435 = 0
	table.insert(luv1362._connections, luv5.Heartbeat:Connect(function()
		if luv1362._destroyed or not luv1398.Parent then
			return
		end
		luv1435 += 1
		if luv1435 % 600 ~= 0 then
			return
		end
		local luv1436, luv1437 = pcall(function()
			return luv9:GetNetworkPing()
		end)
		if luv1436 and type(luv1437) == "number" then
			local luv1438 = math.floor(luv1437 * 1000)
			table.insert(luv1434, luv1438)
			if #luv1434 > 12 then
				table.remove(luv1434, 1)
			end
			local luv1439 = 0
			local luv1440 = luv1438
			local luv1441 = luv1438
			for luv1442, luv1443 in ipairs(luv1434) do
				luv1439 += luv1443
				if luv1443 < luv1440 then
					luv1440 = luv1443
				end
				if luv1443 > luv1441 then
					luv1441 = luv1443
				end
			end
			luv1398.Text = luv1438 .. " ms"
			local luv1444 = luv1394:FindFirstChild("PingRange")
			if luv1444 and luv1444:IsA("TextLabel") then
				luv1444.Text = "min " .. luv1440 .. "   avg " .. math.floor(luv1439 / #luv1434) .. "   max " .. luv1441
			end
		end
	end))
	luv273({
		Name = "PingRange",
		Position = UDim2.new(1, -146, 0, 14),
		Size = UDim2.fromOffset(130, 14),
		FontFace = luv137.Medium,
		Text = "min 0   avg 0   max 0",
		TextColor3 = luv148.FaintText,
		TextSize = 9,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 2,
		Parent = luv1394,
	})
end


-- ===== 扩展图标库（7330 条 + 内置 62 条 + 别名） =====
luv86.Icons = {
	["4-k-bold"] = "rbxassetid://101120062438598",
	["4-k-bold-duotone"] = "rbxassetid://126989059970515",
	["4-k-broken"] = "rbxassetid://92249598853910",
	["4-k-line-duotone"] = "rbxassetid://104684186471030",
	["4-k-linear"] = "rbxassetid://97192250167717",
	["4-k-outline"] = "rbxassetid://125154263962247",
	["accessibility-bold"] = "rbxassetid://93185703470955",
	["accessibility-bold-duotone"] = "rbxassetid://92804781804692",
	["accessibility-broken"] = "rbxassetid://118663159902292",
	["accessibility-line-duotone"] = "rbxassetid://89775331976041",
	["accessibility-linear"] = "rbxassetid://135355322565211",
	["accessibility-outline"] = "rbxassetid://116113708071947",
	["accumulator-bold"] = "rbxassetid://77779477064861",
	["accumulator-linear"] = "rbxassetid://137952694280343",
	["add-circle-bold"] = "rbxassetid://139478909806812",
	["add-circle-bold-duotone"] = "rbxassetid://111633677396509",
	["add-circle-broken"] = "rbxassetid://71971473356064",
	["add-circle-line-duotone"] = "rbxassetid://108955871025711",
	["add-circle-linear"] = "rbxassetid://90038352293436",
	["add-circle-outline"] = "rbxassetid://109943070611447",
	["add-folder-bold"] = "rbxassetid://79676023660166",
	["add-folder-bold-duotone"] = "rbxassetid://118608478399586",
	["add-folder-broken"] = "rbxassetid://102791878721789",
	["add-folder-line-duotone"] = "rbxassetid://124221659981268",
	["add-folder-linear"] = "rbxassetid://106830316070672",
	["add-folder-outline"] = "rbxassetid://104075011759824",
	["add-square-bold"] = "rbxassetid://123814080145589",
	["add-square-bold-duotone"] = "rbxassetid://81887342786441",
	["add-square-broken"] = "rbxassetid://83452998181816",
	["add-square-line-duotone"] = "rbxassetid://116678313492064",
	["add-square-linear"] = "rbxassetid://102198172144691",
	["add-square-outline"] = "rbxassetid://107788851217472",
	["adhesive-plaster-2-bold"] = "rbxassetid://137710405817081",
	["adhesive-plaster-2-bold-duotone"] = "rbxassetid://93176492500638",
	["adhesive-plaster-2-broken"] = "rbxassetid://104186835386613",
	["adhesive-plaster-2-line-duotone"] = "rbxassetid://83052367948642",
	["adhesive-plaster-2-linear"] = "rbxassetid://132663571218762",
	["adhesive-plaster-2-outline"] = "rbxassetid://127391781443100",
	["adhesive-plaster-bold"] = "rbxassetid://103862563694954",
	["adhesive-plaster-bold-duotone"] = "rbxassetid://80607228784025",
	["adhesive-plaster-broken"] = "rbxassetid://127197845342097",
	["adhesive-plaster-line-duotone"] = "rbxassetid://111133662128228",
	["adhesive-plaster-linear"] = "rbxassetid://89011561018209",
	["adhesive-plaster-outline"] = "rbxassetid://132644107616701",
	["airbuds-bold"] = "rbxassetid://79899601682293",
	["airbuds-bold-duotone"] = "rbxassetid://130500351179392",
	["airbuds-broken"] = "rbxassetid://104040998713846",
	["airbuds-case-bold"] = "rbxassetid://91577497572229",
	["airbuds-case-bold-duotone"] = "rbxassetid://96191423377681",
	["airbuds-case-broken"] = "rbxassetid://95028736705834",
	["airbuds-case-charge-bold"] = "rbxassetid://81628313108625",
	["airbuds-case-charge-bold-duotone"] = "rbxassetid://126610964287555",
	["airbuds-case-charge-broken"] = "rbxassetid://121635528897600",
	["airbuds-case-charge-line-duotone"] = "rbxassetid://91805505157992",
	["airbuds-case-charge-linear"] = "rbxassetid://96629634786686",
	["airbuds-case-charge-outline"] = "rbxassetid://104541144936328",
	["airbuds-case-line-duotone"] = "rbxassetid://71484176302988",
	["airbuds-case-linear"] = "rbxassetid://120992094343706",
	["airbuds-case-minimalistic-bold"] = "rbxassetid://101860495296783",
	["airbuds-case-minimalistic-bold-duotone"] = "rbxassetid://86048583298461",
	["airbuds-case-minimalistic-broken"] = "rbxassetid://101125376103800",
	["airbuds-case-minimalistic-line-duotone"] = "rbxassetid://130104574629189",
	["airbuds-case-minimalistic-linear"] = "rbxassetid://72790211117123",
	["airbuds-case-minimalistic-outline"] = "rbxassetid://92069759383931",
	["airbuds-case-open-bold"] = "rbxassetid://101161334364687",
	["airbuds-case-open-bold-duotone"] = "rbxassetid://94953273950585",
	["airbuds-case-open-broken"] = "rbxassetid://98193099951437",
	["airbuds-case-open-line-duotone"] = "rbxassetid://72379870644725",
	["airbuds-case-open-linear"] = "rbxassetid://91026686980303",
	["airbuds-case-open-outline"] = "rbxassetid://83652205721846",
	["airbuds-case-outline"] = "rbxassetid://97395187208293",
	["airbuds-charge-bold"] = "rbxassetid://100856387884674",
	["airbuds-charge-bold-duotone"] = "rbxassetid://132338886450738",
	["airbuds-charge-broken"] = "rbxassetid://77114643428928",
	["airbuds-charge-line-duotone"] = "rbxassetid://81136650694316",
	["airbuds-charge-linear"] = "rbxassetid://139020596016678",
	["airbuds-charge-outline"] = "rbxassetid://117672036352003",
	["airbuds-check-bold"] = "rbxassetid://73717092179504",
	["airbuds-check-bold-duotone"] = "rbxassetid://100179763445970",
	["airbuds-check-broken"] = "rbxassetid://92600356442092",
	["airbuds-check-line-duotone"] = "rbxassetid://128590100385706",
	["airbuds-check-linear"] = "rbxassetid://139465354348116",
	["airbuds-check-outline"] = "rbxassetid://73172565688898",
	["airbuds-left-bold"] = "rbxassetid://83620215682090",
	["airbuds-left-bold-duotone"] = "rbxassetid://110546989723741",
	["airbuds-left-broken"] = "rbxassetid://81535372177862",
	["airbuds-left-line-duotone"] = "rbxassetid://95169030169415",
	["airbuds-left-linear"] = "rbxassetid://81089392910038",
	["airbuds-left-outline"] = "rbxassetid://101024217127572",
	["airbuds-line-duotone"] = "rbxassetid://139388728886852",
	["airbuds-linear"] = "rbxassetid://101905716349699",
	["airbuds-outline"] = "rbxassetid://135210558452887",
	["airbuds-remove-bold"] = "rbxassetid://80866575674358",
	["airbuds-remove-bold-duotone"] = "rbxassetid://104975882572570",
	["airbuds-remove-broken"] = "rbxassetid://100765076615629",
	["airbuds-remove-line-duotone"] = "rbxassetid://110903500125448",
	["airbuds-remove-linear"] = "rbxassetid://130999269199614",
	["airbuds-remove-outline"] = "rbxassetid://76414479047185",
	["airbuds-right-bold"] = "rbxassetid://125657715024097",
	["airbuds-right-bold-duotone"] = "rbxassetid://126020132950731",
	["airbuds-right-broken"] = "rbxassetid://77450501817651",
	["airbuds-right-line-duotone"] = "rbxassetid://91117762528879",
	["airbuds-right-linear"] = "rbxassetid://72971004377034",
	["airbuds-right-outline"] = "rbxassetid://114184924534774",
	["alarm-add-bold"] = "rbxassetid://118832521157694",
	["alarm-add-bold-duotone"] = "rbxassetid://117424009778706",
	["alarm-add-broken"] = "rbxassetid://139483915053493",
	["alarm-add-line-duotone"] = "rbxassetid://97013397656297",
	["alarm-add-linear"] = "rbxassetid://126866868996446",
	["alarm-add-outline"] = "rbxassetid://100699705449510",
	["alarm-bold"] = "rbxassetid://87863196054318",
	["alarm-bold-duotone"] = "rbxassetid://97354068318819",
	["alarm-broken"] = "rbxassetid://129247739055305",
	["alarm-line-duotone"] = "rbxassetid://76445983824581",
	["alarm-linear"] = "rbxassetid://80848643578674",
	["alarm-outline"] = "rbxassetid://106044644889772",
	["alarm-pause-bold"] = "rbxassetid://140034283208649",
	["alarm-pause-bold-duotone"] = "rbxassetid://132658343089567",
	["alarm-pause-broken"] = "rbxassetid://95944880287328",
	["alarm-pause-line-duotone"] = "rbxassetid://111945985857521",
	["alarm-pause-linear"] = "rbxassetid://102350322194875",
	["alarm-pause-outline"] = "rbxassetid://77551818888993",
	["alarm-play-bold"] = "rbxassetid://117542211985752",
	["alarm-play-bold-duotone"] = "rbxassetid://92898941462783",
	["alarm-play-broken"] = "rbxassetid://117119304655102",
	["alarm-play-line-duotone"] = "rbxassetid://130038601944320",
	["alarm-play-linear"] = "rbxassetid://87793588467460",
	["alarm-play-outline"] = "rbxassetid://98062817718138",
	["alarm-remove-bold"] = "rbxassetid://86145891651954",
	["alarm-remove-bold-duotone"] = "rbxassetid://127469625827729",
	["alarm-remove-broken"] = "rbxassetid://91091240046415",
	["alarm-remove-line-duotone"] = "rbxassetid://85974684822741",
	["alarm-remove-linear"] = "rbxassetid://134599954927243",
	["alarm-remove-outline"] = "rbxassetid://103020465413313",
	["alarm-sleep-bold"] = "rbxassetid://83595096742619",
	["alarm-sleep-bold-duotone"] = "rbxassetid://102206808258104",
	["alarm-sleep-broken"] = "rbxassetid://72506942689254",
	["alarm-sleep-line-duotone"] = "rbxassetid://81334527793723",
	["alarm-sleep-linear"] = "rbxassetid://110929871628144",
	["alarm-sleep-outline"] = "rbxassetid://114838805574783",
	["alarm-turn-off-bold"] = "rbxassetid://94898956597322",
	["alarm-turn-off-bold-duotone"] = "rbxassetid://92239633481788",
	["alarm-turn-off-broken"] = "rbxassetid://77641332867357",
	["alarm-turn-off-line-duotone"] = "rbxassetid://109603753951394",
	["alarm-turn-off-linear"] = "rbxassetid://99748166876368",
	["alarm-turn-off-outline"] = "rbxassetid://122517738235571",
	["album-bold"] = "rbxassetid://100080266427156",
	["album-bold-duotone"] = "rbxassetid://106955737142097",
	["album-broken"] = "rbxassetid://107975682806683",
	["album-line-duotone"] = "rbxassetid://115442281290813",
	["album-linear"] = "rbxassetid://75790196563738",
	["album-outline"] = "rbxassetid://129254785257209",
	["align-bottom-bold"] = "rbxassetid://76617820234901",
	["align-bottom-bold-duotone"] = "rbxassetid://86631472202872",
	["align-bottom-broken"] = "rbxassetid://139870541647302",
	["align-bottom-line-duotone"] = "rbxassetid://104495692745454",
	["align-bottom-linear"] = "rbxassetid://110518230644951",
	["align-bottom-outline"] = "rbxassetid://85514006409750",
	["align-horizonta-spacing-bold"] = "rbxassetid://102991878824177",
	["align-horizonta-spacing-bold-duotone"] = "rbxassetid://138211620453713",
	["align-horizonta-spacing-broken"] = "rbxassetid://105429286985220",
	["align-horizonta-spacing-line-duotone"] = "rbxassetid://123713025589708",
	["align-horizonta-spacing-linear"] = "rbxassetid://135389353401754",
	["align-horizonta-spacing-outline"] = "rbxassetid://137549279469045",
	["align-horizontal-center-bold"] = "rbxassetid://104415582756414",
	["align-horizontal-center-bold-duotone"] = "rbxassetid://112902734002209",
	["align-horizontal-center-broken"] = "rbxassetid://139509152419275",
	["align-horizontal-center-line-duotone"] = "rbxassetid://76763726663401",
	["align-horizontal-center-linear"] = "rbxassetid://93503846037670",
	["align-horizontal-center-outline"] = "rbxassetid://129140930316120",
	["align-left-bold"] = "rbxassetid://100463302569744",
	["align-left-bold-duotone"] = "rbxassetid://131317626823850",
	["align-left-broken"] = "rbxassetid://79706275538069",
	["align-left-line-duotone"] = "rbxassetid://99545277478165",
	["align-left-linear"] = "rbxassetid://121871479875358",
	["align-left-outline"] = "rbxassetid://110347641139635",
	["align-right-bold"] = "rbxassetid://117468537936756",
	["align-right-bold-duotone"] = "rbxassetid://102852408979462",
	["align-right-broken"] = "rbxassetid://96352903679209",
	["align-right-line-duotone"] = "rbxassetid://77612082722962",
	["align-right-linear"] = "rbxassetid://81198438029821",
	["align-right-outline"] = "rbxassetid://124304670693815",
	["align-top-bold"] = "rbxassetid://95658281880384",
	["align-top-bold-duotone"] = "rbxassetid://114047137225289",
	["align-top-broken"] = "rbxassetid://123251831567412",
	["align-top-line-duotone"] = "rbxassetid://113519012167025",
	["align-top-linear"] = "rbxassetid://119517879339519",
	["align-top-outline"] = "rbxassetid://119274834032191",
	["align-vertical-center-bold"] = "rbxassetid://92116479462116",
	["align-vertical-center-bold-duotone"] = "rbxassetid://85322926175531",
	["align-vertical-center-broken"] = "rbxassetid://70878993432090",
	["align-vertical-center-line-duotone"] = "rbxassetid://71727191600464",
	["align-vertical-center-linear"] = "rbxassetid://85608488495968",
	["align-vertical-center-outline"] = "rbxassetid://108112942385794",
	["align-vertical-spacing-bold"] = "rbxassetid://92654428361528",
	["align-vertical-spacing-bold-duotone"] = "rbxassetid://121523193972875",
	["align-vertical-spacing-broken"] = "rbxassetid://132751998938817",
	["align-vertical-spacing-line-duotone"] = "rbxassetid://80527763049020",
	["align-vertical-spacing-linear"] = "rbxassetid://123341352015084",
	["align-vertical-spacing-outline"] = "rbxassetid://121037495017348",
	["alt-arrow-down-bold"] = "rbxassetid://92993587446526",
	["alt-arrow-down-bold-duotone"] = "rbxassetid://78915786260720",
	["alt-arrow-down-broken"] = "rbxassetid://133666676975923",
	["alt-arrow-down-line-duotone"] = "rbxassetid://81407047005159",
	["alt-arrow-down-linear"] = "rbxassetid://122671882141370",
	["alt-arrow-down-outline"] = "rbxassetid://108225652984241",
	["alt-arrow-left-bold"] = "rbxassetid://123545657728863",
	["alt-arrow-left-bold-duotone"] = "rbxassetid://135394573574033",
	["alt-arrow-left-broken"] = "rbxassetid://118314548444755",
	["alt-arrow-left-line-duotone"] = "rbxassetid://83743246131452",
	["alt-arrow-left-linear"] = "rbxassetid://87873940356938",
	["alt-arrow-left-outline"] = "rbxassetid://98901772643464",
	["alt-arrow-right-bold"] = "rbxassetid://136791643717191",
	["alt-arrow-right-bold-duotone"] = "rbxassetid://111862849751290",
	["alt-arrow-right-broken"] = "rbxassetid://72642865412108",
	["alt-arrow-right-line-duotone"] = "rbxassetid://92271383473977",
	["alt-arrow-right-linear"] = "rbxassetid://72436148617777",
	["alt-arrow-right-outline"] = "rbxassetid://119781639572794",
	["alt-arrow-up-bold"] = "rbxassetid://133229409654787",
	["alt-arrow-up-bold-duotone"] = "rbxassetid://107361999621420",
	["alt-arrow-up-broken"] = "rbxassetid://120658146779579",
	["alt-arrow-up-line-duotone"] = "rbxassetid://84370614758188",
	["alt-arrow-up-linear"] = "rbxassetid://92754164338163",
	["alt-arrow-up-outline"] = "rbxassetid://126016604376979",
	["archive-bold"] = "rbxassetid://82469497521888",
	["archive-bold-duotone"] = "rbxassetid://97347443389835",
	["archive-broken"] = "rbxassetid://114292788432912",
	["archive-check-bold"] = "rbxassetid://94946977115413",
	["archive-check-bold-duotone"] = "rbxassetid://112720844259961",
	["archive-check-broken"] = "rbxassetid://132755862574041",
	["archive-check-line-duotone"] = "rbxassetid://130609378809501",
	["archive-check-linear"] = "rbxassetid://95542870873119",
	["archive-check-outline"] = "rbxassetid://102214490002038",
	["archive-down-bold"] = "rbxassetid://112130596451932",
	["archive-down-bold-duotone"] = "rbxassetid://84822328219750",
	["archive-down-broken"] = "rbxassetid://123483316318461",
	["archive-down-line-duotone"] = "rbxassetid://104058700495959",
	["archive-down-linear"] = "rbxassetid://130577013180564",
	["archive-down-minimlistic-bold"] = "rbxassetid://94441493899481",
	["archive-down-minimlistic-bold-duotone"] = "rbxassetid://105435714733563",
	["archive-down-minimlistic-broken"] = "rbxassetid://71766074383227",
	["archive-down-minimlistic-line-duotone"] = "rbxassetid://88154100506434",
	["archive-down-minimlistic-linear"] = "rbxassetid://110441425636076",
	["archive-down-minimlistic-outline"] = "rbxassetid://126516492296139",
	["archive-down-outline"] = "rbxassetid://123371571562452",
	["archive-line-duotone"] = "rbxassetid://110135479569886",
	["archive-linear"] = "rbxassetid://85322129552529",
	["archive-minimalistic-bold"] = "rbxassetid://131697260777673",
	["archive-minimalistic-bold-duotone"] = "rbxassetid://100392523691188",
	["archive-minimalistic-broken"] = "rbxassetid://98695433762541",
	["archive-minimalistic-line-duotone"] = "rbxassetid://125703219860399",
	["archive-minimalistic-linear"] = "rbxassetid://123715888555125",
	["archive-minimalistic-outline"] = "rbxassetid://104822386162009",
	["archive-outline"] = "rbxassetid://135496464921266",
	["archive-up-bold"] = "rbxassetid://101963344754794",
	["archive-up-bold-duotone"] = "rbxassetid://72432373697718",
	["archive-up-broken"] = "rbxassetid://121273130973116",
	["archive-up-line-duotone"] = "rbxassetid://70582656047417",
	["archive-up-linear"] = "rbxassetid://116964027893772",
	["archive-up-minimlistic-bold"] = "rbxassetid://105546392045741",
	["archive-up-minimlistic-bold-duotone"] = "rbxassetid://122406306701558",
	["archive-up-minimlistic-broken"] = "rbxassetid://85060382161589",
	["archive-up-minimlistic-line-duotone"] = "rbxassetid://129971923036697",
	["archive-up-minimlistic-linear"] = "rbxassetid://80206738578948",
	["archive-up-minimlistic-outline"] = "rbxassetid://125971457520086",
	["archive-up-outline"] = "rbxassetid://87127132652550",
	["armchair-2-bold"] = "rbxassetid://110137596225198",
	["armchair-2-bold-duotone"] = "rbxassetid://138964690256647",
	["armchair-2-broken"] = "rbxassetid://129924165238708",
	["armchair-2-line-duotone"] = "rbxassetid://87904341991298",
	["armchair-2-linear"] = "rbxassetid://111802626836743",
	["armchair-2-outline"] = "rbxassetid://132259947101780",
	["armchair-bold"] = "rbxassetid://77008061642022",
	["armchair-bold-duotone"] = "rbxassetid://75644749949138",
	["armchair-broken"] = "rbxassetid://71484028354238",
	["armchair-line-duotone"] = "rbxassetid://130618621941099",
	["armchair-linear"] = "rbxassetid://99594787127165",
	["armchair-outline"] = "rbxassetid://116425112550804",
	["arrow-down-bold"] = "rbxassetid://82011741143422",
	["arrow-down-bold-duotone"] = "rbxassetid://82330468833606",
	["arrow-down-broken"] = "rbxassetid://126618986740626",
	["arrow-down-line-duotone"] = "rbxassetid://98193937240565",
	["arrow-down-linear"] = "rbxassetid://109885152383937",
	["arrow-down-outline"] = "rbxassetid://111661707317934",
	["arrow-left-bold"] = "rbxassetid://71060793100374",
	["arrow-left-bold-duotone"] = "rbxassetid://102972344725438",
	["arrow-left-broken"] = "rbxassetid://110593528821654",
	["arrow-left-down-bold"] = "rbxassetid://72071078068087",
	["arrow-left-down-bold-duotone"] = "rbxassetid://70921351478393",
	["arrow-left-down-broken"] = "rbxassetid://128536179322438",
	["arrow-left-down-line-duotone"] = "rbxassetid://75800260546608",
	["arrow-left-down-linear"] = "rbxassetid://88803739666097",
	["arrow-left-down-outline"] = "rbxassetid://100433580032159",
	["arrow-left-line-duotone"] = "rbxassetid://72184857981455",
	["arrow-left-linear"] = "rbxassetid://138799951076455",
	["arrow-left-outline"] = "rbxassetid://85163001398939",
	["arrow-left-up-bold"] = "rbxassetid://87473838921428",
	["arrow-left-up-bold-duotone"] = "rbxassetid://98553191165650",
	["arrow-left-up-broken"] = "rbxassetid://94449778065002",
	["arrow-left-up-line-duotone"] = "rbxassetid://118667792080799",
	["arrow-left-up-linear"] = "rbxassetid://133584619011513",
	["arrow-left-up-outline"] = "rbxassetid://75171736040889",
	["arrow-right-bold"] = "rbxassetid://118048207855996",
	["arrow-right-bold-duotone"] = "rbxassetid://123595061597372",
	["arrow-right-broken"] = "rbxassetid://134281269713938",
	["arrow-right-down-bold"] = "rbxassetid://114167181406052",
	["arrow-right-down-bold-duotone"] = "rbxassetid://111747489941484",
	["arrow-right-down-broken"] = "rbxassetid://71540671883476",
	["arrow-right-down-line-duotone"] = "rbxassetid://134669793613532",
	["arrow-right-down-linear"] = "rbxassetid://74344331776716",
	["arrow-right-down-outline"] = "rbxassetid://114943265228913",
	["arrow-right-line-duotone"] = "rbxassetid://81118997696951",
	["arrow-right-linear"] = "rbxassetid://109308343571802",
	["arrow-right-outline"] = "rbxassetid://110228674780896",
	["arrow-right-up-bold"] = "rbxassetid://99571448751925",
	["arrow-right-up-bold-duotone"] = "rbxassetid://92369482671239",
	["arrow-right-up-broken"] = "rbxassetid://107252876289374",
	["arrow-right-up-line-duotone"] = "rbxassetid://80737501970288",
	["arrow-right-up-linear"] = "rbxassetid://95266927628906",
	["arrow-right-up-outline"] = "rbxassetid://127640791689041",
	["arrow-to-down-left-bold"] = "rbxassetid://124621822043691",
	["arrow-to-down-left-bold-duotone"] = "rbxassetid://109059571838426",
	["arrow-to-down-left-broken"] = "rbxassetid://135625876727944",
	["arrow-to-down-left-line-duotone"] = "rbxassetid://97563447341500",
	["arrow-to-down-left-linear"] = "rbxassetid://118817824239215",
	["arrow-to-down-left-outline"] = "rbxassetid://93600908967420",
	["arrow-to-down-right-bold"] = "rbxassetid://77591094009658",
	["arrow-to-down-right-bold-duotone"] = "rbxassetid://103119674686383",
	["arrow-to-down-right-broken"] = "rbxassetid://136700187853605",
	["arrow-to-down-right-line-duotone"] = "rbxassetid://127846063807744",
	["arrow-to-down-right-linear"] = "rbxassetid://92514111016122",
	["arrow-to-down-right-outline"] = "rbxassetid://97253831188978",
	["arrow-to-top-left-bold"] = "rbxassetid://109577653463461",
	["arrow-to-top-left-bold-duotone"] = "rbxassetid://106040549937989",
	["arrow-to-top-left-broken"] = "rbxassetid://99052863732540",
	["arrow-to-top-left-line-duotone"] = "rbxassetid://132387748659125",
	["arrow-to-top-left-linear"] = "rbxassetid://136417017766166",
	["arrow-to-top-left-outline"] = "rbxassetid://109517025806770",
	["arrow-to-top-right-bold"] = "rbxassetid://90221999473344",
	["arrow-to-top-right-bold-duotone"] = "rbxassetid://109608206110963",
	["arrow-to-top-right-broken"] = "rbxassetid://139967575397450",
	["arrow-to-top-right-line-duotone"] = "rbxassetid://134995271875052",
	["arrow-to-top-right-linear"] = "rbxassetid://101494667438775",
	["arrow-to-top-right-outline"] = "rbxassetid://90890976997351",
	["arrow-up-bold"] = "rbxassetid://137791757637907",
	["arrow-up-bold-duotone"] = "rbxassetid://97358884307688",
	["arrow-up-broken"] = "rbxassetid://138747026212608",
	["arrow-up-line-duotone"] = "rbxassetid://81714470656666",
	["arrow-up-linear"] = "rbxassetid://112410968221209",
	["arrow-up-outline"] = "rbxassetid://78193985056604",
	["asteroid-bold"] = "rbxassetid://75161033390887",
	["asteroid-bold-duotone"] = "rbxassetid://104556164793792",
	["asteroid-broken"] = "rbxassetid://134099850826210",
	["asteroid-line-duotone"] = "rbxassetid://135113063931768",
	["asteroid-linear"] = "rbxassetid://109174432061976",
	["asteroid-outline"] = "rbxassetid://94310554638688",
	["atom-bold"] = "rbxassetid://92952105276942",
	["atom-bold-duotone"] = "rbxassetid://83564958719017",
	["atom-broken"] = "rbxassetid://80472529649975",
	["atom-line-duotone"] = "rbxassetid://110783287273667",
	["atom-linear"] = "rbxassetid://135098576704487",
	["atom-outline"] = "rbxassetid://78928958190575",
	["augmented-reality-bold"] = "rbxassetid://83574041700058",
	["augmented-reality-bold-duotone"] = "rbxassetid://99144573673763",
	["augmented-reality-broken"] = "rbxassetid://113131360731987",
	["augmented-reality-line-duotone"] = "rbxassetid://126235558643122",
	["augmented-reality-linear"] = "rbxassetid://77025931663878",
	["augmented-reality-outline"] = "rbxassetid://70939878426487",
	["backpack-bold"] = "rbxassetid://127779415041047",
	["backpack-bold-duotone"] = "rbxassetid://137870848739457",
	["backpack-broken"] = "rbxassetid://73468412080363",
	["backpack-line-duotone"] = "rbxassetid://108968187652435",
	["backpack-linear"] = "rbxassetid://130279204765098",
	["backpack-outline"] = "rbxassetid://91118646524226",
	["backspace-bold"] = "rbxassetid://137524521645806",
	["backspace-bold-duotone"] = "rbxassetid://89598956303495",
	["backspace-broken"] = "rbxassetid://115011492734506",
	["backspace-line-duotone"] = "rbxassetid://135131295831194",
	["backspace-linear"] = "rbxassetid://94604268497069",
	["backspace-outline"] = "rbxassetid://79591711559035",
	["bacteria-bold"] = "rbxassetid://111802270049171",
	["bacteria-bold-duotone"] = "rbxassetid://94527694776103",
	["bacteria-broken"] = "rbxassetid://120353435940397",
	["bacteria-line-duotone"] = "rbxassetid://117514113724434",
	["bacteria-linear"] = "rbxassetid://124898014456019",
	["bacteria-outline"] = "rbxassetid://115728511489185",
	["bag-2-bold"] = "rbxassetid://134283957232104",
	["bag-2-bold-duotone"] = "rbxassetid://89273347214646",
	["bag-2-broken"] = "rbxassetid://132538910204564",
	["bag-2-line-duotone"] = "rbxassetid://102646882612430",
	["bag-2-linear"] = "rbxassetid://105823161613653",
	["bag-2-outline"] = "rbxassetid://118527609018284",
	["bag-3-bold"] = "rbxassetid://133056900985022",
	["bag-3-bold-duotone"] = "rbxassetid://137301522953064",
	["bag-3-broken"] = "rbxassetid://129642086789863",
	["bag-3-line-duotone"] = "rbxassetid://121075836244792",
	["bag-3-linear"] = "rbxassetid://73317349543774",
	["bag-3-outline"] = "rbxassetid://115947113316642",
	["bag-4-bold"] = "rbxassetid://99683328329836",
	["bag-4-bold-duotone"] = "rbxassetid://78618949890503",
	["bag-4-broken"] = "rbxassetid://77754029984317",
	["bag-4-line-duotone"] = "rbxassetid://90388883168896",
	["bag-4-linear"] = "rbxassetid://106721055687943",
	["bag-4-outline"] = "rbxassetid://96912732449395",
	["bag-5-bold"] = "rbxassetid://80797096909615",
	["bag-5-bold-duotone"] = "rbxassetid://125572542903516",
	["bag-5-broken"] = "rbxassetid://103643007734343",
	["bag-5-line-duotone"] = "rbxassetid://78198504796278",
	["bag-5-linear"] = "rbxassetid://75531389806165",
	["bag-5-outline"] = "rbxassetid://117496279992156",
	["bag-bold"] = "rbxassetid://81962890075637",
	["bag-bold-duotone"] = "rbxassetid://83922964128690",
	["bag-broken"] = "rbxassetid://127515892877036",
	["bag-check-bold"] = "rbxassetid://71078298136993",
	["bag-check-bold-duotone"] = "rbxassetid://80012717824733",
	["bag-check-broken"] = "rbxassetid://127848598744331",
	["bag-check-line-duotone"] = "rbxassetid://82341372086957",
	["bag-check-linear"] = "rbxassetid://117379295893119",
	["bag-check-outline"] = "rbxassetid://109274740945233",
	["bag-cross-bold"] = "rbxassetid://77291805451487",
	["bag-cross-bold-duotone"] = "rbxassetid://118580150286767",
	["bag-cross-broken"] = "rbxassetid://128414637543424",
	["bag-cross-line-duotone"] = "rbxassetid://98243589662691",
	["bag-cross-linear"] = "rbxassetid://105671595725356",
	["bag-cross-outline"] = "rbxassetid://125825069111085",
	["bag-heart-bold"] = "rbxassetid://125637933423553",
	["bag-heart-bold-duotone"] = "rbxassetid://79671689049996",
	["bag-heart-broken"] = "rbxassetid://121014523909743",
	["bag-heart-line-duotone"] = "rbxassetid://119923857926685",
	["bag-heart-linear"] = "rbxassetid://140363844445900",
	["bag-heart-outline"] = "rbxassetid://83802621482469",
	["bag-line-duotone"] = "rbxassetid://128516972764697",
	["bag-linear"] = "rbxassetid://101706051496873",
	["bag-music-2-bold"] = "rbxassetid://99963230743842",
	["bag-music-2-bold-duotone"] = "rbxassetid://90419480526487",
	["bag-music-2-broken"] = "rbxassetid://121116995529600",
	["bag-music-2-line-duotone"] = "rbxassetid://120992920260062",
	["bag-music-2-linear"] = "rbxassetid://100460888534185",
	["bag-music-2-outline"] = "rbxassetid://137386044540540",
	["bag-music-bold"] = "rbxassetid://96382736667853",
	["bag-music-bold-duotone"] = "rbxassetid://73528272980749",
	["bag-music-broken"] = "rbxassetid://82870498441075",
	["bag-music-line-duotone"] = "rbxassetid://106526723338218",
	["bag-music-linear"] = "rbxassetid://85695444561346",
	["bag-music-outline"] = "rbxassetid://118041608861581",
	["bag-outline"] = "rbxassetid://124895255224274",
	["bag-smile-bold"] = "rbxassetid://109018139365567",
	["bag-smile-bold-duotone"] = "rbxassetid://100484450748235",
	["bag-smile-broken"] = "rbxassetid://105475418280401",
	["bag-smile-line-duotone"] = "rbxassetid://131687283896896",
	["bag-smile-linear"] = "rbxassetid://137912493516406",
	["bag-smile-outline"] = "rbxassetid://117547142121093",
	["balloon-bold"] = "rbxassetid://132517895089288",
	["balloon-bold-duotone"] = "rbxassetid://87619300414776",
	["balloon-broken"] = "rbxassetid://85454722882266",
	["balloon-line-duotone"] = "rbxassetid://90935312077123",
	["balloon-linear"] = "rbxassetid://79651353233661",
	["balloon-outline"] = "rbxassetid://74552812005368",
	["balls-bold"] = "rbxassetid://128007708227558",
	["balls-bold-duotone"] = "rbxassetid://87960353380713",
	["balls-broken"] = "rbxassetid://104857664579917",
	["balls-line-duotone"] = "rbxassetid://81184488334433",
	["balls-linear"] = "rbxassetid://138019467203881",
	["balls-outline"] = "rbxassetid://115631063075545",
	["banknote-2-bold"] = "rbxassetid://133956687343423",
	["banknote-2-bold-duotone"] = "rbxassetid://125014433548317",
	["banknote-2-broken"] = "rbxassetid://96610943905055",
	["banknote-2-line-duotone"] = "rbxassetid://88013162690406",
	["banknote-2-linear"] = "rbxassetid://134857627939186",
	["banknote-2-outline"] = "rbxassetid://82506341499186",
	["banknote-bold"] = "rbxassetid://96952241297285",
	["banknote-bold-duotone"] = "rbxassetid://90757798901459",
	["banknote-broken"] = "rbxassetid://78924364867154",
	["banknote-line-duotone"] = "rbxassetid://116392071827379",
	["banknote-linear"] = "rbxassetid://132834487038453",
	["banknote-outline"] = "rbxassetid://110488309769290",
	["bar-chair-bold"] = "rbxassetid://76250742715772",
	["bar-chair-bold-duotone"] = "rbxassetid://135166438553310",
	["bar-chair-broken"] = "rbxassetid://123972911804789",
	["bar-chair-line-duotone"] = "rbxassetid://95746700071489",
	["bar-chair-linear"] = "rbxassetid://118745125681159",
	["bar-chair-outline"] = "rbxassetid://86658681139719",
	["basketball-bold"] = "rbxassetid://94041625460179",
	["basketball-bold-duotone"] = "rbxassetid://136745090680448",
	["basketball-broken"] = "rbxassetid://106582690371028",
	["basketball-line-duotone"] = "rbxassetid://84143711892810",
	["basketball-linear"] = "rbxassetid://71989319930025",
	["basketball-outline"] = "rbxassetid://93562807036777",
	["bath-bold"] = "rbxassetid://102699788783597",
	["bath-bold-duotone"] = "rbxassetid://101205763281037",
	["bath-broken"] = "rbxassetid://136898014650324",
	["bath-line-duotone"] = "rbxassetid://97020172460235",
	["bath-linear"] = "rbxassetid://128956278534175",
	["bath-outline"] = "rbxassetid://98692987261507",
	["battery-charge-bold"] = "rbxassetid://100475543714865",
	["battery-charge-bold-duotone"] = "rbxassetid://73616965648032",
	["battery-charge-broken"] = "rbxassetid://118326935886205",
	["battery-charge-line-duotone"] = "rbxassetid://140268716755703",
	["battery-charge-linear"] = "rbxassetid://70510223968140",
	["battery-charge-minimalistic-bold"] = "rbxassetid://74262418671062",
	["battery-charge-minimalistic-bold-duotone"] = "rbxassetid://112793928283776",
	["battery-charge-minimalistic-broken"] = "rbxassetid://125348004354783",
	["battery-charge-minimalistic-line-duotone"] = "rbxassetid://139495862860304",
	["battery-charge-minimalistic-linear"] = "rbxassetid://140189174642589",
	["battery-charge-minimalistic-outline"] = "rbxassetid://117933891618281",
	["battery-charge-outline"] = "rbxassetid://70752713311104",
	["battery-full-bold"] = "rbxassetid://133703018655079",
	["battery-full-bold-duotone"] = "rbxassetid://120892847698130",
	["battery-full-broken"] = "rbxassetid://88470968352621",
	["battery-full-line-duotone"] = "rbxassetid://94394984362282",
	["battery-full-linear"] = "rbxassetid://107891957032365",
	["battery-full-minimalistic-bold"] = "rbxassetid://138913001687451",
	["battery-full-minimalistic-bold-duotone"] = "rbxassetid://106409637920548",
	["battery-full-minimalistic-broken"] = "rbxassetid://102398634701801",
	["battery-full-minimalistic-line-duotone"] = "rbxassetid://120266021818837",
	["battery-full-minimalistic-linear"] = "rbxassetid://114619966373761",
	["battery-full-minimalistic-outline"] = "rbxassetid://112072092740988",
	["battery-full-outline"] = "rbxassetid://137583317597388",
	["battery-half-bold"] = "rbxassetid://126213872489127",
	["battery-half-bold-duotone"] = "rbxassetid://94874022986875",
	["battery-half-broken"] = "rbxassetid://85055852292725",
	["battery-half-line-duotone"] = "rbxassetid://95853223301982",
	["battery-half-linear"] = "rbxassetid://81822938661761",
	["battery-half-minimalistic-bold"] = "rbxassetid://126835244306746",
	["battery-half-minimalistic-bold-duotone"] = "rbxassetid://117009541928430",
	["battery-half-minimalistic-broken"] = "rbxassetid://100651366100863",
	["battery-half-minimalistic-line-duotone"] = "rbxassetid://87346814822516",
	["battery-half-minimalistic-linear"] = "rbxassetid://113701405885151",
	["battery-half-minimalistic-outline"] = "rbxassetid://84945659520479",
	["battery-half-outline"] = "rbxassetid://129029174739446",
	["battery-low-bold"] = "rbxassetid://122579327992440",
	["battery-low-bold-duotone"] = "rbxassetid://89782023720808",
	["battery-low-broken"] = "rbxassetid://97330184295154",
	["battery-low-line-duotone"] = "rbxassetid://134088588031718",
	["battery-low-linear"] = "rbxassetid://112262699665664",
	["battery-low-minimalistic-bold"] = "rbxassetid://91812294716743",
	["battery-low-minimalistic-bold-duotone"] = "rbxassetid://98150805366984",
	["battery-low-minimalistic-broken"] = "rbxassetid://88992242326964",
	["battery-low-minimalistic-line-duotone"] = "rbxassetid://124797931689039",
	["battery-low-minimalistic-linear"] = "rbxassetid://139819726459629",
	["battery-low-minimalistic-outline"] = "rbxassetid://130110914026521",
	["battery-low-outline"] = "rbxassetid://92386841665155",
	["bed-bold"] = "rbxassetid://85039430100012",
	["bed-bold-duotone"] = "rbxassetid://137605656341329",
	["bed-broken"] = "rbxassetid://91581009266126",
	["bed-line-duotone"] = "rbxassetid://123628349050799",
	["bed-linear"] = "rbxassetid://117974109799034",
	["bed-outline"] = "rbxassetid://80682447720261",
	["bedside-table-2-bold"] = "rbxassetid://127357060463539",
	["bedside-table-2-bold-duotone"] = "rbxassetid://98812825868546",
	["bedside-table-2-broken"] = "rbxassetid://109237789733416",
	["bedside-table-2-line-duotone"] = "rbxassetid://83510921252329",
	["bedside-table-2-linear"] = "rbxassetid://117408918449637",
	["bedside-table-2-outline"] = "rbxassetid://94656900046476",
	["bedside-table-3-bold"] = "rbxassetid://126668983712393",
	["bedside-table-3-bold-duotone"] = "rbxassetid://97522381170648",
	["bedside-table-3-broken"] = "rbxassetid://89694002042408",
	["bedside-table-3-line-duotone"] = "rbxassetid://121142688240411",
	["bedside-table-3-linear"] = "rbxassetid://104548877817634",
	["bedside-table-3-outline"] = "rbxassetid://128667169708904",
	["bedside-table-4-bold"] = "rbxassetid://94361782916680",
	["bedside-table-4-bold-duotone"] = "rbxassetid://122049772793266",
	["bedside-table-4-broken"] = "rbxassetid://82542384843358",
	["bedside-table-4-line-duotone"] = "rbxassetid://95647255833365",
	["bedside-table-4-linear"] = "rbxassetid://79942275317314",
	["bedside-table-4-outline"] = "rbxassetid://117385173502779",
	["bedside-table-bold"] = "rbxassetid://127339575908485",
	["bedside-table-bold-duotone"] = "rbxassetid://93446590227474",
	["bedside-table-broken"] = "rbxassetid://97050029456663",
	["bedside-table-line-duotone"] = "rbxassetid://114301249356245",
	["bedside-table-linear"] = "rbxassetid://104385910638217",
	["bedside-table-outline"] = "rbxassetid://105814146261392",
	["bell-bing-bold"] = "rbxassetid://90010061712906",
	["bell-bing-bold-duotone"] = "rbxassetid://124457946480746",
	["bell-bing-broken"] = "rbxassetid://139336202558021",
	["bell-bing-line-duotone"] = "rbxassetid://72208643189558",
	["bell-bing-linear"] = "rbxassetid://79040173024462",
	["bell-bing-outline"] = "rbxassetid://126869323392855",
	["bell-bold"] = "rbxassetid://117594985029884",
	["bell-bold-duotone"] = "rbxassetid://132709815539553",
	["bell-broken"] = "rbxassetid://85753435911563",
	["bell-line-duotone"] = "rbxassetid://81124596224155",
	["bell-linear"] = "rbxassetid://92764160980131",
	["bell-off-bold"] = "rbxassetid://128085899497128",
	["bell-off-bold-duotone"] = "rbxassetid://90970953255998",
	["bell-off-broken"] = "rbxassetid://121944548564126",
	["bell-off-line-duotone"] = "rbxassetid://96244735722818",
	["bell-off-linear"] = "rbxassetid://81039428111943",
	["bell-off-outline"] = "rbxassetid://89131799945351",
	["bell-outline"] = "rbxassetid://81679114644003",
	["benzene-ring-bold"] = "rbxassetid://117176915495847",
	["benzene-ring-bold-duotone"] = "rbxassetid://105068935202557",
	["benzene-ring-broken"] = "rbxassetid://77341335076288",
	["benzene-ring-line-duotone"] = "rbxassetid://119274434353891",
	["benzene-ring-linear"] = "rbxassetid://73244621085408",
	["benzene-ring-outline"] = "rbxassetid://135108378010626",
	["bicycling-bold"] = "rbxassetid://133428474201868",
	["bicycling-bold-duotone"] = "rbxassetid://116844104731226",
	["bicycling-broken"] = "rbxassetid://103186204480781",
	["bicycling-line-duotone"] = "rbxassetid://80683987697422",
	["bicycling-linear"] = "rbxassetid://91810175350093",
	["bicycling-outline"] = "rbxassetid://72896327530519",
	["bicycling-round-bold"] = "rbxassetid://121968658208119",
	["bicycling-round-bold-duotone"] = "rbxassetid://104222384537086",
	["bicycling-round-broken"] = "rbxassetid://77990627242416",
	["bicycling-round-line-duotone"] = "rbxassetid://81383915195698",
	["bicycling-round-linear"] = "rbxassetid://111307216758641",
	["bicycling-round-outline"] = "rbxassetid://134614605846803",
	["bill-bold"] = "rbxassetid://79076541631110",
	["bill-bold-1"] = "rbxassetid://101169583402465",
	["bill-bold-duotone"] = "rbxassetid://79593138586529",
	["bill-bold-duotone-1"] = "rbxassetid://135132618806756",
	["bill-broken"] = "rbxassetid://137666521390770",
	["bill-broken-1"] = "rbxassetid://106564315915411",
	["bill-check-bold"] = "rbxassetid://81102381230426",
	["bill-check-bold-duotone"] = "rbxassetid://114305556316490",
	["bill-check-broken"] = "rbxassetid://105679315783541",
	["bill-check-line-duotone"] = "rbxassetid://117945996837111",
	["bill-check-linear"] = "rbxassetid://88448497113578",
	["bill-check-outline"] = "rbxassetid://110861126200312",
	["bill-cross-bold"] = "rbxassetid://103021661260960",
	["bill-cross-bold-duotone"] = "rbxassetid://97292427213953",
	["bill-cross-broken"] = "rbxassetid://93533769386954",
	["bill-cross-line-duotone"] = "rbxassetid://101012975749971",
	["bill-cross-linear"] = "rbxassetid://93050054452154",
	["bill-cross-outline"] = "rbxassetid://103026687987051",
	["bill-line-duotone"] = "rbxassetid://122884925854503",
	["bill-line-duotone-1"] = "rbxassetid://106632553985664",
	["bill-linear"] = "rbxassetid://131577041668337",
	["bill-linear-1"] = "rbxassetid://140540263436220",
	["bill-list-bold"] = "rbxassetid://109843453218379",
	["bill-list-bold-duotone"] = "rbxassetid://105170601442117",
	["bill-list-broken"] = "rbxassetid://91522580248905",
	["bill-list-line-duotone"] = "rbxassetid://90158793180387",
	["bill-list-linear"] = "rbxassetid://136244645560765",
	["bill-list-outline"] = "rbxassetid://116439919076572",
	["bill-outline"] = "rbxassetid://138168395912254",
	["bill-outline-1"] = "rbxassetid://138963527965706",
	["black-hole-2-bold"] = "rbxassetid://140195028508640",
	["black-hole-2-bold-duotone"] = "rbxassetid://97665167842627",
	["black-hole-2-broken"] = "rbxassetid://135690631562349",
	["black-hole-2-line-duotone"] = "rbxassetid://105842421072985",
	["black-hole-2-linear"] = "rbxassetid://109506547750135",
	["black-hole-2-outline"] = "rbxassetid://75800391067194",
	["black-hole-3-bold"] = "rbxassetid://132428630870964",
	["black-hole-3-bold-duotone"] = "rbxassetid://75800512206564",
	["black-hole-3-broken"] = "rbxassetid://110458259993073",
	["black-hole-3-line-duotone"] = "rbxassetid://106069284028662",
	["black-hole-3-linear"] = "rbxassetid://129769023623419",
	["black-hole-3-outline"] = "rbxassetid://105415767167004",
	["black-hole-bold"] = "rbxassetid://133351596269875",
	["black-hole-bold-duotone"] = "rbxassetid://80256500232753",
	["black-hole-broken"] = "rbxassetid://89069664432516",
	["black-hole-line-duotone"] = "rbxassetid://71148365491903",
	["black-hole-linear"] = "rbxassetid://121162417676813",
	["black-hole-outline"] = "rbxassetid://90800675290437",
	["bluetooth-bold"] = "rbxassetid://103766614486088",
	["bluetooth-bold-duotone"] = "rbxassetid://104412312465703",
	["bluetooth-broken"] = "rbxassetid://112417348676906",
	["bluetooth-circle-bold"] = "rbxassetid://125016688396454",
	["bluetooth-circle-bold-duotone"] = "rbxassetid://121428691968536",
	["bluetooth-circle-broken"] = "rbxassetid://116660640197146",
	["bluetooth-circle-line-duotone"] = "rbxassetid://91909885283301",
	["bluetooth-circle-linear"] = "rbxassetid://133364241845343",
	["bluetooth-circle-outline"] = "rbxassetid://103025598915180",
	["bluetooth-line-duotone"] = "rbxassetid://122563991123326",
	["bluetooth-linear"] = "rbxassetid://111638261148116",
	["bluetooth-outline"] = "rbxassetid://78308564324514",
	["bluetooth-square-bold"] = "rbxassetid://101941261809797",
	["bluetooth-square-bold-duotone"] = "rbxassetid://132927800437606",
	["bluetooth-square-broken"] = "rbxassetid://128966868275371",
	["bluetooth-square-line-duotone"] = "rbxassetid://79925113696449",
	["bluetooth-square-linear"] = "rbxassetid://75358408080709",
	["bluetooth-square-outline"] = "rbxassetid://89912966131895",
	["bluetooth-wave-bold"] = "rbxassetid://110539809989493",
	["bluetooth-wave-bold-duotone"] = "rbxassetid://83025480460939",
	["bluetooth-wave-broken"] = "rbxassetid://120861853414730",
	["bluetooth-wave-line-duotone"] = "rbxassetid://70519922730791",
	["bluetooth-wave-linear"] = "rbxassetid://123374106928696",
	["bluetooth-wave-outline"] = "rbxassetid://103617821008197",
	["body-bold"] = "rbxassetid://80297758353971",
	["body-bold-duotone"] = "rbxassetid://140274929427540",
	["body-broken"] = "rbxassetid://82728680216916",
	["body-line-duotone"] = "rbxassetid://132202992100588",
	["body-linear"] = "rbxassetid://131908717410288",
	["body-outline"] = "rbxassetid://93732323090352",
	["body-shape-bold"] = "rbxassetid://138870821023962",
	["body-shape-bold-duotone"] = "rbxassetid://80832839364864",
	["body-shape-broken"] = "rbxassetid://127784409587596",
	["body-shape-line-duotone"] = "rbxassetid://89542123993295",
	["body-shape-linear"] = "rbxassetid://109130863566169",
	["body-shape-minimalistic-bold"] = "rbxassetid://111590870437298",
	["body-shape-minimalistic-bold-duotone"] = "rbxassetid://84625173002872",
	["body-shape-minimalistic-broken"] = "rbxassetid://98972950829208",
	["body-shape-minimalistic-line-duotone"] = "rbxassetid://93448786155020",
	["body-shape-minimalistic-linear"] = "rbxassetid://131638187687719",
	["body-shape-minimalistic-outline"] = "rbxassetid://135868791732590",
	["body-shape-outline"] = "rbxassetid://130090514515264",
	["bolt-bold"] = "rbxassetid://130006650864115",
	["bolt-bold-duotone"] = "rbxassetid://112773609207487",
	["bolt-broken"] = "rbxassetid://133777606155506",
	["bolt-circle-bold"] = "rbxassetid://111887894232172",
	["bolt-circle-bold-duotone"] = "rbxassetid://71936899267190",
	["bolt-circle-broken"] = "rbxassetid://78531213054971",
	["bolt-circle-line-duotone"] = "rbxassetid://117443467508477",
	["bolt-circle-linear"] = "rbxassetid://134044476273117",
	["bolt-circle-outline"] = "rbxassetid://104346103879078",
	["bolt-line-duotone"] = "rbxassetid://85268714461139",
	["bolt-linear"] = "rbxassetid://129263101178298",
	["bolt-outline"] = "rbxassetid://107721266403604",
	["bomb-bold"] = "rbxassetid://86345767436552",
	["bomb-bold-duotone"] = "rbxassetid://80932587535052",
	["bomb-broken"] = "rbxassetid://132971809516633",
	["bomb-emoji-bold"] = "rbxassetid://96091532250136",
	["bomb-emoji-bold-duotone"] = "rbxassetid://110902611787576",
	["bomb-emoji-broken"] = "rbxassetid://119558943662306",
	["bomb-emoji-line-duotone"] = "rbxassetid://101997033219299",
	["bomb-emoji-linear"] = "rbxassetid://103473657902877",
	["bomb-emoji-outline"] = "rbxassetid://108957880856004",
	["bomb-line-duotone"] = "rbxassetid://125578749862015",
	["bomb-linear"] = "rbxassetid://128621601192663",
	["bomb-minimalistic-bold"] = "rbxassetid://93289292369709",
	["bomb-minimalistic-bold-duotone"] = "rbxassetid://110808562421605",
	["bomb-minimalistic-broken"] = "rbxassetid://133730538982738",
	["bomb-minimalistic-line-duotone"] = "rbxassetid://133171029213292",
	["bomb-minimalistic-linear"] = "rbxassetid://135333613767179",
	["bomb-minimalistic-outline"] = "rbxassetid://108326863712989",
	["bomb-outline"] = "rbxassetid://103270696032879",
	["bone-bold"] = "rbxassetid://92810326208125",
	["bone-bold-duotone"] = "rbxassetid://139241856877226",
	["bone-broken"] = "rbxassetid://120480750583100",
	["bone-broken-bold"] = "rbxassetid://129868656651421",
	["bone-broken-bold-duotone"] = "rbxassetid://98301298527662",
	["bone-broken-broken"] = "rbxassetid://103343052602583",
	["bone-broken-line-duotone"] = "rbxassetid://106773336809029",
	["bone-broken-linear"] = "rbxassetid://129670887571621",
	["bone-broken-outline"] = "rbxassetid://113045314908706",
	["bone-crack-bold"] = "rbxassetid://103639382721615",
	["bone-crack-bold-duotone"] = "rbxassetid://93826507589491",
	["bone-crack-broken"] = "rbxassetid://129106123437805",
	["bone-crack-line-duotone"] = "rbxassetid://106678121887053",
	["bone-crack-linear"] = "rbxassetid://117912934196693",
	["bone-crack-outline"] = "rbxassetid://105994627989224",
	["bone-line-duotone"] = "rbxassetid://136066203387837",
	["bone-linear"] = "rbxassetid://135319165893364",
	["bone-outline"] = "rbxassetid://122617215991009",
	["bones-bold"] = "rbxassetid://89953822100418",
	["bones-bold-duotone"] = "rbxassetid://70495849534195",
	["bones-broken"] = "rbxassetid://127806651608447",
	["bones-line-duotone"] = "rbxassetid://99540965230248",
	["bones-linear"] = "rbxassetid://92243799426617",
	["bones-outline"] = "rbxassetid://133604225785206",
	["bonfire-bold"] = "rbxassetid://93575834873850",
	["bonfire-bold-duotone"] = "rbxassetid://76707510980727",
	["bonfire-broken"] = "rbxassetid://133248426054626",
	["bonfire-line-duotone"] = "rbxassetid://126476547385742",
	["bonfire-linear"] = "rbxassetid://84430047519955",
	["bonfire-outline"] = "rbxassetid://106358299802964",
	["book-2-bold"] = "rbxassetid://140202546444576",
	["book-2-bold-duotone"] = "rbxassetid://76545958374646",
	["book-2-broken"] = "rbxassetid://124313313131321",
	["book-2-line-duotone"] = "rbxassetid://74272149649579",
	["book-2-linear"] = "rbxassetid://85907609674681",
	["book-2-outline"] = "rbxassetid://118488457915277",
	["book-bold"] = "rbxassetid://100641675079195",
	["book-bold-duotone"] = "rbxassetid://81446287370129",
	["book-bookmark-bold"] = "rbxassetid://130784090293380",
	["book-bookmark-bold-duotone"] = "rbxassetid://99695427522663",
	["book-bookmark-broken"] = "rbxassetid://131800398716621",
	["book-bookmark-line-duotone"] = "rbxassetid://125247295978102",
	["book-bookmark-linear"] = "rbxassetid://80336946503616",
	["book-bookmark-minimalistic-bold"] = "rbxassetid://134583418904074",
	["book-bookmark-minimalistic-bold-duotone"] = "rbxassetid://81806514195195",
	["book-bookmark-minimalistic-broken"] = "rbxassetid://103550312316916",
	["book-bookmark-minimalistic-line-duotone"] = "rbxassetid://74572363907218",
	["book-bookmark-minimalistic-linear"] = "rbxassetid://127016317926289",
	["book-bookmark-minimalistic-outline"] = "rbxassetid://102952993198024",
	["book-bookmark-outline"] = "rbxassetid://83033403440861",
	["book-broken"] = "rbxassetid://133331080367686",
	["book-line-duotone"] = "rbxassetid://114125414960712",
	["book-linear"] = "rbxassetid://82601637739895",
	["book-minimalistic-bold"] = "rbxassetid://105656509929709",
	["book-minimalistic-bold-duotone"] = "rbxassetid://85396139708832",
	["book-minimalistic-broken"] = "rbxassetid://108294831370745",
	["book-minimalistic-line-duotone"] = "rbxassetid://98250147725247",
	["book-minimalistic-linear"] = "rbxassetid://71210415759786",
	["book-minimalistic-outline"] = "rbxassetid://118424475672432",
	["book-outline"] = "rbxassetid://104314478209209",
	["bookmark-bold"] = "rbxassetid://119882071213128",
	["bookmark-bold-duotone"] = "rbxassetid://79029964182553",
	["bookmark-broken"] = "rbxassetid://116060044085855",
	["bookmark-circle-bold"] = "rbxassetid://108669469214788",
	["bookmark-circle-bold-duotone"] = "rbxassetid://109888344004263",
	["bookmark-circle-broken"] = "rbxassetid://85801419819014",
	["bookmark-circle-line-duotone"] = "rbxassetid://130686254771739",
	["bookmark-circle-linear"] = "rbxassetid://112724781815490",
	["bookmark-circle-outline"] = "rbxassetid://90569973120340",
	["bookmark-line-duotone"] = "rbxassetid://93875452096028",
	["bookmark-linear"] = "rbxassetid://83718779207220",
	["bookmark-opened-bold"] = "rbxassetid://119932665743988",
	["bookmark-opened-bold-duotone"] = "rbxassetid://135883814815115",
	["bookmark-opened-broken"] = "rbxassetid://133166031566394",
	["bookmark-opened-line-duotone"] = "rbxassetid://129036912021958",
	["bookmark-opened-linear"] = "rbxassetid://117303462446669",
	["bookmark-opened-outline"] = "rbxassetid://96733904904698",
	["bookmark-outline"] = "rbxassetid://110543288975279",
	["bookmark-square-bold"] = "rbxassetid://129536097403292",
	["bookmark-square-bold-duotone"] = "rbxassetid://82143899570121",
	["bookmark-square-broken"] = "rbxassetid://71872943150145",
	["bookmark-square-line-duotone"] = "rbxassetid://99198103176737",
	["bookmark-square-linear"] = "rbxassetid://109580948010535",
	["bookmark-square-minimalistic-bold"] = "rbxassetid://77336520808134",
	["bookmark-square-minimalistic-bold-duotone"] = "rbxassetid://98690609013767",
	["bookmark-square-minimalistic-broken"] = "rbxassetid://122865342900844",
	["bookmark-square-minimalistic-line-duotone"] = "rbxassetid://114739816244605",
	["bookmark-square-minimalistic-linear"] = "rbxassetid://127828568965246",
	["bookmark-square-minimalistic-outline"] = "rbxassetid://100067721610855",
	["bookmark-square-outline"] = "rbxassetid://79642694375235",
	["boombox-bold"] = "rbxassetid://123719435207308",
	["boombox-bold-duotone"] = "rbxassetid://123682137389507",
	["boombox-broken"] = "rbxassetid://82657745265325",
	["boombox-line-duotone"] = "rbxassetid://100052268989168",
	["boombox-linear"] = "rbxassetid://94738449999083",
	["boombox-outline"] = "rbxassetid://80846085527146",
	["bottle-bold"] = "rbxassetid://118436758949093",
	["bottle-bold-duotone"] = "rbxassetid://79092852169290",
	["bottle-broken"] = "rbxassetid://100211989981473",
	["bottle-line-duotone"] = "rbxassetid://72595845327011",
	["bottle-linear"] = "rbxassetid://107412078245942",
	["bottle-outline"] = "rbxassetid://91697775741834",
	["bowling-bold"] = "rbxassetid://80900773762567",
	["bowling-bold-duotone"] = "rbxassetid://134030425270371",
	["bowling-broken"] = "rbxassetid://74668201626157",
	["bowling-line-duotone"] = "rbxassetid://95330826166062",
	["bowling-linear"] = "rbxassetid://95664229282491",
	["bowling-outline"] = "rbxassetid://127048947738925",
	["box-bold"] = "rbxassetid://129773998837019",
	["box-bold-duotone"] = "rbxassetid://119619582427487",
	["box-broken"] = "rbxassetid://101780647157250",
	["box-line-duotone"] = "rbxassetid://140660359825129",
	["box-linear"] = "rbxassetid://94031163680437",
	["box-minimalistic-bold"] = "rbxassetid://84411265569462",
	["box-minimalistic-bold-duotone"] = "rbxassetid://121278199501784",
	["box-minimalistic-broken"] = "rbxassetid://78116032388317",
	["box-minimalistic-line-duotone"] = "rbxassetid://120589870945111",
	["box-minimalistic-linear"] = "rbxassetid://120471991203058",
	["box-minimalistic-outline"] = "rbxassetid://114317047455061",
	["box-outline"] = "rbxassetid://112837143947035",
	["branching-paths-down-bold"] = "rbxassetid://130172472185466",
	["branching-paths-down-bold-duotone"] = "rbxassetid://74640258090714",
	["branching-paths-down-broken"] = "rbxassetid://133554330181806",
	["branching-paths-down-line-duotone"] = "rbxassetid://128191481853616",
	["branching-paths-down-linear"] = "rbxassetid://119013780010068",
	["branching-paths-down-outline"] = "rbxassetid://138656587420690",
	["branching-paths-up-bold"] = "rbxassetid://73936780747200",
	["branching-paths-up-bold-duotone"] = "rbxassetid://133309860134948",
	["branching-paths-up-broken"] = "rbxassetid://83970582278083",
	["branching-paths-up-line-duotone"] = "rbxassetid://120135966539174",
	["branching-paths-up-linear"] = "rbxassetid://115080801807455",
	["branching-paths-up-outline"] = "rbxassetid://84698267332612",
	["broom-bold"] = "rbxassetid://117933907616580",
	["broom-bold-duotone"] = "rbxassetid://95102969843995",
	["broom-broken"] = "rbxassetid://77073757161288",
	["broom-line-duotone"] = "rbxassetid://124002763678815",
	["broom-linear"] = "rbxassetid://138264998339831",
	["broom-outline"] = "rbxassetid://128119115521532",
	["bug-bold"] = "rbxassetid://72884019555988",
	["bug-bold-duotone"] = "rbxassetid://73648503212273",
	["bug-broken"] = "rbxassetid://129027141790448",
	["bug-line-duotone"] = "rbxassetid://104416746580282",
	["bug-linear"] = "rbxassetid://71092918964995",
	["bug-minimalistic-bold"] = "rbxassetid://127907192871672",
	["bug-minimalistic-bold-duotone"] = "rbxassetid://78741227187558",
	["bug-minimalistic-broken"] = "rbxassetid://102566369979702",
	["bug-minimalistic-line-duotone"] = "rbxassetid://93290655536147",
	["bug-minimalistic-linear"] = "rbxassetid://140694835122634",
	["bug-minimalistic-outline"] = "rbxassetid://109840278367331",
	["bug-outline"] = "rbxassetid://112060949229327",
	["buildings-2-bold"] = "rbxassetid://130421388375753",
	["buildings-2-linear"] = "rbxassetid://77604059092291",
	["buildings-3-bold"] = "rbxassetid://121075963539750",
	["buildings-3-linear"] = "rbxassetid://78965520003431",
	["buildings-bold"] = "rbxassetid://131037806195936",
	["buildings-linear"] = "rbxassetid://133534271714013",
	["bus-bold"] = "rbxassetid://127617406469560",
	["bus-linear"] = "rbxassetid://118719456615452",
	["calculator-bold"] = "rbxassetid://71842919641164",
	["calculator-bold-duotone"] = "rbxassetid://112426423396596",
	["calculator-broken"] = "rbxassetid://109687598824837",
	["calculator-line-duotone"] = "rbxassetid://101798766078824",
	["calculator-linear"] = "rbxassetid://112506649133300",
	["calculator-minimalistic-bold"] = "rbxassetid://86763125044493",
	["calculator-minimalistic-bold-duotone"] = "rbxassetid://103814471284475",
	["calculator-minimalistic-broken"] = "rbxassetid://100592385432668",
	["calculator-minimalistic-line-duotone"] = "rbxassetid://85172185773481",
	["calculator-minimalistic-linear"] = "rbxassetid://103294852910732",
	["calculator-minimalistic-outline"] = "rbxassetid://89539618854601",
	["calculator-outline"] = "rbxassetid://73643450951295",
	["calendar-add-bold"] = "rbxassetid://110893315233879",
	["calendar-add-bold-duotone"] = "rbxassetid://137687420553112",
	["calendar-add-broken"] = "rbxassetid://126618338831949",
	["calendar-add-line-duotone"] = "rbxassetid://101480469033313",
	["calendar-add-linear"] = "rbxassetid://131450125643911",
	["calendar-add-outline"] = "rbxassetid://84489412619719",
	["calendar-bold"] = "rbxassetid://72861377194791",
	["calendar-bold-duotone"] = "rbxassetid://97347815322197",
	["calendar-broken"] = "rbxassetid://82384312143536",
	["calendar-date-bold"] = "rbxassetid://84762294531338",
	["calendar-date-bold-duotone"] = "rbxassetid://123619742744124",
	["calendar-date-broken"] = "rbxassetid://76872953603623",
	["calendar-date-line-duotone"] = "rbxassetid://124526132286899",
	["calendar-date-linear"] = "rbxassetid://121748890951629",
	["calendar-date-outline"] = "rbxassetid://89890748049052",
	["calendar-line-duotone"] = "rbxassetid://81969451487553",
	["calendar-linear"] = "rbxassetid://77180450432888",
	["calendar-mark-bold"] = "rbxassetid://111403507857580",
	["calendar-mark-bold-duotone"] = "rbxassetid://83905887112075",
	["calendar-mark-broken"] = "rbxassetid://118515563734155",
	["calendar-mark-line-duotone"] = "rbxassetid://72320016893488",
	["calendar-mark-linear"] = "rbxassetid://71819781128185",
	["calendar-mark-outline"] = "rbxassetid://84102158798241",
	["calendar-minimalistic-bold"] = "rbxassetid://93155514732975",
	["calendar-minimalistic-bold-duotone"] = "rbxassetid://88772090912867",
	["calendar-minimalistic-broken"] = "rbxassetid://79544734634533",
	["calendar-minimalistic-line-duotone"] = "rbxassetid://109776548622926",
	["calendar-minimalistic-linear"] = "rbxassetid://84957116208284",
	["calendar-minimalistic-outline"] = "rbxassetid://104519799422677",
	["calendar-outline"] = "rbxassetid://120788740343953",
	["calendar-search-bold"] = "rbxassetid://135110980721455",
	["calendar-search-bold-duotone"] = "rbxassetid://136800049780186",
	["calendar-search-broken"] = "rbxassetid://122591721017313",
	["calendar-search-line-duotone"] = "rbxassetid://131638533482407",
	["calendar-search-linear"] = "rbxassetid://81798804531497",
	["calendar-search-outline"] = "rbxassetid://131124657608709",
	["call-cancel-bold"] = "rbxassetid://130401442336024",
	["call-cancel-bold-duotone"] = "rbxassetid://100392431434618",
	["call-cancel-broken"] = "rbxassetid://83626511721835",
	["call-cancel-line-duotone"] = "rbxassetid://131774206325600",
	["call-cancel-linear"] = "rbxassetid://127541544283155",
	["call-cancel-outline"] = "rbxassetid://91830658534997",
	["call-cancel-rounded-bold"] = "rbxassetid://109107939841841",
	["call-cancel-rounded-bold-duotone"] = "rbxassetid://81199636572984",
	["call-cancel-rounded-broken"] = "rbxassetid://104829806094905",
	["call-cancel-rounded-line-duotone"] = "rbxassetid://118521195735687",
	["call-cancel-rounded-linear"] = "rbxassetid://134114688898640",
	["call-cancel-rounded-outline"] = "rbxassetid://91571012664861",
	["call-chat-bold"] = "rbxassetid://94482820796736",
	["call-chat-bold-duotone"] = "rbxassetid://82008548754070",
	["call-chat-broken"] = "rbxassetid://72168115907659",
	["call-chat-line-duotone"] = "rbxassetid://94928989006398",
	["call-chat-linear"] = "rbxassetid://130881958351607",
	["call-chat-outline"] = "rbxassetid://79419762634841",
	["call-chat-rounded-bold"] = "rbxassetid://106552307563170",
	["call-chat-rounded-bold-duotone"] = "rbxassetid://125023172001032",
	["call-chat-rounded-broken"] = "rbxassetid://91735261927046",
	["call-chat-rounded-line-duotone"] = "rbxassetid://113462668515062",
	["call-chat-rounded-linear"] = "rbxassetid://117899042556347",
	["call-chat-rounded-outline"] = "rbxassetid://137966987820677",
	["call-dropped-bold"] = "rbxassetid://84259190108719",
	["call-dropped-bold-duotone"] = "rbxassetid://89792335926723",
	["call-dropped-broken"] = "rbxassetid://108446676061721",
	["call-dropped-line-duotone"] = "rbxassetid://134609605260517",
	["call-dropped-linear"] = "rbxassetid://103588864603178",
	["call-dropped-outline"] = "rbxassetid://136925938224114",
	["call-dropped-rounded-bold"] = "rbxassetid://124693178511966",
	["call-dropped-rounded-bold-duotone"] = "rbxassetid://131907003095122",
	["call-dropped-rounded-broken"] = "rbxassetid://87363542821579",
	["call-dropped-rounded-line-duotone"] = "rbxassetid://76022201425653",
	["call-dropped-rounded-linear"] = "rbxassetid://95664927749256",
	["call-dropped-rounded-outline"] = "rbxassetid://83812376127776",
	["call-medicine-bold"] = "rbxassetid://123709541957602",
	["call-medicine-bold-duotone"] = "rbxassetid://90773567608309",
	["call-medicine-broken"] = "rbxassetid://76101372631621",
	["call-medicine-line-duotone"] = "rbxassetid://93339156979423",
	["call-medicine-linear"] = "rbxassetid://78928850413523",
	["call-medicine-outline"] = "rbxassetid://109699566363982",
	["call-medicine-rounded-bold"] = "rbxassetid://84800694201321",
	["call-medicine-rounded-bold-duotone"] = "rbxassetid://70875584718768",
	["call-medicine-rounded-broken"] = "rbxassetid://96227491048464",
	["call-medicine-rounded-line-duotone"] = "rbxassetid://131544336119233",
	["call-medicine-rounded-linear"] = "rbxassetid://134384209301792",
	["call-medicine-rounded-outline"] = "rbxassetid://98182224800168",
	["camera-add-bold"] = "rbxassetid://110966563261508",
	["camera-add-bold-duotone"] = "rbxassetid://132372271322427",
	["camera-add-broken"] = "rbxassetid://96560180570479",
	["camera-add-line-duotone"] = "rbxassetid://84105061152770",
	["camera-add-linear"] = "rbxassetid://93923856483302",
	["camera-add-outline"] = "rbxassetid://109751088046941",
	["camera-bold"] = "rbxassetid://87068166927681",
	["camera-bold-duotone"] = "rbxassetid://86241137782704",
	["camera-broken"] = "rbxassetid://84259965466939",
	["camera-line-duotone"] = "rbxassetid://100078341502806",
	["camera-linear"] = "rbxassetid://84198289559749",
	["camera-minimalistic-bold"] = "rbxassetid://81083337636599",
	["camera-minimalistic-bold-duotone"] = "rbxassetid://115663557137874",
	["camera-minimalistic-broken"] = "rbxassetid://79989298864072",
	["camera-minimalistic-line-duotone"] = "rbxassetid://92746514039128",
	["camera-minimalistic-linear"] = "rbxassetid://118310315362506",
	["camera-minimalistic-outline"] = "rbxassetid://108568760943991",
	["camera-outline"] = "rbxassetid://92540726786059",
	["camera-rotate-bold"] = "rbxassetid://90982154854314",
	["camera-rotate-bold-duotone"] = "rbxassetid://136215035669101",
	["camera-rotate-broken"] = "rbxassetid://111017276344993",
	["camera-rotate-line-duotone"] = "rbxassetid://118391527995368",
	["camera-rotate-linear"] = "rbxassetid://87859807368009",
	["camera-rotate-outline"] = "rbxassetid://113875769362771",
	["camera-square-bold"] = "rbxassetid://132468039215215",
	["camera-square-bold-duotone"] = "rbxassetid://88495901032186",
	["camera-square-broken"] = "rbxassetid://82607307422246",
	["camera-square-line-duotone"] = "rbxassetid://119460472102858",
	["camera-square-linear"] = "rbxassetid://130533804955386",
	["camera-square-outline"] = "rbxassetid://108237991421108",
	["card-2-bold"] = "rbxassetid://85080545102163",
	["card-2-bold-duotone"] = "rbxassetid://131063026388830",
	["card-2-broken"] = "rbxassetid://81128682718472",
	["card-2-line-duotone"] = "rbxassetid://120856176121338",
	["card-2-linear"] = "rbxassetid://78614355508714",
	["card-2-outline"] = "rbxassetid://72673120994360",
	["card-bold"] = "rbxassetid://72046935796534",
	["card-bold-duotone"] = "rbxassetid://84914021239506",
	["card-broken"] = "rbxassetid://92687329117711",
	["card-line-duotone"] = "rbxassetid://77536763771782",
	["card-linear"] = "rbxassetid://100700909673096",
	["card-outline"] = "rbxassetid://74246805356809",
	["card-recive-bold"] = "rbxassetid://82541807222771",
	["card-recive-bold-duotone"] = "rbxassetid://102641194518366",
	["card-recive-broken"] = "rbxassetid://94027089308560",
	["card-recive-line-duotone"] = "rbxassetid://119417562648790",
	["card-recive-linear"] = "rbxassetid://137318111979667",
	["card-recive-outline"] = "rbxassetid://129359763335628",
	["card-search-bold"] = "rbxassetid://104777342222451",
	["card-search-bold-duotone"] = "rbxassetid://92305353849505",
	["card-search-broken"] = "rbxassetid://93747873247488",
	["card-search-line-duotone"] = "rbxassetid://116789749745379",
	["card-search-linear"] = "rbxassetid://121151427683678",
	["card-search-outline"] = "rbxassetid://99189935188528",
	["card-send-bold"] = "rbxassetid://102552737585107",
	["card-send-bold-duotone"] = "rbxassetid://127639641763279",
	["card-send-broken"] = "rbxassetid://132835562484315",
	["card-send-line-duotone"] = "rbxassetid://72025083215229",
	["card-send-linear"] = "rbxassetid://98099936726778",
	["card-send-outline"] = "rbxassetid://92447360114310",
	["card-transfer-bold"] = "rbxassetid://76243440049768",
	["card-transfer-bold-duotone"] = "rbxassetid://98150999422371",
	["card-transfer-broken"] = "rbxassetid://114395036006027",
	["card-transfer-line-duotone"] = "rbxassetid://70606921414929",
	["card-transfer-linear"] = "rbxassetid://91325766581882",
	["card-transfer-outline"] = "rbxassetid://114722426723135",
	["cardholder-bold"] = "rbxassetid://108585826887462",
	["cardholder-bold-duotone"] = "rbxassetid://81537661118064",
	["cardholder-broken"] = "rbxassetid://137642513119751",
	["cardholder-line-duotone"] = "rbxassetid://103505872802723",
	["cardholder-linear"] = "rbxassetid://127194745263572",
	["cardholder-outline"] = "rbxassetid://125844728209950",
	["cart-2-bold"] = "rbxassetid://137383884939025",
	["cart-2-bold-duotone"] = "rbxassetid://127166363174119",
	["cart-2-broken"] = "rbxassetid://106454106340536",
	["cart-2-line-duotone"] = "rbxassetid://107446191247368",
	["cart-2-linear"] = "rbxassetid://72104043686571",
	["cart-2-outline"] = "rbxassetid://139627695271048",
	["cart-3-bold"] = "rbxassetid://74809500253146",
	["cart-3-bold-duotone"] = "rbxassetid://129562475331100",
	["cart-3-broken"] = "rbxassetid://113633937016487",
	["cart-3-line-duotone"] = "rbxassetid://118734988394905",
	["cart-3-linear"] = "rbxassetid://138332650312623",
	["cart-3-outline"] = "rbxassetid://123060333119789",
	["cart-4-bold"] = "rbxassetid://91739970331197",
	["cart-4-bold-duotone"] = "rbxassetid://117883822799804",
	["cart-4-broken"] = "rbxassetid://138625561144278",
	["cart-4-line-duotone"] = "rbxassetid://90765238531264",
	["cart-4-linear"] = "rbxassetid://116425459948935",
	["cart-4-outline"] = "rbxassetid://71239384315809",
	["cart-5-bold"] = "rbxassetid://111648669485488",
	["cart-5-bold-duotone"] = "rbxassetid://136343246337330",
	["cart-5-broken"] = "rbxassetid://76202374076416",
	["cart-5-line-duotone"] = "rbxassetid://75736565188451",
	["cart-5-linear"] = "rbxassetid://88081328263101",
	["cart-5-outline"] = "rbxassetid://90158467092054",
	["cart-bold"] = "rbxassetid://138472043527451",
	["cart-bold-duotone"] = "rbxassetid://80088302616581",
	["cart-broken"] = "rbxassetid://87203515358908",
	["cart-check-bold"] = "rbxassetid://102943643099870",
	["cart-check-bold-duotone"] = "rbxassetid://132765200690431",
	["cart-check-broken"] = "rbxassetid://81639313168141",
	["cart-check-line-duotone"] = "rbxassetid://96226712100839",
	["cart-check-linear"] = "rbxassetid://137270362230635",
	["cart-check-outline"] = "rbxassetid://84375251753420",
	["cart-cross-bold"] = "rbxassetid://123639464425344",
	["cart-cross-bold-duotone"] = "rbxassetid://104240491955379",
	["cart-cross-broken"] = "rbxassetid://128638719661989",
	["cart-cross-line-duotone"] = "rbxassetid://99657622831222",
	["cart-cross-linear"] = "rbxassetid://93594877759392",
	["cart-cross-outline"] = "rbxassetid://135413623683029",
	["cart-large-2-bold"] = "rbxassetid://76055686947636",
	["cart-large-2-bold-duotone"] = "rbxassetid://86962473903959",
	["cart-large-2-broken"] = "rbxassetid://92386299350819",
	["cart-large-2-line-duotone"] = "rbxassetid://84333350556125",
	["cart-large-2-linear"] = "rbxassetid://87425049157512",
	["cart-large-2-outline"] = "rbxassetid://128689232775550",
	["cart-large-3-bold"] = "rbxassetid://81358757896439",
	["cart-large-3-bold-duotone"] = "rbxassetid://72267563584231",
	["cart-large-3-broken"] = "rbxassetid://103302208351947",
	["cart-large-3-line-duotone"] = "rbxassetid://89520716322201",
	["cart-large-3-linear"] = "rbxassetid://86633557083868",
	["cart-large-3-outline"] = "rbxassetid://74332788412747",
	["cart-large-4-bold"] = "rbxassetid://102152941448876",
	["cart-large-4-bold-duotone"] = "rbxassetid://112148301988145",
	["cart-large-4-broken"] = "rbxassetid://90505343975523",
	["cart-large-4-line-duotone"] = "rbxassetid://127389577831853",
	["cart-large-4-linear"] = "rbxassetid://70819112505681",
	["cart-large-4-outline"] = "rbxassetid://107679871996492",
	["cart-large-bold"] = "rbxassetid://94587988389300",
	["cart-large-bold-duotone"] = "rbxassetid://95812441135340",
	["cart-large-broken"] = "rbxassetid://82270639043483",
	["cart-large-line-duotone"] = "rbxassetid://96041475257430",
	["cart-large-linear"] = "rbxassetid://106259463497864",
	["cart-large-minimalistic-bold"] = "rbxassetid://108576259995833",
	["cart-large-minimalistic-bold-duotone"] = "rbxassetid://116123028907210",
	["cart-large-minimalistic-broken"] = "rbxassetid://114589142251056",
	["cart-large-minimalistic-line-duotone"] = "rbxassetid://96367072316598",
	["cart-large-minimalistic-linear"] = "rbxassetid://122606586618226",
	["cart-large-minimalistic-outline"] = "rbxassetid://75064189319260",
	["cart-large-outline"] = "rbxassetid://79319817163046",
	["cart-line-duotone"] = "rbxassetid://80462402871272",
	["cart-linear"] = "rbxassetid://97896140013679",
	["cart-outline"] = "rbxassetid://94096496301056",
	["cart-plus-bold"] = "rbxassetid://105724815937174",
	["cart-plus-bold-duotone"] = "rbxassetid://119994716591894",
	["cart-plus-broken"] = "rbxassetid://132995961514175",
	["cart-plus-line-duotone"] = "rbxassetid://107761574010691",
	["cart-plus-linear"] = "rbxassetid://79582799682743",
	["cart-plus-outline"] = "rbxassetid://124135034545637",
	["case-bold"] = "rbxassetid://119696465247383",
	["case-bold-duotone"] = "rbxassetid://89817228763396",
	["case-broken"] = "rbxassetid://92081055016638",
	["case-line-duotone"] = "rbxassetid://87213778402265",
	["case-linear"] = "rbxassetid://87955019434376",
	["case-minimalistic-bold"] = "rbxassetid://97669720019378",
	["case-minimalistic-bold-duotone"] = "rbxassetid://122400555042359",
	["case-minimalistic-broken"] = "rbxassetid://74785543763536",
	["case-minimalistic-line-duotone"] = "rbxassetid://139053535818376",
	["case-minimalistic-linear"] = "rbxassetid://105899240513462",
	["case-minimalistic-outline"] = "rbxassetid://106743838692174",
	["case-outline"] = "rbxassetid://115188085004086",
	["case-round-bold"] = "rbxassetid://121744681305340",
	["case-round-bold-duotone"] = "rbxassetid://105856387542299",
	["case-round-broken"] = "rbxassetid://136108098828636",
	["case-round-line-duotone"] = "rbxassetid://140136502645271",
	["case-round-linear"] = "rbxassetid://83849016647304",
	["case-round-minimalistic-bold"] = "rbxassetid://83606679966604",
	["case-round-minimalistic-bold-duotone"] = "rbxassetid://99579734843581",
	["case-round-minimalistic-broken"] = "rbxassetid://120334276970188",
	["case-round-minimalistic-line-duotone"] = "rbxassetid://122859555291787",
	["case-round-minimalistic-linear"] = "rbxassetid://98829113783531",
	["case-round-minimalistic-outline"] = "rbxassetid://122295088619641",
	["case-round-outline"] = "rbxassetid://74352104887680",
	["cash-out-bold"] = "rbxassetid://125777408982128",
	["cash-out-bold-duotone"] = "rbxassetid://86693783459327",
	["cash-out-broken"] = "rbxassetid://94680859473227",
	["cash-out-line-duotone"] = "rbxassetid://126386477007301",
	["cash-out-linear"] = "rbxassetid://135535206550832",
	["cash-out-outline"] = "rbxassetid://110432456042805",
	["cassette-2-bold"] = "rbxassetid://109801530784783",
	["cassette-2-bold-duotone"] = "rbxassetid://140180889554769",
	["cassette-2-broken"] = "rbxassetid://99300712545814",
	["cassette-2-line-duotone"] = "rbxassetid://109305785671715",
	["cassette-2-linear"] = "rbxassetid://74250430418452",
	["cassette-2-outline"] = "rbxassetid://112883731371474",
	["cassette-bold"] = "rbxassetid://86644379909549",
	["cassette-bold-duotone"] = "rbxassetid://90192889532018",
	["cassette-broken"] = "rbxassetid://75393734572063",
	["cassette-line-duotone"] = "rbxassetid://116643195244903",
	["cassette-linear"] = "rbxassetid://91520661129364",
	["cassette-outline"] = "rbxassetid://110887047536706",
	["cat-bold"] = "rbxassetid://105384072434825",
	["cat-bold-duotone"] = "rbxassetid://128970018868376",
	["cat-broken"] = "rbxassetid://128864037166522",
	["cat-line-duotone"] = "rbxassetid://134156207744605",
	["cat-linear"] = "rbxassetid://98473258912914",
	["cat-outline"] = "rbxassetid://111738839893038",
	["chair-2-bold"] = "rbxassetid://89770976424319",
	["chair-2-bold-duotone"] = "rbxassetid://105310984220075",
	["chair-2-broken"] = "rbxassetid://126535177066219",
	["chair-2-line-duotone"] = "rbxassetid://100089766357709",
	["chair-2-linear"] = "rbxassetid://127569403077279",
	["chair-2-outline"] = "rbxassetid://84791957381452",
	["chair-bold"] = "rbxassetid://136818704379426",
	["chair-bold-duotone"] = "rbxassetid://129476727864230",
	["chair-broken"] = "rbxassetid://81655166828378",
	["chair-line-duotone"] = "rbxassetid://90272501837282",
	["chair-linear"] = "rbxassetid://116579232568255",
	["chair-outline"] = "rbxassetid://91158794856025",
	["chandelier-bold"] = "rbxassetid://102497221047148",
	["chandelier-bold-duotone"] = "rbxassetid://86754023351313",
	["chandelier-broken"] = "rbxassetid://73028460539349",
	["chandelier-line-duotone"] = "rbxassetid://125807410080418",
	["chandelier-linear"] = "rbxassetid://139472775078343",
	["chandelier-outline"] = "rbxassetid://96937379252032",
	["chart-2-bold"] = "rbxassetid://118743447551317",
	["chart-2-bold-duotone"] = "rbxassetid://97005610427025",
	["chart-2-broken"] = "rbxassetid://93221650360721",
	["chart-2-line-duotone"] = "rbxassetid://121301088820996",
	["chart-2-linear"] = "rbxassetid://98893497849089",
	["chart-2-outline"] = "rbxassetid://115779497668963",
	["chart-bold"] = "rbxassetid://96276751038556",
	["chart-bold-duotone"] = "rbxassetid://107553113924682",
	["chart-broken"] = "rbxassetid://130105778801985",
	["chart-line-duotone"] = "rbxassetid://111275481468483",
	["chart-linear"] = "rbxassetid://113365719049717",
	["chart-outline"] = "rbxassetid://86191179009274",
	["chart-square-bold"] = "rbxassetid://73897886601288",
	["chart-square-bold-duotone"] = "rbxassetid://100626710697011",
	["chart-square-broken"] = "rbxassetid://103596339565065",
	["chart-square-line-duotone"] = "rbxassetid://97255589991245",
	["chart-square-linear"] = "rbxassetid://88164958215922",
	["chart-square-outline"] = "rbxassetid://100702770657911",
	["chat-dots-bold"] = "rbxassetid://133686914253815",
	["chat-dots-bold-duotone"] = "rbxassetid://103901890910280",
	["chat-dots-broken"] = "rbxassetid://128205990696403",
	["chat-dots-line-duotone"] = "rbxassetid://133377367277254",
	["chat-dots-linear"] = "rbxassetid://103298542341672",
	["chat-dots-outline"] = "rbxassetid://99400593664239",
	["chat-line-bold"] = "rbxassetid://112435740093712",
	["chat-line-bold-duotone"] = "rbxassetid://120116428348415",
	["chat-line-broken"] = "rbxassetid://103866481618630",
	["chat-line-line-duotone"] = "rbxassetid://111708472015269",
	["chat-line-linear"] = "rbxassetid://125844223663545",
	["chat-line-outline"] = "rbxassetid://133712428360947",
	["chat-round-bold"] = "rbxassetid://78330615352102",
	["chat-round-bold-duotone"] = "rbxassetid://136957461023642",
	["chat-round-broken"] = "rbxassetid://99195474114909",
	["chat-round-call-bold"] = "rbxassetid://77596784979156",
	["chat-round-call-bold-duotone"] = "rbxassetid://130538391446996",
	["chat-round-call-broken"] = "rbxassetid://83554721577984",
	["chat-round-call-line-duotone"] = "rbxassetid://80548905468862",
	["chat-round-call-linear"] = "rbxassetid://112433851160603",
	["chat-round-call-outline"] = "rbxassetid://131199181183849",
	["chat-round-check-bold"] = "rbxassetid://125838499001073",
	["chat-round-check-bold-duotone"] = "rbxassetid://79869409029828",
	["chat-round-check-broken"] = "rbxassetid://99965119885904",
	["chat-round-check-line-duotone"] = "rbxassetid://112560098987407",
	["chat-round-check-linear"] = "rbxassetid://107044681803345",
	["chat-round-check-outline"] = "rbxassetid://136146117945840",
	["chat-round-dots-bold"] = "rbxassetid://127493229409116",
	["chat-round-dots-bold-duotone"] = "rbxassetid://139130904281320",
	["chat-round-dots-broken"] = "rbxassetid://116182814014766",
	["chat-round-dots-line-duotone"] = "rbxassetid://128474992489399",
	["chat-round-dots-linear"] = "rbxassetid://118552037281174",
	["chat-round-dots-outline"] = "rbxassetid://89666216524801",
	["chat-round-like-bold"] = "rbxassetid://118988251773984",
	["chat-round-like-bold-duotone"] = "rbxassetid://71616642373574",
	["chat-round-like-broken"] = "rbxassetid://90093719237235",
	["chat-round-like-line-duotone"] = "rbxassetid://115337477123000",
	["chat-round-like-linear"] = "rbxassetid://96731307974339",
	["chat-round-like-outline"] = "rbxassetid://111320953586384",
	["chat-round-line-bold"] = "rbxassetid://112669223154865",
	["chat-round-line-bold-duotone"] = "rbxassetid://126396014394375",
	["chat-round-line-broken"] = "rbxassetid://128938461489908",
	["chat-round-line-duotone"] = "rbxassetid://72425131265903",
	["chat-round-line-line-duotone"] = "rbxassetid://96030221711932",
	["chat-round-line-linear"] = "rbxassetid://115321052382057",
	["chat-round-line-outline"] = "rbxassetid://79073161281717",
	["chat-round-linear"] = "rbxassetid://91569011554658",
	["chat-round-money-bold"] = "rbxassetid://77000462768613",
	["chat-round-money-bold-duotone"] = "rbxassetid://108515935998775",
	["chat-round-money-broken"] = "rbxassetid://140650510473544",
	["chat-round-money-line-duotone"] = "rbxassetid://81905208730563",
	["chat-round-money-linear"] = "rbxassetid://105620553932178",
	["chat-round-money-outline"] = "rbxassetid://113721872103198",
	["chat-round-outline"] = "rbxassetid://79567043045432",
	["chat-round-unread-bold"] = "rbxassetid://89264502342756",
	["chat-round-unread-bold-duotone"] = "rbxassetid://76407434415241",
	["chat-round-unread-broken"] = "rbxassetid://119933200542301",
	["chat-round-unread-line-duotone"] = "rbxassetid://71017725749092",
	["chat-round-unread-linear"] = "rbxassetid://110296366459650",
	["chat-round-unread-outline"] = "rbxassetid://74407749319383",
	["chat-round-video-bold"] = "rbxassetid://99284277113395",
	["chat-round-video-bold-duotone"] = "rbxassetid://91278992786259",
	["chat-round-video-broken"] = "rbxassetid://77073030557268",
	["chat-round-video-line-duotone"] = "rbxassetid://127235038497779",
	["chat-round-video-linear"] = "rbxassetid://77854945627314",
	["chat-round-video-outline"] = "rbxassetid://104665407706411",
	["chat-square-2-bold"] = "rbxassetid://104922074619504",
	["chat-square-2-bold-duotone"] = "rbxassetid://125810279055433",
	["chat-square-2-broken"] = "rbxassetid://123028841975869",
	["chat-square-2-line-duotone"] = "rbxassetid://115021515334869",
	["chat-square-2-linear"] = "rbxassetid://124910019895998",
	["chat-square-2-outline"] = "rbxassetid://112509285126442",
	["chat-square-arrow-bold"] = "rbxassetid://94461822655610",
	["chat-square-arrow-bold-duotone"] = "rbxassetid://77968308198700",
	["chat-square-arrow-broken"] = "rbxassetid://101774634555306",
	["chat-square-arrow-line-duotone"] = "rbxassetid://129528194295682",
	["chat-square-arrow-linear"] = "rbxassetid://97533114904914",
	["chat-square-arrow-outline"] = "rbxassetid://107587226359388",
	["chat-square-bold"] = "rbxassetid://90706166955323",
	["chat-square-bold-duotone"] = "rbxassetid://87463964902754",
	["chat-square-broken"] = "rbxassetid://97557786318254",
	["chat-square-call-bold"] = "rbxassetid://135442679420463",
	["chat-square-call-bold-duotone"] = "rbxassetid://89826056192244",
	["chat-square-call-broken"] = "rbxassetid://108658662499786",
	["chat-square-call-line-duotone"] = "rbxassetid://110065978957122",
	["chat-square-call-linear"] = "rbxassetid://111316920316325",
	["chat-square-call-outline"] = "rbxassetid://87984033451166",
	["chat-square-check-bold"] = "rbxassetid://136066916290330",
	["chat-square-check-bold-duotone"] = "rbxassetid://130881592597343",
	["chat-square-check-broken"] = "rbxassetid://124707538970060",
	["chat-square-check-line-duotone"] = "rbxassetid://75754248382711",
	["chat-square-check-linear"] = "rbxassetid://102173747186169",
	["chat-square-check-outline"] = "rbxassetid://96029385009545",
	["chat-square-code-bold"] = "rbxassetid://70615504226457",
	["chat-square-code-bold-duotone"] = "rbxassetid://72067070904433",
	["chat-square-code-broken"] = "rbxassetid://118759933509866",
	["chat-square-code-line-duotone"] = "rbxassetid://91074429591381",
	["chat-square-code-linear"] = "rbxassetid://86452201592688",
	["chat-square-code-outline"] = "rbxassetid://113503841992630",
	["chat-square-like-bold"] = "rbxassetid://109130783293898",
	["chat-square-like-bold-duotone"] = "rbxassetid://110198350826447",
	["chat-square-like-broken"] = "rbxassetid://140406080625919",
	["chat-square-like-line-duotone"] = "rbxassetid://124256169408921",
	["chat-square-like-linear"] = "rbxassetid://114989628567081",
	["chat-square-like-outline"] = "rbxassetid://94611322021866",
	["chat-square-line-duotone"] = "rbxassetid://79113059236190",
	["chat-square-linear"] = "rbxassetid://90373192724996",
	["chat-square-outline"] = "rbxassetid://135053560436794",
	["chat-unread-bold"] = "rbxassetid://92332599552446",
	["chat-unread-bold-duotone"] = "rbxassetid://114621782577932",
	["chat-unread-broken"] = "rbxassetid://82094734618204",
	["chat-unread-line-duotone"] = "rbxassetid://140304217662914",
	["chat-unread-linear"] = "rbxassetid://99967137030530",
	["chat-unread-outline"] = "rbxassetid://78555348739740",
	["check-circle-bold"] = "rbxassetid://82820801644879",
	["check-circle-bold-duotone"] = "rbxassetid://103430989975178",
	["check-circle-broken"] = "rbxassetid://127484973274948",
	["check-circle-line-duotone"] = "rbxassetid://105154242429503",
	["check-circle-linear"] = "rbxassetid://95939815653726",
	["check-circle-outline"] = "rbxassetid://126761170607501",
	["check-read-bold"] = "rbxassetid://138274208772827",
	["check-read-bold-duotone"] = "rbxassetid://136567635714242",
	["check-read-broken"] = "rbxassetid://102242199664142",
	["check-read-line-duotone"] = "rbxassetid://101249243576719",
	["check-read-linear"] = "rbxassetid://73771885340045",
	["check-read-outline"] = "rbxassetid://76428104982861",
	["check-square-bold"] = "rbxassetid://99566491733646",
	["check-square-bold-duotone"] = "rbxassetid://76554913698638",
	["check-square-broken"] = "rbxassetid://77018422330112",
	["check-square-line-duotone"] = "rbxassetid://78624740866637",
	["check-square-linear"] = "rbxassetid://113252273001924",
	["check-square-outline"] = "rbxassetid://108176995275212",
	["checklist-bold"] = "rbxassetid://136793214085079",
	["checklist-bold-duotone"] = "rbxassetid://116933104861683",
	["checklist-broken"] = "rbxassetid://132488209763858",
	["checklist-line-duotone"] = "rbxassetid://128565132886773",
	["checklist-linear"] = "rbxassetid://71021881158641",
	["checklist-minimalistic-bold"] = "rbxassetid://86760195317849",
	["checklist-minimalistic-bold-duotone"] = "rbxassetid://133054448135882",
	["checklist-minimalistic-broken"] = "rbxassetid://122001007910080",
	["checklist-minimalistic-line-duotone"] = "rbxassetid://76160038957047",
	["checklist-minimalistic-linear"] = "rbxassetid://97416467853136",
	["checklist-minimalistic-outline"] = "rbxassetid://130207774072690",
	["checklist-outline"] = "rbxassetid://79964477234926",
	["chef-hat-bold"] = "rbxassetid://113870156642148",
	["chef-hat-bold-duotone"] = "rbxassetid://132644736790518",
	["chef-hat-broken"] = "rbxassetid://110611168230503",
	["chef-hat-heart-bold"] = "rbxassetid://134301061164302",
	["chef-hat-heart-bold-duotone"] = "rbxassetid://119369778296943",
	["chef-hat-heart-broken"] = "rbxassetid://70669421481373",
	["chef-hat-heart-line-duotone"] = "rbxassetid://136925226244434",
	["chef-hat-heart-linear"] = "rbxassetid://116491083962584",
	["chef-hat-heart-outline"] = "rbxassetid://79904104780782",
	["chef-hat-line-duotone"] = "rbxassetid://139602406265834",
	["chef-hat-linear"] = "rbxassetid://95259244068112",
	["chef-hat-minimalistic-bold"] = "rbxassetid://110783253227435",
	["chef-hat-minimalistic-bold-duotone"] = "rbxassetid://71903349549357",
	["chef-hat-minimalistic-broken"] = "rbxassetid://75241849899039",
	["chef-hat-minimalistic-line-duotone"] = "rbxassetid://124528051879749",
	["chef-hat-minimalistic-linear"] = "rbxassetid://110612423943205",
	["chef-hat-minimalistic-outline"] = "rbxassetid://137083303536836",
	["chef-hat-outline"] = "rbxassetid://129772908064983",
	["circle-bottom-down-bold"] = "rbxassetid://135551371096609",
	["circle-bottom-down-bold-duotone"] = "rbxassetid://75621150061195",
	["circle-bottom-down-broken"] = "rbxassetid://120440553739914",
	["circle-bottom-down-line-duotone"] = "rbxassetid://86109583900390",
	["circle-bottom-down-linear"] = "rbxassetid://76925609776156",
	["circle-bottom-down-outline"] = "rbxassetid://104409462865978",
	["circle-bottom-up-bold"] = "rbxassetid://128946377811138",
	["circle-bottom-up-bold-duotone"] = "rbxassetid://86810061327705",
	["circle-bottom-up-broken"] = "rbxassetid://75412848891999",
	["circle-bottom-up-line-duotone"] = "rbxassetid://120553516131033",
	["circle-bottom-up-linear"] = "rbxassetid://90493132671625",
	["circle-bottom-up-outline"] = "rbxassetid://105408781195848",
	["circle-top-down-bold"] = "rbxassetid://100770929961778",
	["circle-top-down-bold-duotone"] = "rbxassetid://138491664040864",
	["circle-top-down-broken"] = "rbxassetid://80535761923161",
	["circle-top-down-line-duotone"] = "rbxassetid://116651100320734",
	["circle-top-down-linear"] = "rbxassetid://83247595982035",
	["circle-top-down-outline"] = "rbxassetid://86340247247340",
	["circle-top-up-bold"] = "rbxassetid://73051018110236",
	["circle-top-up-bold-duotone"] = "rbxassetid://77405630835133",
	["circle-top-up-broken"] = "rbxassetid://72109030640831",
	["circle-top-up-line-duotone"] = "rbxassetid://81447318853503",
	["circle-top-up-linear"] = "rbxassetid://139636911051054",
	["circle-top-up-outline"] = "rbxassetid://84625785091028",
	["city-bold"] = "rbxassetid://124023948851779",
	["city-linear"] = "rbxassetid://87849055655711",
	["clapperboard-bold"] = "rbxassetid://89719508620288",
	["clapperboard-bold-duotone"] = "rbxassetid://126854322342408",
	["clapperboard-broken"] = "rbxassetid://120269079935849",
	["clapperboard-edit-bold"] = "rbxassetid://128938026974232",
	["clapperboard-edit-bold-duotone"] = "rbxassetid://92046128378891",
	["clapperboard-edit-broken"] = "rbxassetid://115630842168628",
	["clapperboard-edit-line-duotone"] = "rbxassetid://96526120748911",
	["clapperboard-edit-linear"] = "rbxassetid://140242155058343",
	["clapperboard-edit-outline"] = "rbxassetid://140060328413716",
	["clapperboard-line-duotone"] = "rbxassetid://121926978837498",
	["clapperboard-linear"] = "rbxassetid://73039469900239",
	["clapperboard-open-bold"] = "rbxassetid://104963698433171",
	["clapperboard-open-bold-duotone"] = "rbxassetid://107068971513779",
	["clapperboard-open-broken"] = "rbxassetid://83031085509646",
	["clapperboard-open-line-duotone"] = "rbxassetid://110586220136253",
	["clapperboard-open-linear"] = "rbxassetid://77581116681420",
	["clapperboard-open-outline"] = "rbxassetid://115247656326498",
	["clapperboard-open-play-bold"] = "rbxassetid://73132126521195",
	["clapperboard-open-play-bold-duotone"] = "rbxassetid://132652422260027",
	["clapperboard-open-play-broken"] = "rbxassetid://87752241087341",
	["clapperboard-open-play-line-duotone"] = "rbxassetid://135089713962632",
	["clapperboard-open-play-linear"] = "rbxassetid://116215033508168",
	["clapperboard-open-play-outline"] = "rbxassetid://94835663905495",
	["clapperboard-outline"] = "rbxassetid://121631658092084",
	["clapperboard-play-bold"] = "rbxassetid://111582197285199",
	["clapperboard-play-bold-duotone"] = "rbxassetid://93753314372720",
	["clapperboard-play-broken"] = "rbxassetid://139872661356666",
	["clapperboard-play-line-duotone"] = "rbxassetid://98907930072108",
	["clapperboard-play-linear"] = "rbxassetid://139113176505006",
	["clapperboard-play-outline"] = "rbxassetid://86011534796131",
	["clapperboard-text-bold"] = "rbxassetid://73477971487222",
	["clapperboard-text-bold-duotone"] = "rbxassetid://81542640635561",
	["clapperboard-text-broken"] = "rbxassetid://126585271725983",
	["clapperboard-text-line-duotone"] = "rbxassetid://96418025765355",
	["clapperboard-text-linear"] = "rbxassetid://104362019101537",
	["clapperboard-text-outline"] = "rbxassetid://123569416217139",
	["clipboard-add-bold"] = "rbxassetid://136180905417645",
	["clipboard-add-bold-duotone"] = "rbxassetid://100096363478023",
	["clipboard-add-broken"] = "rbxassetid://126223932020048",
	["clipboard-add-line-duotone"] = "rbxassetid://98477726183251",
	["clipboard-add-linear"] = "rbxassetid://92012616937213",
	["clipboard-add-outline"] = "rbxassetid://111994907608791",
	["clipboard-bold"] = "rbxassetid://91016040046438",
	["clipboard-bold-duotone"] = "rbxassetid://118659959776882",
	["clipboard-broken"] = "rbxassetid://84085270177164",
	["clipboard-check-bold"] = "rbxassetid://125586662813538",
	["clipboard-check-bold-duotone"] = "rbxassetid://86661125988064",
	["clipboard-check-broken"] = "rbxassetid://101406373716708",
	["clipboard-check-line-duotone"] = "rbxassetid://121794431704629",
	["clipboard-check-linear"] = "rbxassetid://100471340874927",
	["clipboard-check-outline"] = "rbxassetid://129578749229640",
	["clipboard-heart-bold"] = "rbxassetid://136940491369414",
	["clipboard-heart-bold-duotone"] = "rbxassetid://137086531888796",
	["clipboard-heart-broken"] = "rbxassetid://114129515778705",
	["clipboard-heart-line-duotone"] = "rbxassetid://124462541612603",
	["clipboard-heart-linear"] = "rbxassetid://72265162298931",
	["clipboard-heart-outline"] = "rbxassetid://83134916076964",
	["clipboard-line-duotone"] = "rbxassetid://122413471008147",
	["clipboard-linear"] = "rbxassetid://126887284261452",
	["clipboard-list-bold"] = "rbxassetid://109929897348568",
	["clipboard-list-bold-duotone"] = "rbxassetid://104660293760570",
	["clipboard-list-broken"] = "rbxassetid://78247272752327",
	["clipboard-list-line-duotone"] = "rbxassetid://90892145882936",
	["clipboard-list-linear"] = "rbxassetid://129736254490477",
	["clipboard-list-outline"] = "rbxassetid://134544643646568",
	["clipboard-outline"] = "rbxassetid://91260959398943",
	["clipboard-remove-bold"] = "rbxassetid://102890040722269",
	["clipboard-remove-bold-duotone"] = "rbxassetid://136140234951578",
	["clipboard-remove-broken"] = "rbxassetid://124703357459613",
	["clipboard-remove-line-duotone"] = "rbxassetid://82412136863032",
	["clipboard-remove-linear"] = "rbxassetid://94031577551857",
	["clipboard-remove-outline"] = "rbxassetid://94148898732896",
	["clipboard-text-bold"] = "rbxassetid://104672144915107",
	["clipboard-text-bold-duotone"] = "rbxassetid://140433506860265",
	["clipboard-text-broken"] = "rbxassetid://87195211770561",
	["clipboard-text-line-duotone"] = "rbxassetid://130659207066022",
	["clipboard-text-linear"] = "rbxassetid://86147882685917",
	["clipboard-text-outline"] = "rbxassetid://77208194273254",
	["clock-circle-bold"] = "rbxassetid://118979078864433",
	["clock-circle-bold-duotone"] = "rbxassetid://95579053426777",
	["clock-circle-broken"] = "rbxassetid://71644651099192",
	["clock-circle-line-duotone"] = "rbxassetid://125302605178848",
	["clock-circle-linear"] = "rbxassetid://81077347396706",
	["clock-circle-outline"] = "rbxassetid://92335178010483",
	["clock-square-bold"] = "rbxassetid://81088894794035",
	["clock-square-bold-duotone"] = "rbxassetid://121520638209619",
	["clock-square-broken"] = "rbxassetid://117786127435255",
	["clock-square-line-duotone"] = "rbxassetid://78263643433229",
	["clock-square-linear"] = "rbxassetid://82669955987884",
	["clock-square-outline"] = "rbxassetid://84694136258810",
	["close-circle-bold"] = "rbxassetid://103154043386406",
	["close-circle-bold-duotone"] = "rbxassetid://134492391307751",
	["close-circle-broken"] = "rbxassetid://74025292886708",
	["close-circle-line-duotone"] = "rbxassetid://118628655190118",
	["close-circle-linear"] = "rbxassetid://72407806393692",
	["close-circle-outline"] = "rbxassetid://86917493607188",
	["close-square-bold"] = "rbxassetid://117747448917698",
	["close-square-bold-duotone"] = "rbxassetid://105919813809369",
	["close-square-broken"] = "rbxassetid://115417323358555",
	["close-square-line-duotone"] = "rbxassetid://111995317305450",
	["close-square-linear"] = "rbxassetid://102159833218370",
	["close-square-outline"] = "rbxassetid://93858598863325",
	["closet-2-bold"] = "rbxassetid://79121792964717",
	["closet-2-bold-duotone"] = "rbxassetid://102769258249977",
	["closet-2-broken"] = "rbxassetid://99001870899139",
	["closet-2-line-duotone"] = "rbxassetid://121894260632078",
	["closet-2-linear"] = "rbxassetid://127152923210175",
	["closet-2-outline"] = "rbxassetid://134193046412353",
	["closet-bold"] = "rbxassetid://82375761095646",
	["closet-bold-duotone"] = "rbxassetid://108366633988859",
	["closet-broken"] = "rbxassetid://83589664552253",
	["closet-line-duotone"] = "rbxassetid://123100229916528",
	["closet-linear"] = "rbxassetid://83660682771127",
	["closet-outline"] = "rbxassetid://106925681273408",
	["cloud-bold"] = "rbxassetid://108575613594275",
	["cloud-bold-duotone"] = "rbxassetid://128896456902872",
	["cloud-bolt-bold"] = "rbxassetid://71224241453064",
	["cloud-bolt-bold-duotone"] = "rbxassetid://74005689475661",
	["cloud-bolt-broken"] = "rbxassetid://79422846182863",
	["cloud-bolt-line-duotone"] = "rbxassetid://127837969578072",
	["cloud-bolt-linear"] = "rbxassetid://109753005880214",
	["cloud-bolt-minimalistic-bold"] = "rbxassetid://85544269522058",
	["cloud-bolt-minimalistic-bold-duotone"] = "rbxassetid://95580249513475",
	["cloud-bolt-minimalistic-broken"] = "rbxassetid://116307477912151",
	["cloud-bolt-minimalistic-line-duotone"] = "rbxassetid://105321700651546",
	["cloud-bolt-minimalistic-linear"] = "rbxassetid://108711467113452",
	["cloud-bolt-minimalistic-outline"] = "rbxassetid://135949114963031",
	["cloud-bolt-outline"] = "rbxassetid://76336375670588",
	["cloud-broken"] = "rbxassetid://115559235294546",
	["cloud-check-bold"] = "rbxassetid://136880017504577",
	["cloud-check-bold-duotone"] = "rbxassetid://108663426307850",
	["cloud-check-broken"] = "rbxassetid://126385669506512",
	["cloud-check-line-duotone"] = "rbxassetid://140304315189404",
	["cloud-check-linear"] = "rbxassetid://128199077274951",
	["cloud-check-outline"] = "rbxassetid://109711078595447",
	["cloud-download-bold"] = "rbxassetid://95110638826999",
	["cloud-download-bold-duotone"] = "rbxassetid://107655427460678",
	["cloud-download-broken"] = "rbxassetid://116045699820525",
	["cloud-download-line-duotone"] = "rbxassetid://108823933847964",
	["cloud-download-linear"] = "rbxassetid://94772232072960",
	["cloud-download-outline"] = "rbxassetid://72084072106355",
	["cloud-file-bold"] = "rbxassetid://114219090313200",
	["cloud-file-bold-duotone"] = "rbxassetid://133801539589500",
	["cloud-file-broken"] = "rbxassetid://87110093242524",
	["cloud-file-line-duotone"] = "rbxassetid://108453652557280",
	["cloud-file-linear"] = "rbxassetid://126264448104970",
	["cloud-file-outline"] = "rbxassetid://95975913895455",
	["cloud-line-duotone"] = "rbxassetid://78822376985696",
	["cloud-linear"] = "rbxassetid://120642021685641",
	["cloud-minus-bold"] = "rbxassetid://117216213198839",
	["cloud-minus-bold-duotone"] = "rbxassetid://97203047794277",
	["cloud-minus-broken"] = "rbxassetid://79552971364873",
	["cloud-minus-line-duotone"] = "rbxassetid://108543936139096",
	["cloud-minus-linear"] = "rbxassetid://110707507670980",
	["cloud-minus-outline"] = "rbxassetid://113917225655824",
	["cloud-outline"] = "rbxassetid://79443960171489",
	["cloud-plus-bold"] = "rbxassetid://132303686006509",
	["cloud-plus-bold-duotone"] = "rbxassetid://82488146813869",
	["cloud-plus-broken"] = "rbxassetid://76517551186359",
	["cloud-plus-line-duotone"] = "rbxassetid://107558951770317",
	["cloud-plus-linear"] = "rbxassetid://98598912948463",
	["cloud-plus-outline"] = "rbxassetid://98709746801001",
	["cloud-rain-bold"] = "rbxassetid://110376108133266",
	["cloud-rain-bold-duotone"] = "rbxassetid://104500560880915",
	["cloud-rain-broken"] = "rbxassetid://131565928903144",
	["cloud-rain-line-duotone"] = "rbxassetid://109911852046842",
	["cloud-rain-linear"] = "rbxassetid://90187324726797",
	["cloud-rain-outline"] = "rbxassetid://97100962849936",
	["cloud-snowfall-bold"] = "rbxassetid://94426070651598",
	["cloud-snowfall-bold-duotone"] = "rbxassetid://123489954848168",
	["cloud-snowfall-broken"] = "rbxassetid://105460049357099",
	["cloud-snowfall-line-duotone"] = "rbxassetid://93456571334081",
	["cloud-snowfall-linear"] = "rbxassetid://112157098300732",
	["cloud-snowfall-minimalistic-bold"] = "rbxassetid://96006117954227",
	["cloud-snowfall-minimalistic-bold-duotone"] = "rbxassetid://101068216689702",
	["cloud-snowfall-minimalistic-broken"] = "rbxassetid://110272105218818",
	["cloud-snowfall-minimalistic-line-duotone"] = "rbxassetid://132293972187656",
	["cloud-snowfall-minimalistic-linear"] = "rbxassetid://71003450232314",
	["cloud-snowfall-minimalistic-outline"] = "rbxassetid://133664748944945",
	["cloud-snowfall-outline"] = "rbxassetid://92679090413888",
	["cloud-storage-bold"] = "rbxassetid://129700043644165",
	["cloud-storage-bold-duotone"] = "rbxassetid://108785793364247",
	["cloud-storage-broken"] = "rbxassetid://90423004541085",
	["cloud-storage-line-duotone"] = "rbxassetid://82015935764451",
	["cloud-storage-linear"] = "rbxassetid://119222494179607",
	["cloud-storage-outline"] = "rbxassetid://95649570453599",
	["cloud-storm-bold"] = "rbxassetid://113745543435089",
	["cloud-storm-bold-duotone"] = "rbxassetid://128479591573728",
	["cloud-storm-broken"] = "rbxassetid://131673521663983",
	["cloud-storm-line-duotone"] = "rbxassetid://121867080816453",
	["cloud-storm-linear"] = "rbxassetid://84810902098135",
	["cloud-storm-outline"] = "rbxassetid://94736342081629",
	["cloud-sun-2-bold"] = "rbxassetid://115449627128729",
	["cloud-sun-2-bold-duotone"] = "rbxassetid://127980020019903",
	["cloud-sun-2-broken"] = "rbxassetid://87719288938198",
	["cloud-sun-2-line-duotone"] = "rbxassetid://138500301419293",
	["cloud-sun-2-linear"] = "rbxassetid://127781236991755",
	["cloud-sun-2-outline"] = "rbxassetid://122389616251485",
	["cloud-sun-bold"] = "rbxassetid://83282999774503",
	["cloud-sun-bold-duotone"] = "rbxassetid://98117278227303",
	["cloud-sun-broken"] = "rbxassetid://73408795801780",
	["cloud-sun-line-duotone"] = "rbxassetid://92895630960627",
	["cloud-sun-linear"] = "rbxassetid://93611987480506",
	["cloud-sun-outline"] = "rbxassetid://74740571396747",
	["cloud-upload-bold"] = "rbxassetid://138593101904781",
	["cloud-upload-bold-duotone"] = "rbxassetid://79230957505992",
	["cloud-upload-broken"] = "rbxassetid://80305097655727",
	["cloud-upload-line-duotone"] = "rbxassetid://127478942853514",
	["cloud-upload-linear"] = "rbxassetid://131949303419310",
	["cloud-upload-outline"] = "rbxassetid://103996982458604",
	["cloud-waterdrop-bold"] = "rbxassetid://135781878918524",
	["cloud-waterdrop-bold-duotone"] = "rbxassetid://130954636370104",
	["cloud-waterdrop-broken"] = "rbxassetid://127458094660887",
	["cloud-waterdrop-line-duotone"] = "rbxassetid://136229513619913",
	["cloud-waterdrop-linear"] = "rbxassetid://129616179482675",
	["cloud-waterdrop-outline"] = "rbxassetid://103553470660739",
	["cloud-waterdrops-bold"] = "rbxassetid://80640158841131",
	["cloud-waterdrops-bold-duotone"] = "rbxassetid://124812394501989",
	["cloud-waterdrops-broken"] = "rbxassetid://85711833250828",
	["cloud-waterdrops-line-duotone"] = "rbxassetid://78043042337704",
	["cloud-waterdrops-linear"] = "rbxassetid://136782945573441",
	["cloud-waterdrops-outline"] = "rbxassetid://136203507877698",
	["clouds-bold"] = "rbxassetid://110655074990085",
	["clouds-bold-duotone"] = "rbxassetid://87424957646958",
	["clouds-broken"] = "rbxassetid://91889951278631",
	["clouds-line-duotone"] = "rbxassetid://77638340459973",
	["clouds-linear"] = "rbxassetid://106325783188792",
	["clouds-outline"] = "rbxassetid://140137709684950",
	["cloudy-moon-bold"] = "rbxassetid://96621356274700",
	["cloudy-moon-bold-duotone"] = "rbxassetid://93409587124330",
	["cloudy-moon-broken"] = "rbxassetid://138948250349350",
	["cloudy-moon-line-duotone"] = "rbxassetid://77489991981837",
	["cloudy-moon-linear"] = "rbxassetid://83013577897771",
	["cloudy-moon-outline"] = "rbxassetid://103409119071756",
	["clound-cross-bold"] = "rbxassetid://134825811343636",
	["clound-cross-bold-duotone"] = "rbxassetid://97339420929223",
	["clound-cross-broken"] = "rbxassetid://139581075946995",
	["clound-cross-line-duotone"] = "rbxassetid://94138789157830",
	["clound-cross-linear"] = "rbxassetid://127388876074658",
	["clound-cross-outline"] = "rbxassetid://75741056439829",
	["code-2-bold"] = "rbxassetid://137645011895167",
	["code-2-bold-duotone"] = "rbxassetid://99093716815253",
	["code-2-broken"] = "rbxassetid://118142548210528",
	["code-2-line-duotone"] = "rbxassetid://111502608077087",
	["code-2-linear"] = "rbxassetid://107761719517952",
	["code-2-outline"] = "rbxassetid://86892294588869",
	["code-bold"] = "rbxassetid://137231383216181",
	["code-bold-duotone"] = "rbxassetid://87477421173190",
	["code-broken"] = "rbxassetid://83985142020042",
	["code-circle-bold"] = "rbxassetid://97156044146678",
	["code-circle-bold-duotone"] = "rbxassetid://72788820997166",
	["code-circle-broken"] = "rbxassetid://140518523585372",
	["code-circle-line-duotone"] = "rbxassetid://122511578651615",
	["code-circle-linear"] = "rbxassetid://79923303118259",
	["code-circle-outline"] = "rbxassetid://79372775681994",
	["code-file-bold"] = "rbxassetid://117837330462036",
	["code-file-bold-duotone"] = "rbxassetid://80252160837681",
	["code-file-broken"] = "rbxassetid://80306494681603",
	["code-file-line-duotone"] = "rbxassetid://82701628776848",
	["code-file-linear"] = "rbxassetid://99683106045621",
	["code-file-outline"] = "rbxassetid://102524030310372",
	["code-line-duotone"] = "rbxassetid://105648634338774",
	["code-linear"] = "rbxassetid://109930570333915",
	["code-outline"] = "rbxassetid://73065550641942",
	["code-scan-bold"] = "rbxassetid://83531616308724",
	["code-scan-bold-duotone"] = "rbxassetid://136856930098172",
	["code-scan-broken"] = "rbxassetid://94087595293736",
	["code-scan-line-duotone"] = "rbxassetid://108502381381196",
	["code-scan-linear"] = "rbxassetid://96473463871009",
	["code-scan-outline"] = "rbxassetid://110871001267313",
	["code-square-bold"] = "rbxassetid://111042135639244",
	["code-square-bold-duotone"] = "rbxassetid://129495880796219",
	["code-square-broken"] = "rbxassetid://132692943019155",
	["code-square-line-duotone"] = "rbxassetid://78239786894244",
	["code-square-linear"] = "rbxassetid://130131718544415",
	["code-square-outline"] = "rbxassetid://115350744472614",
	["colour-tuneing-bold"] = "rbxassetid://79820790543002",
	["colour-tuneing-bold-duotone"] = "rbxassetid://131833976201897",
	["colour-tuneing-broken"] = "rbxassetid://110884475404047",
	["colour-tuneing-line-duotone"] = "rbxassetid://113905249556419",
	["colour-tuneing-linear"] = "rbxassetid://137075588512445",
	["colour-tuneing-outline"] = "rbxassetid://137232099567881",
	["command-bold"] = "rbxassetid://93159922068420",
	["command-bold-duotone"] = "rbxassetid://85050048205390",
	["command-broken"] = "rbxassetid://129616946081751",
	["command-line-duotone"] = "rbxassetid://74001438356243",
	["command-linear"] = "rbxassetid://136766204691147",
	["command-outline"] = "rbxassetid://73264570652834",
	["compass-big-bold"] = "rbxassetid://124869961638781",
	["compass-big-bold-duotone"] = "rbxassetid://73383740939011",
	["compass-big-broken"] = "rbxassetid://122815946213888",
	["compass-big-line-duotone"] = "rbxassetid://75378930983276",
	["compass-big-linear"] = "rbxassetid://110562608763691",
	["compass-big-outline"] = "rbxassetid://106574298145063",
	["compass-bold"] = "rbxassetid://127242665382390",
	["compass-bold-duotone"] = "rbxassetid://131939590771870",
	["compass-broken"] = "rbxassetid://103186223210441",
	["compass-line-duotone"] = "rbxassetid://94081055932673",
	["compass-linear"] = "rbxassetid://77856425511260",
	["compass-outline"] = "rbxassetid://79071127676648",
	["compass-square-bold"] = "rbxassetid://73284095554635",
	["compass-square-bold-duotone"] = "rbxassetid://75031122098155",
	["compass-square-broken"] = "rbxassetid://86044218768838",
	["compass-square-line-duotone"] = "rbxassetid://110035538777502",
	["compass-square-linear"] = "rbxassetid://84548496813882",
	["compass-square-outline"] = "rbxassetid://92267922848372",
	["condicioner-2-bold"] = "rbxassetid://112356125215271",
	["condicioner-2-bold-duotone"] = "rbxassetid://90318827798537",
	["condicioner-2-broken"] = "rbxassetid://83447615284140",
	["condicioner-2-line-duotone"] = "rbxassetid://108651222564990",
	["condicioner-2-linear"] = "rbxassetid://95628677549208",
	["condicioner-2-outline"] = "rbxassetid://127282409203282",
	["condicioner-bold"] = "rbxassetid://88254629086164",
	["condicioner-bold-duotone"] = "rbxassetid://95423803142797",
	["condicioner-broken"] = "rbxassetid://91367495657207",
	["condicioner-line-duotone"] = "rbxassetid://106048872095508",
	["condicioner-linear"] = "rbxassetid://135836039748060",
	["condicioner-outline"] = "rbxassetid://137646431444836",
	["confetti-bold"] = "rbxassetid://88722678775088",
	["confetti-bold-duotone"] = "rbxassetid://116751973403393",
	["confetti-broken"] = "rbxassetid://90957048015329",
	["confetti-line-duotone"] = "rbxassetid://117553889230965",
	["confetti-linear"] = "rbxassetid://106037009536308",
	["confetti-minimalistic-bold"] = "rbxassetid://115073951260212",
	["confetti-minimalistic-bold-duotone"] = "rbxassetid://83637136661727",
	["confetti-minimalistic-broken"] = "rbxassetid://122022678637538",
	["confetti-minimalistic-line-duotone"] = "rbxassetid://75961431719838",
	["confetti-minimalistic-linear"] = "rbxassetid://140243175919062",
	["confetti-minimalistic-outline"] = "rbxassetid://134349369884601",
	["confetti-outline"] = "rbxassetid://116871576302680",
	["confounded-circle-bold"] = "rbxassetid://118941931906260",
	["confounded-circle-bold-duotone"] = "rbxassetid://126700061579731",
	["confounded-circle-broken"] = "rbxassetid://77602777258651",
	["confounded-circle-line-duotone"] = "rbxassetid://102480921645164",
	["confounded-circle-linear"] = "rbxassetid://129074444114106",
	["confounded-circle-outline"] = "rbxassetid://131843769345899",
	["confounded-square-bold"] = "rbxassetid://74327663573532",
	["confounded-square-bold-duotone"] = "rbxassetid://83944406461050",
	["confounded-square-broken"] = "rbxassetid://107339622137272",
	["confounded-square-line-duotone"] = "rbxassetid://91486830570889",
	["confounded-square-linear"] = "rbxassetid://119671981452318",
	["confounded-square-outline"] = "rbxassetid://107222563771065",
	["copy-bold"] = "rbxassetid://107485544510830",
	["copy-bold-duotone"] = "rbxassetid://132111453165044",
	["copy-broken"] = "rbxassetid://117903219790874",
	["copy-line-duotone"] = "rbxassetid://74633137231916",
	["copy-linear"] = "rbxassetid://111224245852715",
	["copy-outline"] = "rbxassetid://83810487915409",
	["copyright-bold"] = "rbxassetid://98543286923978",
	["copyright-bold-duotone"] = "rbxassetid://118728944929042",
	["copyright-broken"] = "rbxassetid://120689454741131",
	["copyright-line-duotone"] = "rbxassetid://120171293887015",
	["copyright-linear"] = "rbxassetid://120679955550091",
	["copyright-outline"] = "rbxassetid://135848160836433",
	["corkscrew-bold"] = "rbxassetid://75063608922953",
	["corkscrew-bold-duotone"] = "rbxassetid://107661613888931",
	["corkscrew-broken"] = "rbxassetid://106535177494358",
	["corkscrew-line-duotone"] = "rbxassetid://129314792079691",
	["corkscrew-linear"] = "rbxassetid://121090556587521",
	["corkscrew-outline"] = "rbxassetid://105207741746095",
	["cosmetic-bold"] = "rbxassetid://131731033115365",
	["cosmetic-bold-duotone"] = "rbxassetid://131451442842296",
	["cosmetic-broken"] = "rbxassetid://91949877066275",
	["cosmetic-line-duotone"] = "rbxassetid://107602901802126",
	["cosmetic-linear"] = "rbxassetid://72335537727977",
	["cosmetic-outline"] = "rbxassetid://136143034149982",
	["course-down-bold"] = "rbxassetid://117677816719749",
	["course-down-bold-duotone"] = "rbxassetid://127013208094268",
	["course-down-broken"] = "rbxassetid://126796869521931",
	["course-down-line-duotone"] = "rbxassetid://95938925320412",
	["course-down-linear"] = "rbxassetid://87541808534949",
	["course-down-outline"] = "rbxassetid://87115920464432",
	["course-up-bold"] = "rbxassetid://117921035948036",
	["course-up-bold-duotone"] = "rbxassetid://119863394192405",
	["course-up-broken"] = "rbxassetid://103352489245571",
	["course-up-line-duotone"] = "rbxassetid://138642389635929",
	["course-up-linear"] = "rbxassetid://120497421130472",
	["course-up-outline"] = "rbxassetid://122755526000042",
	["cpu-bold"] = "rbxassetid://131156235725075",
	["cpu-bold-duotone"] = "rbxassetid://91019291873981",
	["cpu-bolt-bold"] = "rbxassetid://92919014193893",
	["cpu-bolt-bold-duotone"] = "rbxassetid://122854376685667",
	["cpu-bolt-broken"] = "rbxassetid://71310461741448",
	["cpu-bolt-line-duotone"] = "rbxassetid://115563890557209",
	["cpu-bolt-linear"] = "rbxassetid://117526021929404",
	["cpu-bolt-outline"] = "rbxassetid://137220938257682",
	["cpu-broken"] = "rbxassetid://120300862461432",
	["cpu-line-duotone"] = "rbxassetid://121830073831794",
	["cpu-linear"] = "rbxassetid://108057220318686",
	["cpu-outline"] = "rbxassetid://136146063326575",
	["creative-commons-bold"] = "rbxassetid://111834716132240",
	["creative-commons-bold-duotone"] = "rbxassetid://98847498593762",
	["creative-commons-broken"] = "rbxassetid://140198537043405",
	["creative-commons-line-duotone"] = "rbxassetid://97050996094286",
	["creative-commons-linear"] = "rbxassetid://121044282652392",
	["creative-commons-outline"] = "rbxassetid://139525147926272",
	["crop-bold"] = "rbxassetid://116305623512280",
	["crop-bold-duotone"] = "rbxassetid://109060350489791",
	["crop-broken"] = "rbxassetid://116053128588600",
	["crop-line-duotone"] = "rbxassetid://127506263343885",
	["crop-linear"] = "rbxassetid://121031337259927",
	["crop-minimalistic-bold"] = "rbxassetid://105158350951533",
	["crop-minimalistic-bold-duotone"] = "rbxassetid://140539903498856",
	["crop-minimalistic-broken"] = "rbxassetid://137714676995842",
	["crop-minimalistic-line-duotone"] = "rbxassetid://135785100338296",
	["crop-minimalistic-linear"] = "rbxassetid://107214143466309",
	["crop-minimalistic-outline"] = "rbxassetid://129324957475704",
	["crop-outline"] = "rbxassetid://125428074561130",
	["crown-bold"] = "rbxassetid://116760779834746",
	["crown-bold-duotone"] = "rbxassetid://103988274003121",
	["crown-broken"] = "rbxassetid://136407936096865",
	["crown-line-bold"] = "rbxassetid://131457704283344",
	["crown-line-bold-duotone"] = "rbxassetid://112540816398643",
	["crown-line-broken"] = "rbxassetid://124263734837840",
	["crown-line-duotone"] = "rbxassetid://91672412524824",
	["crown-line-line-duotone"] = "rbxassetid://108060338684675",
	["crown-line-linear"] = "rbxassetid://139687658336147",
	["crown-line-outline"] = "rbxassetid://80621536965379",
	["crown-linear"] = "rbxassetid://77828841932726",
	["crown-minimalistic-bold"] = "rbxassetid://119226611739930",
	["crown-minimalistic-bold-duotone"] = "rbxassetid://114508389368711",
	["crown-minimalistic-broken"] = "rbxassetid://120344247095419",
	["crown-minimalistic-line-duotone"] = "rbxassetid://80732396613707",
	["crown-minimalistic-linear"] = "rbxassetid://105353752558527",
	["crown-minimalistic-outline"] = "rbxassetid://131362459189956",
	["crown-outline"] = "rbxassetid://88375405140109",
	["crown-star-bold"] = "rbxassetid://137184309074044",
	["crown-star-bold-duotone"] = "rbxassetid://94822470216973",
	["crown-star-broken"] = "rbxassetid://130800975472761",
	["crown-star-line-duotone"] = "rbxassetid://104375596034225",
	["crown-star-linear"] = "rbxassetid://104848177624084",
	["crown-star-outline"] = "rbxassetid://78471265535626",
	["cup-bold"] = "rbxassetid://76713390911381",
	["cup-bold-1"] = "rbxassetid://88181752012475",
	["cup-bold-duotone"] = "rbxassetid://117151956991684",
	["cup-bold-duotone-1"] = "rbxassetid://93043034524825",
	["cup-broken"] = "rbxassetid://122813676149570",
	["cup-broken-1"] = "rbxassetid://124479247604229",
	["cup-first-bold"] = "rbxassetid://84944194486522",
	["cup-first-bold-duotone"] = "rbxassetid://108178423067196",
	["cup-first-broken"] = "rbxassetid://94815637029913",
	["cup-first-line-duotone"] = "rbxassetid://112232340338333",
	["cup-first-linear"] = "rbxassetid://100101376743925",
	["cup-first-outline"] = "rbxassetid://77713403758773",
	["cup-hot-bold"] = "rbxassetid://126345557452931",
	["cup-hot-bold-duotone"] = "rbxassetid://85818233708855",
	["cup-hot-broken"] = "rbxassetid://134993309078196",
	["cup-hot-line-duotone"] = "rbxassetid://90830103793354",
	["cup-hot-linear"] = "rbxassetid://130943615175893",
	["cup-hot-outline"] = "rbxassetid://80932619984570",
	["cup-line-duotone"] = "rbxassetid://86442976930977",
	["cup-line-duotone-1"] = "rbxassetid://136951236221327",
	["cup-linear"] = "rbxassetid://101051091422909",
	["cup-linear-1"] = "rbxassetid://114839403116043",
	["cup-music-bold"] = "rbxassetid://126100709562505",
	["cup-music-bold-duotone"] = "rbxassetid://118179005341476",
	["cup-music-broken"] = "rbxassetid://81451749063322",
	["cup-music-line-duotone"] = "rbxassetid://72302607431646",
	["cup-music-linear"] = "rbxassetid://128738947472829",
	["cup-music-outline"] = "rbxassetid://135697466317657",
	["cup-outline"] = "rbxassetid://110736788658733",
	["cup-outline-1"] = "rbxassetid://89444214223832",
	["cup-paper-bold"] = "rbxassetid://84717823163319",
	["cup-paper-bold-duotone"] = "rbxassetid://120573949246063",
	["cup-paper-broken"] = "rbxassetid://89601548648778",
	["cup-paper-line-duotone"] = "rbxassetid://76437953620238",
	["cup-paper-linear"] = "rbxassetid://111929479129834",
	["cup-paper-outline"] = "rbxassetid://135758775100187",
	["cup-star-bold"] = "rbxassetid://124495333491453",
	["cup-star-bold-duotone"] = "rbxassetid://107099402233053",
	["cup-star-broken"] = "rbxassetid://73927921474611",
	["cup-star-line-duotone"] = "rbxassetid://116335228497180",
	["cup-star-linear"] = "rbxassetid://111453583163617",
	["cup-star-outline"] = "rbxassetid://114288610238441",
	["cursor-bold"] = "rbxassetid://82682091622365",
	["cursor-bold-duotone"] = "rbxassetid://76995408522794",
	["cursor-broken"] = "rbxassetid://120967383007725",
	["cursor-line-duotone"] = "rbxassetid://81183452667624",
	["cursor-linear"] = "rbxassetid://86545848910311",
	["cursor-outline"] = "rbxassetid://74135384716602",
	["cursor-square-bold"] = "rbxassetid://90390554022785",
	["cursor-square-bold-duotone"] = "rbxassetid://127963397151089",
	["cursor-square-broken"] = "rbxassetid://125171630832447",
	["cursor-square-line-duotone"] = "rbxassetid://115712985425746",
	["cursor-square-linear"] = "rbxassetid://130999137896641",
	["cursor-square-outline"] = "rbxassetid://71294227522736",
	["danger-bold"] = "rbxassetid://112161288264181",
	["danger-bold-duotone"] = "rbxassetid://119651283722501",
	["danger-broken"] = "rbxassetid://128687045046394",
	["danger-circle-bold"] = "rbxassetid://118792892342823",
	["danger-circle-bold-duotone"] = "rbxassetid://81131105142874",
	["danger-circle-broken"] = "rbxassetid://137354149424410",
	["danger-circle-line-duotone"] = "rbxassetid://70711270393926",
	["danger-circle-linear"] = "rbxassetid://92131163777941",
	["danger-circle-outline"] = "rbxassetid://114586707089205",
	["danger-line-duotone"] = "rbxassetid://134837355174212",
	["danger-linear"] = "rbxassetid://139497643685585",
	["danger-outline"] = "rbxassetid://92302923824962",
	["danger-square-bold"] = "rbxassetid://82318061319530",
	["danger-square-bold-duotone"] = "rbxassetid://121601954649393",
	["danger-square-broken"] = "rbxassetid://104047382581324",
	["danger-square-line-duotone"] = "rbxassetid://71926324946127",
	["danger-square-linear"] = "rbxassetid://122701068528288",
	["danger-square-outline"] = "rbxassetid://126117710551626",
	["danger-triangle-bold"] = "rbxassetid://111725057016862",
	["danger-triangle-bold-duotone"] = "rbxassetid://99435569679708",
	["danger-triangle-broken"] = "rbxassetid://107859193403224",
	["danger-triangle-line-duotone"] = "rbxassetid://123727722203119",
	["danger-triangle-linear"] = "rbxassetid://84504728099562",
	["danger-triangle-outline"] = "rbxassetid://109823738696405",
	["database-bold"] = "rbxassetid://114209748010261",
	["database-bold-duotone"] = "rbxassetid://99797210152439",
	["database-broken"] = "rbxassetid://95001080101595",
	["database-line-duotone"] = "rbxassetid://107603617075287",
	["database-linear"] = "rbxassetid://82892211900244",
	["database-outline"] = "rbxassetid://123783295036985",
	["delivery-bold"] = "rbxassetid://140037605911561",
	["delivery-bold-duotone"] = "rbxassetid://79053804846791",
	["delivery-broken"] = "rbxassetid://119252775841427",
	["delivery-line-duotone"] = "rbxassetid://100046061013760",
	["delivery-linear"] = "rbxassetid://110294701228278",
	["delivery-outline"] = "rbxassetid://108619882980470",
	["devices-bold"] = "rbxassetid://124420224859502",
	["devices-bold-duotone"] = "rbxassetid://90658635493477",
	["devices-broken"] = "rbxassetid://101705886428765",
	["devices-line-duotone"] = "rbxassetid://70540744174094",
	["devices-linear"] = "rbxassetid://107337283560966",
	["devices-outline"] = "rbxassetid://132130839225164",
	["diagram-down-bold"] = "rbxassetid://125656875303554",
	["diagram-down-bold-duotone"] = "rbxassetid://86137955793423",
	["diagram-down-broken"] = "rbxassetid://94418415532457",
	["diagram-down-line-duotone"] = "rbxassetid://113949699772190",
	["diagram-down-linear"] = "rbxassetid://100539136648580",
	["diagram-down-outline"] = "rbxassetid://117440868862507",
	["diagram-up-bold"] = "rbxassetid://136990905295365",
	["diagram-up-bold-duotone"] = "rbxassetid://125748601003291",
	["diagram-up-broken"] = "rbxassetid://130806206084451",
	["diagram-up-line-duotone"] = "rbxassetid://115646138656013",
	["diagram-up-linear"] = "rbxassetid://136885197428471",
	["diagram-up-outline"] = "rbxassetid://104634481800023",
	["dialog-2-bold"] = "rbxassetid://139285095589548",
	["dialog-2-bold-duotone"] = "rbxassetid://136704464603920",
	["dialog-2-broken"] = "rbxassetid://83713147580879",
	["dialog-2-line-duotone"] = "rbxassetid://118333213198980",
	["dialog-2-linear"] = "rbxassetid://92602729629148",
	["dialog-2-outline"] = "rbxassetid://129337538032372",
	["dialog-bold"] = "rbxassetid://99959135295831",
	["dialog-bold-duotone"] = "rbxassetid://86213693537796",
	["dialog-broken"] = "rbxassetid://101216980048002",
	["dialog-line-duotone"] = "rbxassetid://92438859350409",
	["dialog-linear"] = "rbxassetid://104886023067756",
	["dialog-outline"] = "rbxassetid://73456495925407",
	["diploma-bold"] = "rbxassetid://139231126691097",
	["diploma-bold-duotone"] = "rbxassetid://116246801897922",
	["diploma-broken"] = "rbxassetid://85178037588087",
	["diploma-line-duotone"] = "rbxassetid://136962860554009",
	["diploma-linear"] = "rbxassetid://126622664475467",
	["diploma-outline"] = "rbxassetid://89014858898713",
	["diploma-verified-bold"] = "rbxassetid://130406838686147",
	["diploma-verified-bold-duotone"] = "rbxassetid://105118525477793",
	["diploma-verified-broken"] = "rbxassetid://94878648918668",
	["diploma-verified-line-duotone"] = "rbxassetid://89653205810320",
	["diploma-verified-linear"] = "rbxassetid://104458431640923",
	["diploma-verified-outline"] = "rbxassetid://124537212503002",
	["diskette-bold"] = "rbxassetid://100311085528798",
	["diskette-bold-duotone"] = "rbxassetid://131486348689723",
	["diskette-broken"] = "rbxassetid://110950484506196",
	["diskette-line-duotone"] = "rbxassetid://98759071765500",
	["diskette-linear"] = "rbxassetid://102474155591884",
	["diskette-outline"] = "rbxassetid://103932434170601",
	["dislike-bold"] = "rbxassetid://132142104138836",
	["dislike-bold-duotone"] = "rbxassetid://112583467455516",
	["dislike-broken"] = "rbxassetid://120957498806987",
	["dislike-line-duotone"] = "rbxassetid://97284912215323",
	["dislike-linear"] = "rbxassetid://90151548302891",
	["dislike-outline"] = "rbxassetid://86262823110593",
	["display-bold"] = "rbxassetid://80243112979186",
	["display-bold-duotone"] = "rbxassetid://86232405334050",
	["display-broken"] = "rbxassetid://77908122403769",
	["display-line-duotone"] = "rbxassetid://123122337038594",
	["display-linear"] = "rbxassetid://119821002798229",
	["display-outline"] = "rbxassetid://115220778184696",
	["dna-bold"] = "rbxassetid://127305757862516",
	["dna-bold-duotone"] = "rbxassetid://100749683457223",
	["dna-broken"] = "rbxassetid://106640049986946",
	["dna-line-duotone"] = "rbxassetid://127741586936233",
	["dna-linear"] = "rbxassetid://135495414466931",
	["dna-outline"] = "rbxassetid://92625926449605",
	["document-add-bold"] = "rbxassetid://85660538990593",
	["document-add-bold-duotone"] = "rbxassetid://121968451773234",
	["document-add-broken"] = "rbxassetid://101842840672551",
	["document-add-line-duotone"] = "rbxassetid://80163525907145",
	["document-add-linear"] = "rbxassetid://112635806090858",
	["document-add-outline"] = "rbxassetid://137473247410168",
	["document-bold"] = "rbxassetid://123316544392029",
	["document-bold-1"] = "rbxassetid://106321518245346",
	["document-bold-duotone"] = "rbxassetid://93554609252011",
	["document-bold-duotone-1"] = "rbxassetid://106479741245650",
	["document-broken"] = "rbxassetid://84132213205053",
	["document-broken-1"] = "rbxassetid://104124971559274",
	["document-line-duotone"] = "rbxassetid://95040216478134",
	["document-line-duotone-1"] = "rbxassetid://104967565383385",
	["document-linear"] = "rbxassetid://87480330652594",
	["document-linear-1"] = "rbxassetid://131429557615286",
	["document-medicine-bold"] = "rbxassetid://130572522666406",
	["document-medicine-bold-duotone"] = "rbxassetid://115381563689102",
	["document-medicine-broken"] = "rbxassetid://90236550221194",
	["document-medicine-line-duotone"] = "rbxassetid://110169012669419",
	["document-medicine-linear"] = "rbxassetid://82779005929278",
	["document-medicine-outline"] = "rbxassetid://134965977400880",
	["document-outline"] = "rbxassetid://89719023018490",
	["document-outline-1"] = "rbxassetid://70897942602484",
	["document-text-bold"] = "rbxassetid://128687888230039",
	["document-text-bold-duotone"] = "rbxassetid://122723665140989",
	["document-text-broken"] = "rbxassetid://104197259684208",
	["document-text-line-duotone"] = "rbxassetid://112441556279859",
	["document-text-linear"] = "rbxassetid://79199940500650",
	["document-text-outline"] = "rbxassetid://82628800588324",
	["documents-bold"] = "rbxassetid://108349883969750",
	["documents-bold-duotone"] = "rbxassetid://132097816367908",
	["documents-broken"] = "rbxassetid://109023563644748",
	["documents-line-duotone"] = "rbxassetid://113238376056933",
	["documents-linear"] = "rbxassetid://73862427430463",
	["documents-minimalistic-bold"] = "rbxassetid://81144114750181",
	["documents-minimalistic-bold-duotone"] = "rbxassetid://73538460709853",
	["documents-minimalistic-broken"] = "rbxassetid://102683477207912",
	["documents-minimalistic-line-duotone"] = "rbxassetid://130511144984870",
	["documents-minimalistic-linear"] = "rbxassetid://110874365632982",
	["documents-minimalistic-outline"] = "rbxassetid://92509545367992",
	["documents-outline"] = "rbxassetid://100832111043166",
	["dollar-bold"] = "rbxassetid://97783947612153",
	["dollar-bold-duotone"] = "rbxassetid://109115709640829",
	["dollar-broken"] = "rbxassetid://92900734471684",
	["dollar-line-duotone"] = "rbxassetid://71420735492684",
	["dollar-linear"] = "rbxassetid://138532290297611",
	["dollar-minimalistic-bold"] = "rbxassetid://127871092309095",
	["dollar-minimalistic-bold-duotone"] = "rbxassetid://80546520180170",
	["dollar-minimalistic-broken"] = "rbxassetid://125794248352904",
	["dollar-minimalistic-line-duotone"] = "rbxassetid://87185386779178",
	["dollar-minimalistic-linear"] = "rbxassetid://79436285510159",
	["dollar-minimalistic-outline"] = "rbxassetid://119604157500358",
	["dollar-outline"] = "rbxassetid://93591469789865",
	["donut-bitten-bold"] = "rbxassetid://112452617245651",
	["donut-bitten-bold-duotone"] = "rbxassetid://118049915824223",
	["donut-bitten-broken"] = "rbxassetid://115398994605264",
	["donut-bitten-line-duotone"] = "rbxassetid://89205683156662",
	["donut-bitten-linear"] = "rbxassetid://139332259998050",
	["donut-bitten-outline"] = "rbxassetid://89366591100345",
	["donut-bold"] = "rbxassetid://109027053388168",
	["donut-bold-duotone"] = "rbxassetid://132473322966942",
	["donut-broken"] = "rbxassetid://83429119675203",
	["donut-line-duotone"] = "rbxassetid://125154969652130",
	["donut-linear"] = "rbxassetid://84461075987495",
	["donut-outline"] = "rbxassetid://124792781204713",
	["double-alt-arrow-down-bold"] = "rbxassetid://110142860319495",
	["double-alt-arrow-down-bold-duotone"] = "rbxassetid://74861651965943",
	["double-alt-arrow-down-broken"] = "rbxassetid://134189036009138",
	["double-alt-arrow-down-line-duotone"] = "rbxassetid://138946115556743",
	["double-alt-arrow-down-linear"] = "rbxassetid://117516191153513",
	["double-alt-arrow-down-outline"] = "rbxassetid://93985728508595",
	["double-alt-arrow-left-bold"] = "rbxassetid://134102529597514",
	["double-alt-arrow-left-bold-duotone"] = "rbxassetid://96776692590258",
	["double-alt-arrow-left-broken"] = "rbxassetid://103217998481919",
	["double-alt-arrow-left-line-duotone"] = "rbxassetid://110620072861010",
	["double-alt-arrow-left-linear"] = "rbxassetid://126726129116939",
	["double-alt-arrow-left-outline"] = "rbxassetid://124042893711610",
	["double-alt-arrow-right-bold"] = "rbxassetid://128999993985654",
	["double-alt-arrow-right-bold-duotone"] = "rbxassetid://88880129713469",
	["double-alt-arrow-right-broken"] = "rbxassetid://110779697216712",
	["double-alt-arrow-right-line-duotone"] = "rbxassetid://82871438158949",
	["double-alt-arrow-right-linear"] = "rbxassetid://117762483117088",
	["double-alt-arrow-right-outline"] = "rbxassetid://114912566299186",
	["double-alt-arrow-up-bold"] = "rbxassetid://93701167749989",
	["double-alt-arrow-up-bold-duotone"] = "rbxassetid://109129965162120",
	["double-alt-arrow-up-broken"] = "rbxassetid://106928558821899",
	["double-alt-arrow-up-line-duotone"] = "rbxassetid://110154168390488",
	["double-alt-arrow-up-linear"] = "rbxassetid://111988073731937",
	["double-alt-arrow-up-outline"] = "rbxassetid://85675998910775",
	["download-bold"] = "rbxassetid://134000208220434",
	["download-bold-duotone"] = "rbxassetid://99042652972630",
	["download-broken"] = "rbxassetid://115651298821707",
	["download-line-duotone"] = "rbxassetid://78638876423991",
	["download-linear"] = "rbxassetid://102882499545345",
	["download-minimalistic-bold"] = "rbxassetid://89402481288235",
	["download-minimalistic-bold-duotone"] = "rbxassetid://107985210734947",
	["download-minimalistic-broken"] = "rbxassetid://114590043510413",
	["download-minimalistic-line-duotone"] = "rbxassetid://100667947579200",
	["download-minimalistic-linear"] = "rbxassetid://113502572441233",
	["download-minimalistic-outline"] = "rbxassetid://130906221276796",
	["download-outline"] = "rbxassetid://122645145224349",
	["download-square-bold"] = "rbxassetid://111797411162104",
	["download-square-bold-duotone"] = "rbxassetid://104694969402380",
	["download-square-broken"] = "rbxassetid://127965543582346",
	["download-square-line-duotone"] = "rbxassetid://98492772422072",
	["download-square-linear"] = "rbxassetid://72031667183922",
	["download-square-outline"] = "rbxassetid://116439110186803",
	["download-twice-square-bold"] = "rbxassetid://139792271820922",
	["download-twice-square-bold-duotone"] = "rbxassetid://83303592838549",
	["download-twice-square-broken"] = "rbxassetid://83744876009450",
	["download-twice-square-line-duotone"] = "rbxassetid://84555168420915",
	["download-twice-square-linear"] = "rbxassetid://136497581904980",
	["download-twice-square-outline"] = "rbxassetid://121636970008712",
	["dropper-2-bold"] = "rbxassetid://122172977394880",
	["dropper-2-bold-duotone"] = "rbxassetid://94200377440297",
	["dropper-2-broken"] = "rbxassetid://76064748312192",
	["dropper-2-line-duotone"] = "rbxassetid://109715427931374",
	["dropper-2-linear"] = "rbxassetid://126807623444991",
	["dropper-2-outline"] = "rbxassetid://130495928272642",
	["dropper-3-bold"] = "rbxassetid://124580567828410",
	["dropper-3-bold-duotone"] = "rbxassetid://105860712993635",
	["dropper-3-broken"] = "rbxassetid://108163917141635",
	["dropper-3-line-duotone"] = "rbxassetid://97217904980622",
	["dropper-3-linear"] = "rbxassetid://139426158642215",
	["dropper-3-outline"] = "rbxassetid://94573375522891",
	["dropper-bold"] = "rbxassetid://95034602778070",
	["dropper-bold-duotone"] = "rbxassetid://112860727551681",
	["dropper-broken"] = "rbxassetid://107466726897586",
	["dropper-line-duotone"] = "rbxassetid://117297385924027",
	["dropper-linear"] = "rbxassetid://138584758918074",
	["dropper-minimalistic-2-bold"] = "rbxassetid://113481866487508",
	["dropper-minimalistic-2-bold-duotone"] = "rbxassetid://136291854048143",
	["dropper-minimalistic-2-broken"] = "rbxassetid://98957518617114",
	["dropper-minimalistic-2-line-duotone"] = "rbxassetid://134940306473998",
	["dropper-minimalistic-2-linear"] = "rbxassetid://71405051205378",
	["dropper-minimalistic-2-outline"] = "rbxassetid://120335643080290",
	["dropper-minimalistic-bold"] = "rbxassetid://105304005315158",
	["dropper-minimalistic-bold-duotone"] = "rbxassetid://100025299001459",
	["dropper-minimalistic-broken"] = "rbxassetid://104884094060918",
	["dropper-minimalistic-line-duotone"] = "rbxassetid://76572669467506",
	["dropper-minimalistic-linear"] = "rbxassetid://75445207760641",
	["dropper-minimalistic-outline"] = "rbxassetid://108904854733911",
	["dropper-outline"] = "rbxassetid://118686123987958",
	["dumbbell-bold"] = "rbxassetid://99013666612743",
	["dumbbell-bold-duotone"] = "rbxassetid://138226524910516",
	["dumbbell-broken"] = "rbxassetid://116617188814102",
	["dumbbell-large-bold"] = "rbxassetid://129379737580753",
	["dumbbell-large-bold-duotone"] = "rbxassetid://72663520789849",
	["dumbbell-large-broken"] = "rbxassetid://85942392563539",
	["dumbbell-large-line-duotone"] = "rbxassetid://81921487954245",
	["dumbbell-large-linear"] = "rbxassetid://104725191095634",
	["dumbbell-large-minimalistic-bold"] = "rbxassetid://125799367645122",
	["dumbbell-large-minimalistic-bold-duotone"] = "rbxassetid://101013826041029",
	["dumbbell-large-minimalistic-broken"] = "rbxassetid://73775632762646",
	["dumbbell-large-minimalistic-line-duotone"] = "rbxassetid://102684919951180",
	["dumbbell-large-minimalistic-linear"] = "rbxassetid://117217232367047",
	["dumbbell-large-minimalistic-outline"] = "rbxassetid://98416741359048",
	["dumbbell-large-outline"] = "rbxassetid://125662618869253",
	["dumbbell-line-duotone"] = "rbxassetid://106695741510055",
	["dumbbell-linear"] = "rbxassetid://116431090545247",
	["dumbbell-outline"] = "rbxassetid://113308478125544",
	["dumbbell-small-bold"] = "rbxassetid://137874993693288",
	["dumbbell-small-bold-duotone"] = "rbxassetid://118432840389672",
	["dumbbell-small-broken"] = "rbxassetid://100242011393692",
	["dumbbell-small-line-duotone"] = "rbxassetid://127459169686528",
	["dumbbell-small-linear"] = "rbxassetid://116524699083664",
	["dumbbell-small-outline"] = "rbxassetid://88956090311221",
	["dumbbells-2-bold"] = "rbxassetid://118805487781369",
	["dumbbells-2-bold-duotone"] = "rbxassetid://99124152996359",
	["dumbbells-2-broken"] = "rbxassetid://111312449446311",
	["dumbbells-2-line-duotone"] = "rbxassetid://87587008592084",
	["dumbbells-2-linear"] = "rbxassetid://93841277441242",
	["dumbbells-2-outline"] = "rbxassetid://89636446903254",
	["dumbbells-bold"] = "rbxassetid://138680867501464",
	["dumbbells-bold-duotone"] = "rbxassetid://100253080853807",
	["dumbbells-broken"] = "rbxassetid://105995821644450",
	["dumbbells-line-duotone"] = "rbxassetid://100515319390023",
	["dumbbells-linear"] = "rbxassetid://76772278441260",
	["dumbbells-outline"] = "rbxassetid://116751740758011",
	["earth-bold"] = "rbxassetid://118828820753007",
	["earth-bold-duotone"] = "rbxassetid://72971689125862",
	["earth-broken"] = "rbxassetid://132518824958123",
	["earth-line-duotone"] = "rbxassetid://105541951907382",
	["earth-linear"] = "rbxassetid://114096061793100",
	["earth-outline"] = "rbxassetid://116304656844138",
	["electric-refueling-bold"] = "rbxassetid://84674148682167",
	["electric-refueling-linear"] = "rbxassetid://93154378934884",
	["emoji-funny-circle-bold"] = "rbxassetid://74881798923771",
	["emoji-funny-circle-bold-duotone"] = "rbxassetid://80729371131098",
	["emoji-funny-circle-broken"] = "rbxassetid://70754785311045",
	["emoji-funny-circle-line-duotone"] = "rbxassetid://123580320231128",
	["emoji-funny-circle-linear"] = "rbxassetid://140249937937630",
	["emoji-funny-circle-outline"] = "rbxassetid://132984714141620",
	["emoji-funny-square-bold"] = "rbxassetid://97591093867810",
	["emoji-funny-square-bold-duotone"] = "rbxassetid://126454622743535",
	["emoji-funny-square-broken"] = "rbxassetid://113865874540015",
	["emoji-funny-square-line-duotone"] = "rbxassetid://111689418406815",
	["emoji-funny-square-linear"] = "rbxassetid://119366033053458",
	["emoji-funny-square-outline"] = "rbxassetid://94943032229588",
	["end-call-bold"] = "rbxassetid://122558856077685",
	["end-call-bold-duotone"] = "rbxassetid://122862401101283",
	["end-call-broken"] = "rbxassetid://80637172822946",
	["end-call-line-duotone"] = "rbxassetid://72910933128195",
	["end-call-linear"] = "rbxassetid://102253973633618",
	["end-call-outline"] = "rbxassetid://85298263861166",
	["end-call-rounded-bold"] = "rbxassetid://139336956699060",
	["end-call-rounded-bold-duotone"] = "rbxassetid://100305606759804",
	["end-call-rounded-broken"] = "rbxassetid://74392219910694",
	["end-call-rounded-line-duotone"] = "rbxassetid://124983667623332",
	["end-call-rounded-linear"] = "rbxassetid://111314226747471",
	["end-call-rounded-outline"] = "rbxassetid://108386351964515",
	["eraser-bold"] = "rbxassetid://81891662012233",
	["eraser-bold-duotone"] = "rbxassetid://123903610368707",
	["eraser-broken"] = "rbxassetid://126617765244811",
	["eraser-circle-bold"] = "rbxassetid://102446186065177",
	["eraser-circle-bold-duotone"] = "rbxassetid://125977922678171",
	["eraser-circle-broken"] = "rbxassetid://127522933111933",
	["eraser-circle-line-duotone"] = "rbxassetid://113909156116055",
	["eraser-circle-linear"] = "rbxassetid://72335131334982",
	["eraser-circle-outline"] = "rbxassetid://130520044427709",
	["eraser-line-duotone"] = "rbxassetid://72209367891137",
	["eraser-linear"] = "rbxassetid://106430799834894",
	["eraser-outline"] = "rbxassetid://78782061886894",
	["eraser-square-bold"] = "rbxassetid://137934453495044",
	["eraser-square-bold-duotone"] = "rbxassetid://121474653687237",
	["eraser-square-broken"] = "rbxassetid://118780420739943",
	["eraser-square-line-duotone"] = "rbxassetid://120320661547298",
	["eraser-square-linear"] = "rbxassetid://80680054443991",
	["eraser-square-outline"] = "rbxassetid://98835206566643",
	["euro-bold"] = "rbxassetid://113440281886093",
	["euro-bold-duotone"] = "rbxassetid://113134303184294",
	["euro-broken"] = "rbxassetid://86956705502435",
	["euro-line-duotone"] = "rbxassetid://117429391978023",
	["euro-linear"] = "rbxassetid://74806316059322",
	["euro-outline"] = "rbxassetid://123731308519626",
	["exit-bold"] = "rbxassetid://72009230196343",
	["exit-bold-duotone"] = "rbxassetid://73117402515775",
	["exit-broken"] = "rbxassetid://80262278987036",
	["exit-line-duotone"] = "rbxassetid://95996943346195",
	["exit-linear"] = "rbxassetid://105821499776279",
	["exit-outline"] = "rbxassetid://129618813160886",
	["explicit-bold"] = "rbxassetid://134015297159246",
	["explicit-bold-duotone"] = "rbxassetid://98784707685794",
	["explicit-broken"] = "rbxassetid://83956243203008",
	["explicit-line-duotone"] = "rbxassetid://94508457160981",
	["explicit-linear"] = "rbxassetid://85567508251262",
	["explicit-outline"] = "rbxassetid://109799379520477",
	["export-bold"] = "rbxassetid://93612238113575",
	["export-bold-duotone"] = "rbxassetid://130238306757293",
	["export-broken"] = "rbxassetid://90660535724418",
	["export-line-duotone"] = "rbxassetid://111884642525588",
	["export-linear"] = "rbxassetid://139464289982069",
	["export-outline"] = "rbxassetid://114775860531365",
	["expressionless-circle-bold"] = "rbxassetid://83604478908797",
	["expressionless-circle-bold-duotone"] = "rbxassetid://124191905309820",
	["expressionless-circle-broken"] = "rbxassetid://122294216695084",
	["expressionless-circle-line-duotone"] = "rbxassetid://131559033390075",
	["expressionless-circle-linear"] = "rbxassetid://79005597992782",
	["expressionless-circle-outline"] = "rbxassetid://139175563067354",
	["expressionless-square-bold"] = "rbxassetid://129613755858803",
	["expressionless-square-bold-duotone"] = "rbxassetid://71759815009445",
	["expressionless-square-broken"] = "rbxassetid://134535384731342",
	["expressionless-square-line-duotone"] = "rbxassetid://105796865185611",
	["expressionless-square-linear"] = "rbxassetid://96799093958608",
	["expressionless-square-outline"] = "rbxassetid://131673734696720",
	["eye-bold"] = "rbxassetid://111781708911036",
	["eye-bold-duotone"] = "rbxassetid://81490767686611",
	["eye-broken"] = "rbxassetid://90598662321658",
	["eye-closed-bold"] = "rbxassetid://73923823679473",
	["eye-closed-bold-duotone"] = "rbxassetid://108464671443029",
	["eye-closed-broken"] = "rbxassetid://114321442980605",
	["eye-closed-line-duotone"] = "rbxassetid://80798005862698",
	["eye-closed-linear"] = "rbxassetid://101844240218072",
	["eye-closed-outline"] = "rbxassetid://125692455259053",
	["eye-line-duotone"] = "rbxassetid://110059418465428",
	["eye-linear"] = "rbxassetid://93071139016241",
	["eye-outline"] = "rbxassetid://100941689800124",
	["eye-scan-bold"] = "rbxassetid://93312767093758",
	["eye-scan-bold-duotone"] = "rbxassetid://130796688541105",
	["eye-scan-broken"] = "rbxassetid://115269945926325",
	["eye-scan-line-duotone"] = "rbxassetid://82079701331464",
	["eye-scan-linear"] = "rbxassetid://120904523330294",
	["eye-scan-outline"] = "rbxassetid://78177819776366",
	["face-scan-circle-bold"] = "rbxassetid://129962308796632",
	["face-scan-circle-bold-duotone"] = "rbxassetid://120101543559781",
	["face-scan-circle-broken"] = "rbxassetid://102951939770637",
	["face-scan-circle-line-duotone"] = "rbxassetid://129756478575958",
	["face-scan-circle-linear"] = "rbxassetid://117460966630658",
	["face-scan-circle-outline"] = "rbxassetid://116664750955861",
	["face-scan-square-bold"] = "rbxassetid://90370720213514",
	["face-scan-square-bold-duotone"] = "rbxassetid://102709417848628",
	["face-scan-square-broken"] = "rbxassetid://78002538418574",
	["face-scan-square-line-duotone"] = "rbxassetid://123428956320230",
	["face-scan-square-linear"] = "rbxassetid://97005221856225",
	["face-scan-square-outline"] = "rbxassetid://78737611908143",
	["facemask-circle-bold"] = "rbxassetid://88290637999492",
	["facemask-circle-bold-duotone"] = "rbxassetid://87278358804485",
	["facemask-circle-broken"] = "rbxassetid://112753646303602",
	["facemask-circle-line-duotone"] = "rbxassetid://99173749664196",
	["facemask-circle-linear"] = "rbxassetid://131928336240623",
	["facemask-circle-outline"] = "rbxassetid://106476611597411",
	["facemask-square-bold"] = "rbxassetid://91607748646701",
	["facemask-square-bold-duotone"] = "rbxassetid://127675222728613",
	["facemask-square-broken"] = "rbxassetid://137310697882197",
	["facemask-square-line-duotone"] = "rbxassetid://91948609424642",
	["facemask-square-linear"] = "rbxassetid://104372588341014",
	["facemask-square-outline"] = "rbxassetid://135870557293927",
	["feed-bold"] = "rbxassetid://115328363898492",
	["feed-bold-duotone"] = "rbxassetid://114340965335186",
	["feed-broken"] = "rbxassetid://83704921844879",
	["feed-line-duotone"] = "rbxassetid://137672852439675",
	["feed-linear"] = "rbxassetid://117114611876552",
	["feed-outline"] = "rbxassetid://72304181689796",
	["ferris-wheel-bold"] = "rbxassetid://80185923710401",
	["ferris-wheel-bold-duotone"] = "rbxassetid://85440526185267",
	["ferris-wheel-broken"] = "rbxassetid://118270789445126",
	["ferris-wheel-line-duotone"] = "rbxassetid://107784329973908",
	["ferris-wheel-linear"] = "rbxassetid://103271876259966",
	["ferris-wheel-outline"] = "rbxassetid://95687877593621",
	["figma-bold"] = "rbxassetid://113267603186495",
	["figma-bold-duotone"] = "rbxassetid://97180879795523",
	["figma-broken"] = "rbxassetid://97962262030939",
	["figma-file-bold"] = "rbxassetid://104470582924155",
	["figma-file-bold-duotone"] = "rbxassetid://71474085207148",
	["figma-file-broken"] = "rbxassetid://82179583011926",
	["figma-file-line-duotone"] = "rbxassetid://134326280909105",
	["figma-file-linear"] = "rbxassetid://122979171995373",
	["figma-file-outline"] = "rbxassetid://103268247305969",
	["figma-line-duotone"] = "rbxassetid://128333245071635",
	["figma-linear"] = "rbxassetid://108636940495886",
	["figma-outline"] = "rbxassetid://80331649453811",
	["file-bold"] = "rbxassetid://127490106584938",
	["file-bold-duotone"] = "rbxassetid://122853880054941",
	["file-broken"] = "rbxassetid://121379664201347",
	["file-check-bold"] = "rbxassetid://88089106708652",
	["file-check-bold-duotone"] = "rbxassetid://80004382746462",
	["file-check-broken"] = "rbxassetid://129561565970907",
	["file-check-line-duotone"] = "rbxassetid://82258349006036",
	["file-check-linear"] = "rbxassetid://102375026983236",
	["file-check-outline"] = "rbxassetid://100078989033736",
	["file-corrupted-bold"] = "rbxassetid://123534996424728",
	["file-corrupted-bold-duotone"] = "rbxassetid://114158917376730",
	["file-corrupted-broken"] = "rbxassetid://79425851527880",
	["file-corrupted-line-duotone"] = "rbxassetid://114361656123028",
	["file-corrupted-linear"] = "rbxassetid://112687346334482",
	["file-corrupted-outline"] = "rbxassetid://73646818764697",
	["file-download-bold"] = "rbxassetid://109242258818317",
	["file-download-bold-duotone"] = "rbxassetid://99649770614124",
	["file-download-broken"] = "rbxassetid://84335669795506",
	["file-download-line-duotone"] = "rbxassetid://72453849027433",
	["file-download-linear"] = "rbxassetid://116110362115369",
	["file-download-outline"] = "rbxassetid://116639865090154",
	["file-favourite-bold"] = "rbxassetid://80480987060536",
	["file-favourite-bold-duotone"] = "rbxassetid://71920660498375",
	["file-favourite-broken"] = "rbxassetid://140074594975408",
	["file-favourite-line-duotone"] = "rbxassetid://138527374567767",
	["file-favourite-linear"] = "rbxassetid://134389824303143",
	["file-favourite-outline"] = "rbxassetid://90334595757988",
	["file-left-bold"] = "rbxassetid://133611650958098",
	["file-left-bold-duotone"] = "rbxassetid://132650758943220",
	["file-left-broken"] = "rbxassetid://123768760888545",
	["file-left-line-duotone"] = "rbxassetid://136303320217772",
	["file-left-linear"] = "rbxassetid://112574106961243",
	["file-left-outline"] = "rbxassetid://85819175806157",
	["file-line-duotone"] = "rbxassetid://89003108425313",
	["file-linear"] = "rbxassetid://136816437545923",
	["file-outline"] = "rbxassetid://95781058958923",
	["file-remove-bold"] = "rbxassetid://136407677886932",
	["file-remove-bold-duotone"] = "rbxassetid://71576517801936",
	["file-remove-broken"] = "rbxassetid://94174851715099",
	["file-remove-line-duotone"] = "rbxassetid://132247033586098",
	["file-remove-linear"] = "rbxassetid://81887151019113",
	["file-remove-outline"] = "rbxassetid://140438464807412",
	["file-right-bold"] = "rbxassetid://117014199354662",
	["file-right-bold-duotone"] = "rbxassetid://132304449000158",
	["file-right-broken"] = "rbxassetid://92755775842986",
	["file-right-line-duotone"] = "rbxassetid://134691616714631",
	["file-right-linear"] = "rbxassetid://134319064922513",
	["file-right-outline"] = "rbxassetid://95640169303743",
	["file-send-bold"] = "rbxassetid://100302492978636",
	["file-send-bold-duotone"] = "rbxassetid://78574640577721",
	["file-send-broken"] = "rbxassetid://117541582441298",
	["file-send-line-duotone"] = "rbxassetid://92997630594654",
	["file-send-linear"] = "rbxassetid://70559594555652",
	["file-send-outline"] = "rbxassetid://114535220409110",
	["file-smile-bold"] = "rbxassetid://139433602139427",
	["file-smile-bold-duotone"] = "rbxassetid://91134493740328",
	["file-smile-broken"] = "rbxassetid://108933233612891",
	["file-smile-line-duotone"] = "rbxassetid://80954156361704",
	["file-smile-linear"] = "rbxassetid://110983921570635",
	["file-smile-outline"] = "rbxassetid://101566621754491",
	["file-text-bold"] = "rbxassetid://111955813704021",
	["file-text-bold-duotone"] = "rbxassetid://129678879263925",
	["file-text-broken"] = "rbxassetid://132856338857273",
	["file-text-line-duotone"] = "rbxassetid://137970501990736",
	["file-text-linear"] = "rbxassetid://93537225041770",
	["file-text-outline"] = "rbxassetid://118664926580957",
	["filter-bold"] = "rbxassetid://90067333688266",
	["filter-bold-duotone"] = "rbxassetid://81919417864319",
	["filter-broken"] = "rbxassetid://116313049286370",
	["filter-line-duotone"] = "rbxassetid://104491554909752",
	["filter-linear"] = "rbxassetid://121549568563199",
	["filter-outline"] = "rbxassetid://90208001663162",
	["filters-bold"] = "rbxassetid://84580916979375",
	["filters-bold-duotone"] = "rbxassetid://109731191301014",
	["filters-broken"] = "rbxassetid://123954174737552",
	["filters-line-duotone"] = "rbxassetid://84467459296190",
	["filters-linear"] = "rbxassetid://106668062715802",
	["filters-outline"] = "rbxassetid://136651321895364",
	["fire-bold"] = "rbxassetid://135755743158580",
	["fire-bold-duotone"] = "rbxassetid://120730595514033",
	["fire-broken"] = "rbxassetid://98810806247947",
	["fire-line-duotone"] = "rbxassetid://110139660467987",
	["fire-linear"] = "rbxassetid://95185774022524",
	["fire-minimalistic-bold"] = "rbxassetid://112705408693172",
	["fire-minimalistic-bold-duotone"] = "rbxassetid://120840967257254",
	["fire-minimalistic-broken"] = "rbxassetid://116512074703850",
	["fire-minimalistic-line-duotone"] = "rbxassetid://101100496388158",
	["fire-minimalistic-linear"] = "rbxassetid://103409933007515",
	["fire-minimalistic-outline"] = "rbxassetid://76962055371194",
	["fire-outline"] = "rbxassetid://131760015213908",
	["fire-square-bold"] = "rbxassetid://106629004615972",
	["fire-square-bold-duotone"] = "rbxassetid://79456812050945",
	["fire-square-broken"] = "rbxassetid://96831519245024",
	["fire-square-line-duotone"] = "rbxassetid://91617614653914",
	["fire-square-linear"] = "rbxassetid://102603844472804",
	["fire-square-outline"] = "rbxassetid://140237270826915",
	["flag-2-bold"] = "rbxassetid://111210658608794",
	["flag-2-bold-duotone"] = "rbxassetid://110105579107342",
	["flag-2-broken"] = "rbxassetid://96225832414166",
	["flag-2-line-duotone"] = "rbxassetid://108305838757657",
	["flag-2-linear"] = "rbxassetid://130715065578825",
	["flag-2-outline"] = "rbxassetid://103960203663144",
	["flag-bold"] = "rbxassetid://123419720240176",
	["flag-bold-duotone"] = "rbxassetid://92726472190290",
	["flag-broken"] = "rbxassetid://129524371891788",
	["flag-line-duotone"] = "rbxassetid://99849917574886",
	["flag-linear"] = "rbxassetid://78601236870633",
	["flag-outline"] = "rbxassetid://74472970542812",
	["flame-bold"] = "rbxassetid://136450031647569",
	["flame-bold-duotone"] = "rbxassetid://136978818755982",
	["flame-broken"] = "rbxassetid://124754896778718",
	["flame-line-duotone"] = "rbxassetid://102453892989041",
	["flame-linear"] = "rbxassetid://71778267927645",
	["flame-outline"] = "rbxassetid://139810272208155",
	["flash-drive-bold"] = "rbxassetid://105112605057571",
	["flash-drive-bold-duotone"] = "rbxassetid://139947137765065",
	["flash-drive-broken"] = "rbxassetid://89158655212620",
	["flash-drive-line-duotone"] = "rbxassetid://139611254141704",
	["flash-drive-linear"] = "rbxassetid://97986841834753",
	["flash-drive-outline"] = "rbxassetid://129279682789435",
	["flashlight-bold"] = "rbxassetid://124411885818533",
	["flashlight-bold-duotone"] = "rbxassetid://126645291713775",
	["flashlight-broken"] = "rbxassetid://76696974200804",
	["flashlight-line-duotone"] = "rbxassetid://101366774130221",
	["flashlight-linear"] = "rbxassetid://96074161943667",
	["flashlight-on-bold"] = "rbxassetid://126279289380499",
	["flashlight-on-bold-duotone"] = "rbxassetid://72170330002836",
	["flashlight-on-broken"] = "rbxassetid://80415231343499",
	["flashlight-on-line-duotone"] = "rbxassetid://99911728401985",
	["flashlight-on-linear"] = "rbxassetid://104327893514348",
	["flashlight-on-outline"] = "rbxassetid://79950909786359",
	["flashlight-outline"] = "rbxassetid://91084882200314",
	["flip-horizontal-bold"] = "rbxassetid://110549717309186",
	["flip-horizontal-bold-duotone"] = "rbxassetid://131754948585625",
	["flip-horizontal-broken"] = "rbxassetid://93637989956682",
	["flip-horizontal-line-duotone"] = "rbxassetid://83023498314744",
	["flip-horizontal-linear"] = "rbxassetid://73668783390192",
	["flip-horizontal-outline"] = "rbxassetid://78097432329482",
	["flip-vertical-bold"] = "rbxassetid://129757687665927",
	["flip-vertical-bold-duotone"] = "rbxassetid://118549531467275",
	["flip-vertical-broken"] = "rbxassetid://135431584884683",
	["flip-vertical-line-duotone"] = "rbxassetid://73960011761963",
	["flip-vertical-linear"] = "rbxassetid://140367751462435",
	["flip-vertical-outline"] = "rbxassetid://102639972681513",
	["floor-lamp-bold"] = "rbxassetid://138946048809299",
	["floor-lamp-bold-duotone"] = "rbxassetid://89840586921857",
	["floor-lamp-broken"] = "rbxassetid://80242166975434",
	["floor-lamp-line-duotone"] = "rbxassetid://84301529569399",
	["floor-lamp-linear"] = "rbxassetid://126921195882966",
	["floor-lamp-minimalistic-bold"] = "rbxassetid://97386447919314",
	["floor-lamp-minimalistic-bold-duotone"] = "rbxassetid://133137546289521",
	["floor-lamp-minimalistic-broken"] = "rbxassetid://86309813203594",
	["floor-lamp-minimalistic-line-duotone"] = "rbxassetid://82950059396071",
	["floor-lamp-minimalistic-linear"] = "rbxassetid://99553569615709",
	["floor-lamp-minimalistic-outline"] = "rbxassetid://81767162418320",
	["floor-lamp-outline"] = "rbxassetid://108899904310049",
	["fog-bold"] = "rbxassetid://86201042014464",
	["fog-bold-duotone"] = "rbxassetid://83434738973570",
	["fog-broken"] = "rbxassetid://104125065829661",
	["fog-line-duotone"] = "rbxassetid://84775215809149",
	["fog-linear"] = "rbxassetid://78737898359265",
	["fog-outline"] = "rbxassetid://75847541099817",
	["folder-2-bold"] = "rbxassetid://76034753816998",
	["folder-2-bold-duotone"] = "rbxassetid://72013675486996",
	["folder-2-broken"] = "rbxassetid://73550407943874",
	["folder-2-line-duotone"] = "rbxassetid://82960349607855",
	["folder-2-linear"] = "rbxassetid://81948801120502",
	["folder-2-outline"] = "rbxassetid://91971667155588",
	["folder-bold"] = "rbxassetid://101207683756324",
	["folder-bold-duotone"] = "rbxassetid://109675455501592",
	["folder-broken"] = "rbxassetid://99233272682930",
	["folder-check-bold"] = "rbxassetid://121195076002492",
	["folder-check-bold-duotone"] = "rbxassetid://131344559584322",
	["folder-check-broken"] = "rbxassetid://87261301476234",
	["folder-check-line-duotone"] = "rbxassetid://136083618819546",
	["folder-check-linear"] = "rbxassetid://74289616759166",
	["folder-check-outline"] = "rbxassetid://138504893630173",
	["folder-cloud-bold"] = "rbxassetid://88660179875500",
	["folder-cloud-bold-duotone"] = "rbxassetid://92279176090497",
	["folder-cloud-broken"] = "rbxassetid://101321459814815",
	["folder-cloud-line-duotone"] = "rbxassetid://74064084977045",
	["folder-cloud-linear"] = "rbxassetid://130161278174338",
	["folder-cloud-outline"] = "rbxassetid://72138815517371",
	["folder-error-bold"] = "rbxassetid://113312905787220",
	["folder-error-bold-duotone"] = "rbxassetid://116758034338410",
	["folder-error-broken"] = "rbxassetid://108374508062796",
	["folder-error-line-duotone"] = "rbxassetid://114808436814972",
	["folder-error-linear"] = "rbxassetid://135779214752067",
	["folder-error-outline"] = "rbxassetid://100402271545213",
	["folder-favourite-bookmark-bold"] = "rbxassetid://121951599078771",
	["folder-favourite-bookmark-bold-duotone"] = "rbxassetid://98629378712421",
	["folder-favourite-bookmark-broken"] = "rbxassetid://99901884280493",
	["folder-favourite-bookmark-line-duotone"] = "rbxassetid://70759554161871",
	["folder-favourite-bookmark-linear"] = "rbxassetid://118069435095801",
	["folder-favourite-bookmark-outline"] = "rbxassetid://110077616276963",
	["folder-favourite-star-bold"] = "rbxassetid://87073155100200",
	["folder-favourite-star-bold-duotone"] = "rbxassetid://138700955823376",
	["folder-favourite-star-broken"] = "rbxassetid://71003974718083",
	["folder-favourite-star-line-duotone"] = "rbxassetid://89573785505875",
	["folder-favourite-star-linear"] = "rbxassetid://98822090332676",
	["folder-favourite-star-outline"] = "rbxassetid://135740120171259",
	["folder-line-duotone"] = "rbxassetid://80078543711839",
	["folder-linear"] = "rbxassetid://133540230603010",
	["folder-open-bold"] = "rbxassetid://138167990621065",
	["folder-open-bold-duotone"] = "rbxassetid://110137669819578",
	["folder-open-broken"] = "rbxassetid://137300556613848",
	["folder-open-line-duotone"] = "rbxassetid://134679199505728",
	["folder-open-linear"] = "rbxassetid://97968548604083",
	["folder-open-outline"] = "rbxassetid://131398457035782",
	["folder-outline"] = "rbxassetid://71570466760550",
	["folder-path-connect-bold"] = "rbxassetid://73283047662646",
	["folder-path-connect-bold-duotone"] = "rbxassetid://127108352519964",
	["folder-path-connect-broken"] = "rbxassetid://128092646369497",
	["folder-path-connect-line-duotone"] = "rbxassetid://128507654236958",
	["folder-path-connect-linear"] = "rbxassetid://137981588947863",
	["folder-path-connect-outline"] = "rbxassetid://76610302302603",
	["folder-security-bold"] = "rbxassetid://76174163239107",
	["folder-security-bold-duotone"] = "rbxassetid://80305490594063",
	["folder-security-broken"] = "rbxassetid://76071381737999",
	["folder-security-line-duotone"] = "rbxassetid://125506509156077",
	["folder-security-linear"] = "rbxassetid://81277629390560",
	["folder-security-outline"] = "rbxassetid://74311082151203",
	["folder-with-files-bold"] = "rbxassetid://96350217047674",
	["folder-with-files-bold-duotone"] = "rbxassetid://78132869117062",
	["folder-with-files-broken"] = "rbxassetid://129714593703833",
	["folder-with-files-line-duotone"] = "rbxassetid://140013606987222",
	["folder-with-files-linear"] = "rbxassetid://93349925758029",
	["folder-with-files-outline"] = "rbxassetid://130875846696139",
	["football-bold"] = "rbxassetid://122607807171647",
	["football-bold-duotone"] = "rbxassetid://81697399108738",
	["football-broken"] = "rbxassetid://97556904616246",
	["football-line-duotone"] = "rbxassetid://79674142110580",
	["football-linear"] = "rbxassetid://73568432086297",
	["football-outline"] = "rbxassetid://110184628766740",
	["forbidden-bold"] = "rbxassetid://123202692288656",
	["forbidden-bold-duotone"] = "rbxassetid://93232864941770",
	["forbidden-broken"] = "rbxassetid://110720691033293",
	["forbidden-circle-bold"] = "rbxassetid://98190469889558",
	["forbidden-circle-bold-duotone"] = "rbxassetid://80078846265829",
	["forbidden-circle-broken"] = "rbxassetid://128069193745215",
	["forbidden-circle-line-duotone"] = "rbxassetid://75671910312019",
	["forbidden-circle-linear"] = "rbxassetid://128023452454157",
	["forbidden-circle-outline"] = "rbxassetid://84861114034441",
	["forbidden-line-duotone"] = "rbxassetid://135133215411121",
	["forbidden-linear"] = "rbxassetid://138160997444693",
	["forbidden-outline"] = "rbxassetid://92689685745085",
	["forward-2-bold"] = "rbxassetid://92800823328814",
	["forward-2-bold-duotone"] = "rbxassetid://137084737342196",
	["forward-2-broken"] = "rbxassetid://84356540465938",
	["forward-2-line-duotone"] = "rbxassetid://131629718773592",
	["forward-2-linear"] = "rbxassetid://87550599180519",
	["forward-2-outline"] = "rbxassetid://108153931276512",
	["forward-bold"] = "rbxassetid://121582467778484",
	["forward-bold-1"] = "rbxassetid://98969859039111",
	["forward-bold-duotone"] = "rbxassetid://98310550635612",
	["forward-bold-duotone-1"] = "rbxassetid://131111404978401",
	["forward-broken"] = "rbxassetid://81625748703201",
	["forward-broken-1"] = "rbxassetid://84961449525156",
	["forward-line-duotone"] = "rbxassetid://121667420252541",
	["forward-line-duotone-1"] = "rbxassetid://95000885125732",
	["forward-linear"] = "rbxassetid://104444830463659",
	["forward-linear-1"] = "rbxassetid://96484120599878",
	["forward-outline"] = "rbxassetid://123683470135739",
	["forward-outline-1"] = "rbxassetid://138008713514481",
	["fridge-bold"] = "rbxassetid://78081212880695",
	["fridge-bold-duotone"] = "rbxassetid://74929535765297",
	["fridge-broken"] = "rbxassetid://118224557576708",
	["fridge-line-duotone"] = "rbxassetid://90749563307856",
	["fridge-linear"] = "rbxassetid://81752504422048",
	["fridge-outline"] = "rbxassetid://83909972803389",
	["fuel-bold"] = "rbxassetid://95119712808078",
	["fuel-bold-duotone"] = "rbxassetid://126044668014660",
	["fuel-broken"] = "rbxassetid://135265642104919",
	["fuel-line-duotone"] = "rbxassetid://70790618993739",
	["fuel-linear"] = "rbxassetid://86971466989648",
	["fuel-outline"] = "rbxassetid://105581292273169",
	["full-screen-bold"] = "rbxassetid://70733270904537",
	["full-screen-bold-duotone"] = "rbxassetid://105756560330252",
	["full-screen-broken"] = "rbxassetid://95233158787946",
	["full-screen-circle-bold"] = "rbxassetid://118761949672681",
	["full-screen-circle-bold-duotone"] = "rbxassetid://127422695800815",
	["full-screen-circle-broken"] = "rbxassetid://123079462536349",
	["full-screen-circle-line-duotone"] = "rbxassetid://132088379214967",
	["full-screen-circle-linear"] = "rbxassetid://85225840666402",
	["full-screen-circle-outline"] = "rbxassetid://107311552137756",
	["full-screen-line-duotone"] = "rbxassetid://112691787095183",
	["full-screen-linear"] = "rbxassetid://104180878539489",
	["full-screen-outline"] = "rbxassetid://73771914509632",
	["full-screen-square-bold"] = "rbxassetid://120424617549682",
	["full-screen-square-bold-duotone"] = "rbxassetid://116511824472503",
	["full-screen-square-broken"] = "rbxassetid://105263524414718",
	["full-screen-square-line-duotone"] = "rbxassetid://76406960532300",
	["full-screen-square-linear"] = "rbxassetid://71372997970722",
	["full-screen-square-outline"] = "rbxassetid://108134048999365",
	["gallery-add-bold"] = "rbxassetid://119169548043101",
	["gallery-add-bold-duotone"] = "rbxassetid://81847526929607",
	["gallery-add-broken"] = "rbxassetid://91142470926201",
	["gallery-add-line-duotone"] = "rbxassetid://104078992765022",
	["gallery-add-linear"] = "rbxassetid://75630074806443",
	["gallery-add-outline"] = "rbxassetid://101763359021051",
	["gallery-bold"] = "rbxassetid://107115824920780",
	["gallery-bold-duotone"] = "rbxassetid://82681919913181",
	["gallery-broken"] = "rbxassetid://106317895319066",
	["gallery-check-bold"] = "rbxassetid://95370122750252",
	["gallery-check-bold-duotone"] = "rbxassetid://97998832305180",
	["gallery-check-broken"] = "rbxassetid://80301779949883",
	["gallery-check-line-duotone"] = "rbxassetid://98504779704744",
	["gallery-check-linear"] = "rbxassetid://134990498714014",
	["gallery-check-outline"] = "rbxassetid://124035543080345",
	["gallery-circle-bold"] = "rbxassetid://98291804743618",
	["gallery-circle-bold-duotone"] = "rbxassetid://108806814671042",
	["gallery-circle-broken"] = "rbxassetid://117951568396033",
	["gallery-circle-line-duotone"] = "rbxassetid://93766811594444",
	["gallery-circle-linear"] = "rbxassetid://82459191597373",
	["gallery-circle-outline"] = "rbxassetid://119195783933364",
	["gallery-download-bold"] = "rbxassetid://74039459113922",
	["gallery-download-bold-duotone"] = "rbxassetid://121570308336400",
	["gallery-download-broken"] = "rbxassetid://106333010524331",
	["gallery-download-line-duotone"] = "rbxassetid://122322703761359",
	["gallery-download-linear"] = "rbxassetid://86076915875384",
	["gallery-download-outline"] = "rbxassetid://86353008195728",
	["gallery-edit-bold"] = "rbxassetid://131296755160748",
	["gallery-edit-bold-duotone"] = "rbxassetid://99075681624837",
	["gallery-edit-broken"] = "rbxassetid://79860688472974",
	["gallery-edit-line-duotone"] = "rbxassetid://103504316580779",
	["gallery-edit-linear"] = "rbxassetid://122227774742108",
	["gallery-edit-outline"] = "rbxassetid://117205343596173",
	["gallery-favourite-bold"] = "rbxassetid://80866000511556",
	["gallery-favourite-bold-duotone"] = "rbxassetid://110325779904748",
	["gallery-favourite-broken"] = "rbxassetid://127532570916674",
	["gallery-favourite-line-duotone"] = "rbxassetid://85421223027504",
	["gallery-favourite-linear"] = "rbxassetid://90300368074000",
	["gallery-favourite-outline"] = "rbxassetid://70849095469055",
	["gallery-line-duotone"] = "rbxassetid://81988234745684",
	["gallery-linear"] = "rbxassetid://91661210588833",
	["gallery-minimalistic-bold"] = "rbxassetid://111677697640953",
	["gallery-minimalistic-bold-duotone"] = "rbxassetid://135527488953456",
	["gallery-minimalistic-broken"] = "rbxassetid://71148757050340",
	["gallery-minimalistic-line-duotone"] = "rbxassetid://79231913806058",
	["gallery-minimalistic-linear"] = "rbxassetid://109316186175476",
	["gallery-minimalistic-outline"] = "rbxassetid://82693743487964",
	["gallery-outline"] = "rbxassetid://83918797510658",
	["gallery-remove-bold"] = "rbxassetid://121381327348902",
	["gallery-remove-bold-duotone"] = "rbxassetid://81015198409590",
	["gallery-remove-broken"] = "rbxassetid://86530994131794",
	["gallery-remove-line-duotone"] = "rbxassetid://79326141383314",
	["gallery-remove-linear"] = "rbxassetid://126531264157741",
	["gallery-remove-outline"] = "rbxassetid://70776749787189",
	["gallery-round-bold"] = "rbxassetid://93521842678616",
	["gallery-round-bold-duotone"] = "rbxassetid://125402320169739",
	["gallery-round-broken"] = "rbxassetid://108787002114551",
	["gallery-round-line-duotone"] = "rbxassetid://120970364249713",
	["gallery-round-linear"] = "rbxassetid://123195208843344",
	["gallery-round-outline"] = "rbxassetid://87925611886627",
	["gallery-send-bold"] = "rbxassetid://83644025804536",
	["gallery-send-bold-duotone"] = "rbxassetid://130828190219982",
	["gallery-send-broken"] = "rbxassetid://108993879268015",
	["gallery-send-line-duotone"] = "rbxassetid://136871739861852",
	["gallery-send-linear"] = "rbxassetid://102651831583247",
	["gallery-send-outline"] = "rbxassetid://137228741546389",
	["gallery-wide-bold"] = "rbxassetid://111039930907780",
	["gallery-wide-bold-duotone"] = "rbxassetid://84544452458042",
	["gallery-wide-broken"] = "rbxassetid://72717388478777",
	["gallery-wide-line-duotone"] = "rbxassetid://94473963077801",
	["gallery-wide-linear"] = "rbxassetid://121924902113738",
	["gallery-wide-outline"] = "rbxassetid://84966330183511",
	["gameboy-bold"] = "rbxassetid://112631387612132",
	["gameboy-bold-duotone"] = "rbxassetid://85852565388590",
	["gameboy-broken"] = "rbxassetid://116795818694116",
	["gameboy-line-duotone"] = "rbxassetid://103512532814435",
	["gameboy-linear"] = "rbxassetid://125410862617155",
	["gameboy-outline"] = "rbxassetid://70914876965098",
	["gamepad-bold"] = "rbxassetid://132228762224767",
	["gamepad-bold-duotone"] = "rbxassetid://85250259365028",
	["gamepad-broken"] = "rbxassetid://133577631686614",
	["gamepad-charge-bold"] = "rbxassetid://82289031849218",
	["gamepad-charge-bold-duotone"] = "rbxassetid://101286594437885",
	["gamepad-charge-broken"] = "rbxassetid://124442155613671",
	["gamepad-charge-line-duotone"] = "rbxassetid://133353919210179",
	["gamepad-charge-linear"] = "rbxassetid://130869822388107",
	["gamepad-charge-outline"] = "rbxassetid://102134404500189",
	["gamepad-line-duotone"] = "rbxassetid://73945620574799",
	["gamepad-linear"] = "rbxassetid://81369494519380",
	["gamepad-minimalistic-bold"] = "rbxassetid://107922917997811",
	["gamepad-minimalistic-bold-duotone"] = "rbxassetid://88269068636348",
	["gamepad-minimalistic-broken"] = "rbxassetid://117941932261341",
	["gamepad-minimalistic-line-duotone"] = "rbxassetid://102413964042984",
	["gamepad-minimalistic-linear"] = "rbxassetid://96780029971540",
	["gamepad-minimalistic-outline"] = "rbxassetid://118228187233233",
	["gamepad-no-charge-bold"] = "rbxassetid://100739827942723",
	["gamepad-no-charge-bold-duotone"] = "rbxassetid://130800516256976",
	["gamepad-no-charge-broken"] = "rbxassetid://101660704243772",
	["gamepad-no-charge-line-duotone"] = "rbxassetid://104661250621308",
	["gamepad-no-charge-linear"] = "rbxassetid://73643991100284",
	["gamepad-no-charge-outline"] = "rbxassetid://105820255502122",
	["gamepad-old-bold"] = "rbxassetid://110201467031230",
	["gamepad-old-bold-duotone"] = "rbxassetid://109797307321783",
	["gamepad-old-broken"] = "rbxassetid://81056028480056",
	["gamepad-old-line-duotone"] = "rbxassetid://92840485976886",
	["gamepad-old-linear"] = "rbxassetid://91888898609964",
	["gamepad-old-outline"] = "rbxassetid://110342096118561",
	["gamepad-outline"] = "rbxassetid://81820688031052",
	["garage-bold"] = "rbxassetid://106033136962094",
	["garage-linear"] = "rbxassetid://100611748153748",
	["gas-station-bold"] = "rbxassetid://86311898446535",
	["gas-station-linear"] = "rbxassetid://123118673162239",
	["ghost-bold"] = "rbxassetid://98147715916360",
	["ghost-bold-duotone"] = "rbxassetid://128767328538056",
	["ghost-broken"] = "rbxassetid://104896350313628",
	["ghost-line-duotone"] = "rbxassetid://113563936751484",
	["ghost-linear"] = "rbxassetid://112335376597752",
	["ghost-outline"] = "rbxassetid://91380515776100",
	["ghost-smile-bold"] = "rbxassetid://103118938315507",
	["ghost-smile-bold-duotone"] = "rbxassetid://81281566325629",
	["ghost-smile-broken"] = "rbxassetid://118654882311966",
	["ghost-smile-line-duotone"] = "rbxassetid://83529170869839",
	["ghost-smile-linear"] = "rbxassetid://106634857323028",
	["ghost-smile-outline"] = "rbxassetid://120497010434861",
	["gift-bold"] = "rbxassetid://134626236985841",
	["gift-bold-duotone"] = "rbxassetid://94213582340427",
	["gift-broken"] = "rbxassetid://71952291980298",
	["gift-line-duotone"] = "rbxassetid://92275665332065",
	["gift-linear"] = "rbxassetid://118925298273739",
	["gift-outline"] = "rbxassetid://125602314688801",
	["glasses-bold"] = "rbxassetid://77968854251869",
	["glasses-bold-duotone"] = "rbxassetid://104986463536326",
	["glasses-broken"] = "rbxassetid://117446666523602",
	["glasses-line-duotone"] = "rbxassetid://75552792503008",
	["glasses-linear"] = "rbxassetid://134381277068262",
	["glasses-outline"] = "rbxassetid://100761103590411",
	["global-bold"] = "rbxassetid://139419629866911",
	["global-bold-duotone"] = "rbxassetid://93280439986430",
	["global-broken"] = "rbxassetid://79619165356726",
	["global-line-duotone"] = "rbxassetid://138555227646958",
	["global-linear"] = "rbxassetid://105120698264677",
	["global-outline"] = "rbxassetid://83739807750028",
	["globus-bold"] = "rbxassetid://87049589839481",
	["globus-bold-duotone"] = "rbxassetid://104756292957488",
	["globus-broken"] = "rbxassetid://114906835945761",
	["globus-line-duotone"] = "rbxassetid://113480803567619",
	["globus-linear"] = "rbxassetid://109582883926706",
	["globus-outline"] = "rbxassetid://77357309765330",
	["golf-bold"] = "rbxassetid://98322149458809",
	["golf-bold-duotone"] = "rbxassetid://96987546864373",
	["golf-broken"] = "rbxassetid://136741209691499",
	["golf-line-duotone"] = "rbxassetid://106646400058414",
	["golf-linear"] = "rbxassetid://134629085191114",
	["golf-outline"] = "rbxassetid://123163219222093",
	["gps-bold"] = "rbxassetid://96477729873448",
	["gps-bold-duotone"] = "rbxassetid://129614782938741",
	["gps-broken"] = "rbxassetid://124106823603356",
	["gps-line-duotone"] = "rbxassetid://90983916099227",
	["gps-linear"] = "rbxassetid://116024945164366",
	["gps-outline"] = "rbxassetid://100449361271335",
	["graph-bold"] = "rbxassetid://97211064230719",
	["graph-bold-duotone"] = "rbxassetid://134952990274193",
	["graph-broken"] = "rbxassetid://125396840697025",
	["graph-down-bold"] = "rbxassetid://85357519277962",
	["graph-down-bold-duotone"] = "rbxassetid://124247612376908",
	["graph-down-broken"] = "rbxassetid://70750219548574",
	["graph-down-line-duotone"] = "rbxassetid://134524545111602",
	["graph-down-linear"] = "rbxassetid://124212549191550",
	["graph-down-new-bold"] = "rbxassetid://126282065399172",
	["graph-down-new-bold-duotone"] = "rbxassetid://123355496606822",
	["graph-down-new-broken"] = "rbxassetid://131772673601239",
	["graph-down-new-line-duotone"] = "rbxassetid://71087922708904",
	["graph-down-new-linear"] = "rbxassetid://125159931174035",
	["graph-down-new-outline"] = "rbxassetid://139572418496788",
	["graph-down-outline"] = "rbxassetid://131058851811169",
	["graph-line-duotone"] = "rbxassetid://111954495228629",
	["graph-linear"] = "rbxassetid://86210645840391",
	["graph-new-bold"] = "rbxassetid://85786914748675",
	["graph-new-bold-duotone"] = "rbxassetid://132183814974132",
	["graph-new-broken"] = "rbxassetid://124997266837822",
	["graph-new-line-duotone"] = "rbxassetid://111300462456929",
	["graph-new-linear"] = "rbxassetid://127845248715903",
	["graph-new-outline"] = "rbxassetid://80529006506718",
	["graph-new-up-bold"] = "rbxassetid://93250207296556",
	["graph-new-up-bold-duotone"] = "rbxassetid://124165646167824",
	["graph-new-up-broken"] = "rbxassetid://100054222614708",
	["graph-new-up-line-duotone"] = "rbxassetid://102279702924109",
	["graph-new-up-linear"] = "rbxassetid://136775022719826",
	["graph-new-up-outline"] = "rbxassetid://132018083056970",
	["graph-outline"] = "rbxassetid://126915097278049",
	["graph-up-bold"] = "rbxassetid://133545790231682",
	["graph-up-bold-duotone"] = "rbxassetid://100304081642269",
	["graph-up-broken"] = "rbxassetid://96054676198399",
	["graph-up-line-duotone"] = "rbxassetid://114590119396797",
	["graph-up-linear"] = "rbxassetid://89249183744402",
	["graph-up-outline"] = "rbxassetid://76772571966994",
	["hamburger-menu-bold"] = "rbxassetid://79473109809580",
	["hamburger-menu-bold-duotone"] = "rbxassetid://118519251600018",
	["hamburger-menu-broken"] = "rbxassetid://76160566875171",
	["hamburger-menu-line-duotone"] = "rbxassetid://127170436666442",
	["hamburger-menu-linear"] = "rbxassetid://79119755625892",
	["hamburger-menu-outline"] = "rbxassetid://101118075751604",
	["hand-heart-bold"] = "rbxassetid://130716318062267",
	["hand-heart-linear"] = "rbxassetid://102314752003538",
	["hand-money-bold"] = "rbxassetid://75640944758219",
	["hand-money-linear"] = "rbxassetid://133642774671836",
	["hand-pills-bold"] = "rbxassetid://127850574287384",
	["hand-pills-linear"] = "rbxassetid://72720572428053",
	["hand-shake-bold"] = "rbxassetid://108947571035632",
	["hand-shake-linear"] = "rbxassetid://93488778032327",
	["hand-stars-bold"] = "rbxassetid://77864301483163",
	["hand-stars-linear"] = "rbxassetid://72643549512304",
	["hanger-2-bold"] = "rbxassetid://127952312462409",
	["hanger-2-bold-duotone"] = "rbxassetid://79287404491130",
	["hanger-2-broken"] = "rbxassetid://88465301789670",
	["hanger-2-line-duotone"] = "rbxassetid://133743118320617",
	["hanger-2-linear"] = "rbxassetid://113139331771976",
	["hanger-2-outline"] = "rbxassetid://118887767020739",
	["hanger-bold"] = "rbxassetid://121629637423486",
	["hanger-bold-duotone"] = "rbxassetid://79208930489790",
	["hanger-broken"] = "rbxassetid://121651233390046",
	["hanger-line-duotone"] = "rbxassetid://97931742009139",
	["hanger-linear"] = "rbxassetid://126953212274062",
	["hanger-outline"] = "rbxassetid://131017196616194",
	["hashtag-bold"] = "rbxassetid://107142548785326",
	["hashtag-bold-duotone"] = "rbxassetid://77863976534325",
	["hashtag-broken"] = "rbxassetid://128069989381021",
	["hashtag-chat-bold"] = "rbxassetid://80437575983407",
	["hashtag-chat-bold-duotone"] = "rbxassetid://139020999867631",
	["hashtag-chat-broken"] = "rbxassetid://78712179403933",
	["hashtag-chat-line-duotone"] = "rbxassetid://115850803176723",
	["hashtag-chat-linear"] = "rbxassetid://118464443613134",
	["hashtag-chat-outline"] = "rbxassetid://87659483376157",
	["hashtag-circle-bold"] = "rbxassetid://77446982417735",
	["hashtag-circle-bold-duotone"] = "rbxassetid://94654869397313",
	["hashtag-circle-broken"] = "rbxassetid://130009754970947",
	["hashtag-circle-line-duotone"] = "rbxassetid://122846143503830",
	["hashtag-circle-linear"] = "rbxassetid://107197670508125",
	["hashtag-circle-outline"] = "rbxassetid://110794560266086",
	["hashtag-line-duotone"] = "rbxassetid://79744746124995",
	["hashtag-linear"] = "rbxassetid://111588117563713",
	["hashtag-outline"] = "rbxassetid://113845381450488",
	["hashtag-square-bold"] = "rbxassetid://103351344998670",
	["hashtag-square-bold-duotone"] = "rbxassetid://102379879708801",
	["hashtag-square-broken"] = "rbxassetid://90009625567002",
	["hashtag-square-line-duotone"] = "rbxassetid://78845243054354",
	["hashtag-square-linear"] = "rbxassetid://112095670346630",
	["hashtag-square-outline"] = "rbxassetid://124027606244623",
	["headphones-round-bold"] = "rbxassetid://128280382670309",
	["headphones-round-bold-duotone"] = "rbxassetid://113158510821310",
	["headphones-round-broken"] = "rbxassetid://132662598762599",
	["headphones-round-line-duotone"] = "rbxassetid://138194384715395",
	["headphones-round-linear"] = "rbxassetid://111065196256263",
	["headphones-round-outline"] = "rbxassetid://107854155554692",
	["headphones-round-sound-bold"] = "rbxassetid://100766574538440",
	["headphones-round-sound-bold-duotone"] = "rbxassetid://98688614729013",
	["headphones-round-sound-broken"] = "rbxassetid://90166439814045",
	["headphones-round-sound-line-duotone"] = "rbxassetid://91966150804036",
	["headphones-round-sound-linear"] = "rbxassetid://127189345504390",
	["headphones-round-sound-outline"] = "rbxassetid://78588901844797",
	["headphones-square-bold"] = "rbxassetid://78135331232845",
	["headphones-square-bold-duotone"] = "rbxassetid://135547766762978",
	["headphones-square-broken"] = "rbxassetid://83624957714381",
	["headphones-square-line-duotone"] = "rbxassetid://122098348226786",
	["headphones-square-linear"] = "rbxassetid://140592739462882",
	["headphones-square-outline"] = "rbxassetid://80775987318629",
	["headphones-square-sound-bold"] = "rbxassetid://124380127559063",
	["headphones-square-sound-bold-duotone"] = "rbxassetid://72337311038266",
	["headphones-square-sound-broken"] = "rbxassetid://127322782387973",
	["headphones-square-sound-line-duotone"] = "rbxassetid://115616956286157",
	["headphones-square-sound-linear"] = "rbxassetid://106752413307821",
	["headphones-square-sound-outline"] = "rbxassetid://80614903386391",
	["health-bold"] = "rbxassetid://139029626825956",
	["health-bold-duotone"] = "rbxassetid://88565833545580",
	["health-broken"] = "rbxassetid://127767224416240",
	["health-line-duotone"] = "rbxassetid://100509668072110",
	["health-linear"] = "rbxassetid://121945365967664",
	["health-outline"] = "rbxassetid://136287060298224",
	["heart-angle-bold"] = "rbxassetid://134542484641582",
	["heart-angle-bold-duotone"] = "rbxassetid://121839146993535",
	["heart-angle-broken"] = "rbxassetid://120293258593074",
	["heart-angle-line-duotone"] = "rbxassetid://89272909526182",
	["heart-angle-linear"] = "rbxassetid://73254298299319",
	["heart-angle-outline"] = "rbxassetid://117951045608239",
	["heart-bold"] = "rbxassetid://119572392737590",
	["heart-bold-duotone"] = "rbxassetid://104108932969149",
	["heart-broken"] = "rbxassetid://130408576568774",
	["heart-broken-bold"] = "rbxassetid://117389905375092",
	["heart-broken-bold-duotone"] = "rbxassetid://116232375895566",
	["heart-broken-broken"] = "rbxassetid://86131790495117",
	["heart-broken-line-duotone"] = "rbxassetid://93822036141159",
	["heart-broken-linear"] = "rbxassetid://116205971765120",
	["heart-broken-outline"] = "rbxassetid://84867116008833",
	["heart-line-duotone"] = "rbxassetid://86457467281421",
	["heart-linear"] = "rbxassetid://113645798637763",
	["heart-lock-bold"] = "rbxassetid://74134825079392",
	["heart-lock-bold-duotone"] = "rbxassetid://113260873502920",
	["heart-lock-broken"] = "rbxassetid://101792595060860",
	["heart-lock-line-duotone"] = "rbxassetid://81532301515221",
	["heart-lock-linear"] = "rbxassetid://128828262982418",
	["heart-lock-outline"] = "rbxassetid://73777444560854",
	["heart-outline"] = "rbxassetid://95051301697671",
	["heart-pulse-2-bold"] = "rbxassetid://86416022263141",
	["heart-pulse-2-bold-duotone"] = "rbxassetid://125871787761327",
	["heart-pulse-2-broken"] = "rbxassetid://115582451731861",
	["heart-pulse-2-line-duotone"] = "rbxassetid://81862168659265",
	["heart-pulse-2-linear"] = "rbxassetid://121668034285404",
	["heart-pulse-2-outline"] = "rbxassetid://111432239738647",
	["heart-pulse-bold"] = "rbxassetid://95037082144393",
	["heart-pulse-bold-duotone"] = "rbxassetid://112914835530248",
	["heart-pulse-broken"] = "rbxassetid://110430508107459",
	["heart-pulse-line-duotone"] = "rbxassetid://134682597902102",
	["heart-pulse-linear"] = "rbxassetid://113820167383020",
	["heart-pulse-outline"] = "rbxassetid://123091796263451",
	["heart-shine-bold"] = "rbxassetid://73693161433363",
	["heart-shine-bold-duotone"] = "rbxassetid://99130270693702",
	["heart-shine-broken"] = "rbxassetid://91879501225879",
	["heart-shine-line-duotone"] = "rbxassetid://118090143426466",
	["heart-shine-linear"] = "rbxassetid://93662062674474",
	["heart-shine-outline"] = "rbxassetid://88869364974433",
	["heart-unlock-bold"] = "rbxassetid://109726686524974",
	["heart-unlock-bold-duotone"] = "rbxassetid://90776776169662",
	["heart-unlock-broken"] = "rbxassetid://127101052426330",
	["heart-unlock-line-duotone"] = "rbxassetid://130529119300641",
	["heart-unlock-linear"] = "rbxassetid://83690964994138",
	["heart-unlock-outline"] = "rbxassetid://133721424734318",
	["hearts-bold"] = "rbxassetid://93869078516452",
	["hearts-bold-duotone"] = "rbxassetid://72943674270006",
	["hearts-broken"] = "rbxassetid://119451232696113",
	["hearts-line-duotone"] = "rbxassetid://108071789976218",
	["hearts-linear"] = "rbxassetid://107657606223227",
	["hearts-outline"] = "rbxassetid://138881727937010",
	["help-bold"] = "rbxassetid://74549672827568",
	["help-bold-duotone"] = "rbxassetid://110612368446156",
	["help-broken"] = "rbxassetid://112724423725922",
	["help-line-duotone"] = "rbxassetid://105448252078232",
	["help-linear"] = "rbxassetid://91283854526238",
	["help-outline"] = "rbxassetid://70529738750281",
	["high-definition-bold"] = "rbxassetid://80838009750190",
	["high-definition-bold-duotone"] = "rbxassetid://76066522924649",
	["high-definition-broken"] = "rbxassetid://112696352653514",
	["high-definition-line-duotone"] = "rbxassetid://71195689764940",
	["high-definition-linear"] = "rbxassetid://94322182612743",
	["high-definition-outline"] = "rbxassetid://97316863455833",
	["high-quality-bold"] = "rbxassetid://137403273802579",
	["high-quality-bold-duotone"] = "rbxassetid://140080144600407",
	["high-quality-broken"] = "rbxassetid://100129656134220",
	["high-quality-line-duotone"] = "rbxassetid://135101762643465",
	["high-quality-linear"] = "rbxassetid://85413812610822",
	["high-quality-outline"] = "rbxassetid://107863099179413",
	["hiking-bold"] = "rbxassetid://82931610763804",
	["hiking-bold-duotone"] = "rbxassetid://121144500828784",
	["hiking-broken"] = "rbxassetid://85601551919962",
	["hiking-line-duotone"] = "rbxassetid://104406571588952",
	["hiking-linear"] = "rbxassetid://83665127021537",
	["hiking-minimalistic-bold"] = "rbxassetid://136348686208306",
	["hiking-minimalistic-bold-duotone"] = "rbxassetid://105701833454684",
	["hiking-minimalistic-broken"] = "rbxassetid://112593930871657",
	["hiking-minimalistic-line-duotone"] = "rbxassetid://89265858463800",
	["hiking-minimalistic-linear"] = "rbxassetid://103694269108611",
	["hiking-minimalistic-outline"] = "rbxassetid://130672309331903",
	["hiking-outline"] = "rbxassetid://95973286169521",
	["hiking-round-bold"] = "rbxassetid://98000809158973",
	["hiking-round-bold-duotone"] = "rbxassetid://129537168513885",
	["hiking-round-broken"] = "rbxassetid://111104538874440",
	["hiking-round-line-duotone"] = "rbxassetid://132799318539117",
	["hiking-round-linear"] = "rbxassetid://119436892182615",
	["hiking-round-outline"] = "rbxassetid://121534681034132",
	["history-2-bold"] = "rbxassetid://119156111252056",
	["history-2-bold-duotone"] = "rbxassetid://93391717017311",
	["history-2-broken"] = "rbxassetid://72633773265866",
	["history-2-line-duotone"] = "rbxassetid://82765900860823",
	["history-2-linear"] = "rbxassetid://118323344428679",
	["history-2-outline"] = "rbxassetid://107754364682279",
	["history-3-bold"] = "rbxassetid://102058567061813",
	["history-3-bold-duotone"] = "rbxassetid://96779665394761",
	["history-3-broken"] = "rbxassetid://102719279067942",
	["history-3-line-duotone"] = "rbxassetid://130527068840995",
	["history-3-linear"] = "rbxassetid://72374742008547",
	["history-3-outline"] = "rbxassetid://82847919291777",
	["history-bold"] = "rbxassetid://97353417492391",
	["history-bold-duotone"] = "rbxassetid://80548168520886",
	["history-broken"] = "rbxassetid://133317136532561",
	["history-line-duotone"] = "rbxassetid://120872468237174",
	["history-linear"] = "rbxassetid://106761166048606",
	["history-outline"] = "rbxassetid://94056872406465",
	["home-2-bold"] = "rbxassetid://117906088481880",
	["home-2-bold-duotone"] = "rbxassetid://85202485209619",
	["home-2-broken"] = "rbxassetid://100535740254809",
	["home-2-line-duotone"] = "rbxassetid://84659329722128",
	["home-2-linear"] = "rbxassetid://113192541185690",
	["home-2-outline"] = "rbxassetid://100004093448148",
	["home-add-angle-bold"] = "rbxassetid://120045039719252",
	["home-add-angle-bold-duotone"] = "rbxassetid://128279879608378",
	["home-add-angle-broken"] = "rbxassetid://103522177983264",
	["home-add-angle-line-duotone"] = "rbxassetid://94451738203957",
	["home-add-angle-linear"] = "rbxassetid://90421449615117",
	["home-add-angle-outline"] = "rbxassetid://98560889031828",
	["home-add-bold"] = "rbxassetid://117995122988574",
	["home-add-bold-duotone"] = "rbxassetid://73100605130883",
	["home-add-broken"] = "rbxassetid://76928440909503",
	["home-add-line-duotone"] = "rbxassetid://113533636220299",
	["home-add-linear"] = "rbxassetid://122427506572604",
	["home-add-outline"] = "rbxassetid://70650785386547",
	["home-angle-2-bold"] = "rbxassetid://83857918016474",
	["home-angle-2-bold-duotone"] = "rbxassetid://108944915560942",
	["home-angle-2-broken"] = "rbxassetid://93239181546256",
	["home-angle-2-line-duotone"] = "rbxassetid://81818122673611",
	["home-angle-2-linear"] = "rbxassetid://111640162884727",
	["home-angle-2-outline"] = "rbxassetid://75395259457470",
	["home-angle-bold"] = "rbxassetid://138932921214460",
	["home-angle-bold-duotone"] = "rbxassetid://80510404120545",
	["home-angle-broken"] = "rbxassetid://105861811245048",
	["home-angle-line-duotone"] = "rbxassetid://118010521168477",
	["home-angle-linear"] = "rbxassetid://84652926620929",
	["home-angle-outline"] = "rbxassetid://109971354763713",
	["home-bold"] = "rbxassetid://110908061043900",
	["home-bold-1"] = "rbxassetid://117550358732194",
	["home-bold-duotone"] = "rbxassetid://110952130589954",
	["home-broken"] = "rbxassetid://122851197219945",
	["home-line-duotone"] = "rbxassetid://133782282469602",
	["home-linear"] = "rbxassetid://111419679114665",
	["home-linear-1"] = "rbxassetid://118103981564484",
	["home-outline"] = "rbxassetid://105998061854466",
	["home-smile-angle-bold"] = "rbxassetid://100747143305761",
	["home-smile-angle-bold-duotone"] = "rbxassetid://96663893378656",
	["home-smile-angle-broken"] = "rbxassetid://106588435427560",
	["home-smile-angle-line-duotone"] = "rbxassetid://75379092896089",
	["home-smile-angle-linear"] = "rbxassetid://78266306397603",
	["home-smile-angle-outline"] = "rbxassetid://106681767905607",
	["home-smile-bold"] = "rbxassetid://87523684474921",
	["home-smile-bold-duotone"] = "rbxassetid://70623994357805",
	["home-smile-broken"] = "rbxassetid://126545050980646",
	["home-smile-line-duotone"] = "rbxassetid://73851539411179",
	["home-smile-linear"] = "rbxassetid://94291163808976",
	["home-smile-outline"] = "rbxassetid://132622757885004",
	["home-wi-fi-angle-bold"] = "rbxassetid://132404171071568",
	["home-wi-fi-angle-bold-duotone"] = "rbxassetid://72909667825397",
	["home-wi-fi-angle-broken"] = "rbxassetid://103286656289263",
	["home-wi-fi-angle-line-duotone"] = "rbxassetid://93103769789755",
	["home-wi-fi-angle-linear"] = "rbxassetid://75304271438336",
	["home-wi-fi-angle-outline"] = "rbxassetid://131334252495293",
	["home-wi-fi-bold"] = "rbxassetid://125675624043794",
	["home-wi-fi-bold-duotone"] = "rbxassetid://93428621836213",
	["home-wi-fi-broken"] = "rbxassetid://93800984027877",
	["home-wi-fi-line-duotone"] = "rbxassetid://97687536118398",
	["home-wi-fi-linear"] = "rbxassetid://106026512949363",
	["home-wi-fi-outline"] = "rbxassetid://115721395580124",
	["hospital-bold"] = "rbxassetid://119261943878093",
	["hospital-linear"] = "rbxassetid://93327636639216",
	["hourglass-bold"] = "rbxassetid://97468116462119",
	["hourglass-bold-duotone"] = "rbxassetid://95424509694761",
	["hourglass-broken"] = "rbxassetid://92218412589494",
	["hourglass-line-bold"] = "rbxassetid://94077487038206",
	["hourglass-line-bold-duotone"] = "rbxassetid://89127693898077",
	["hourglass-line-broken"] = "rbxassetid://79417001213649",
	["hourglass-line-duotone"] = "rbxassetid://98752362126278",
	["hourglass-line-line-duotone"] = "rbxassetid://124971749487137",
	["hourglass-line-linear"] = "rbxassetid://100933071986279",
	["hourglass-line-outline"] = "rbxassetid://132596765606272",
	["hourglass-linear"] = "rbxassetid://73119276842388",
	["hourglass-outline"] = "rbxassetid://83636730223985",
	["i-phone-bold"] = "rbxassetid://115103457868482",
	["i-phone-bold-duotone"] = "rbxassetid://136663132448847",
	["i-phone-broken"] = "rbxassetid://91601430081041",
	["i-phone-line-duotone"] = "rbxassetid://119732829551909",
	["i-phone-linear"] = "rbxassetid://126618533832651",
	["i-phone-outline"] = "rbxassetid://131918414382895",
	["import-bold"] = "rbxassetid://94955686787672",
	["import-bold-duotone"] = "rbxassetid://115017814345146",
	["import-broken"] = "rbxassetid://75023527347068",
	["import-line-duotone"] = "rbxassetid://78384430987784",
	["import-linear"] = "rbxassetid://117800135689429",
	["import-outline"] = "rbxassetid://82566962927963",
	["inbox-archive-bold"] = "rbxassetid://100304044661400",
	["inbox-archive-bold-duotone"] = "rbxassetid://84438065994736",
	["inbox-archive-broken"] = "rbxassetid://94069479740608",
	["inbox-archive-line-duotone"] = "rbxassetid://94829953833047",
	["inbox-archive-linear"] = "rbxassetid://84158272601597",
	["inbox-archive-outline"] = "rbxassetid://127916003332285",
	["inbox-bold"] = "rbxassetid://136217097965233",
	["inbox-bold-duotone"] = "rbxassetid://113924240450174",
	["inbox-broken"] = "rbxassetid://92506033121162",
	["inbox-in-bold"] = "rbxassetid://130124951048332",
	["inbox-in-bold-duotone"] = "rbxassetid://97313694365965",
	["inbox-in-broken"] = "rbxassetid://106365380482121",
	["inbox-in-line-duotone"] = "rbxassetid://121658766327375",
	["inbox-in-linear"] = "rbxassetid://130335606962080",
	["inbox-in-outline"] = "rbxassetid://107457409500804",
	["inbox-line-bold"] = "rbxassetid://74954329094178",
	["inbox-line-bold-duotone"] = "rbxassetid://139696329493878",
	["inbox-line-broken"] = "rbxassetid://107194240587057",
	["inbox-line-duotone"] = "rbxassetid://99006040722597",
	["inbox-line-line-duotone"] = "rbxassetid://87639741212312",
	["inbox-line-linear"] = "rbxassetid://86714873274852",
	["inbox-line-outline"] = "rbxassetid://108705897319285",
	["inbox-linear"] = "rbxassetid://98204672268426",
	["inbox-out-bold"] = "rbxassetid://134100020984116",
	["inbox-out-bold-duotone"] = "rbxassetid://106204183213085",
	["inbox-out-broken"] = "rbxassetid://126732008814931",
	["inbox-out-line-duotone"] = "rbxassetid://129450809508146",
	["inbox-out-linear"] = "rbxassetid://127772877604634",
	["inbox-out-outline"] = "rbxassetid://128249712009340",
	["inbox-outline"] = "rbxassetid://82550530823327",
	["inbox-unread-bold"] = "rbxassetid://75549440169195",
	["inbox-unread-bold-duotone"] = "rbxassetid://87771052812423",
	["inbox-unread-broken"] = "rbxassetid://126329076125436",
	["inbox-unread-line-duotone"] = "rbxassetid://75338004082757",
	["inbox-unread-linear"] = "rbxassetid://120151023621869",
	["inbox-unread-outline"] = "rbxassetid://110259633640398",
	["incognito-bold"] = "rbxassetid://80542702049291",
	["incognito-bold-duotone"] = "rbxassetid://85341918034790",
	["incognito-broken"] = "rbxassetid://121807055701331",
	["incognito-line-duotone"] = "rbxassetid://90962820654926",
	["incognito-linear"] = "rbxassetid://118972936019473",
	["incognito-outline"] = "rbxassetid://92382184841069",
	["incoming-call-bold"] = "rbxassetid://98467559903476",
	["incoming-call-bold-duotone"] = "rbxassetid://116204957020463",
	["incoming-call-broken"] = "rbxassetid://113796223187961",
	["incoming-call-line-duotone"] = "rbxassetid://79855726203059",
	["incoming-call-linear"] = "rbxassetid://79983128357549",
	["incoming-call-outline"] = "rbxassetid://122985913486022",
	["incoming-call-rounded-bold"] = "rbxassetid://116052533683978",
	["incoming-call-rounded-bold-duotone"] = "rbxassetid://71574491882655",
	["incoming-call-rounded-broken"] = "rbxassetid://109980342242359",
	["incoming-call-rounded-line-duotone"] = "rbxassetid://85467887046836",
	["incoming-call-rounded-linear"] = "rbxassetid://131110545679092",
	["incoming-call-rounded-outline"] = "rbxassetid://106864795840875",
	["infinity-bold"] = "rbxassetid://104195103286648",
	["infinity-bold-duotone"] = "rbxassetid://126947465536062",
	["infinity-broken"] = "rbxassetid://116270366886322",
	["infinity-line-duotone"] = "rbxassetid://72722143693951",
	["infinity-linear"] = "rbxassetid://117206303421154",
	["infinity-outline"] = "rbxassetid://91293318677346",
	["info-circle-bold"] = "rbxassetid://94529541997278",
	["info-circle-bold-duotone"] = "rbxassetid://103428026269268",
	["info-circle-broken"] = "rbxassetid://80946544201767",
	["info-circle-line-duotone"] = "rbxassetid://139564117775418",
	["info-circle-linear"] = "rbxassetid://91217256024624",
	["info-circle-outline"] = "rbxassetid://86292259585105",
	["info-square-bold"] = "rbxassetid://104423298306796",
	["info-square-bold-duotone"] = "rbxassetid://130397227563794",
	["info-square-broken"] = "rbxassetid://123420858602730",
	["info-square-line-duotone"] = "rbxassetid://95442077169953",
	["info-square-linear"] = "rbxassetid://73058260745682",
	["info-square-outline"] = "rbxassetid://87415284996335",
	["jar-of-pills-2-bold"] = "rbxassetid://132651755818837",
	["jar-of-pills-2-bold-duotone"] = "rbxassetid://77975002299873",
	["jar-of-pills-2-broken"] = "rbxassetid://124405372795866",
	["jar-of-pills-2-line-duotone"] = "rbxassetid://129956057597200",
	["jar-of-pills-2-linear"] = "rbxassetid://121473611013330",
	["jar-of-pills-2-outline"] = "rbxassetid://131043277628736",
	["jar-of-pills-bold"] = "rbxassetid://103950091083076",
	["jar-of-pills-bold-duotone"] = "rbxassetid://81416298949064",
	["jar-of-pills-broken"] = "rbxassetid://74169270935023",
	["jar-of-pills-line-duotone"] = "rbxassetid://105282957487470",
	["jar-of-pills-linear"] = "rbxassetid://118506580402974",
	["jar-of-pills-outline"] = "rbxassetid://72722892879328",
	["key-bold"] = "rbxassetid://93569468678423",
	["key-bold-duotone"] = "rbxassetid://107418774101235",
	["key-broken"] = "rbxassetid://97657391900645",
	["key-line-duotone"] = "rbxassetid://122428799194111",
	["key-linear"] = "rbxassetid://134625746131089",
	["key-minimalistic-2-bold"] = "rbxassetid://79096393495440",
	["key-minimalistic-2-bold-duotone"] = "rbxassetid://107932037699405",
	["key-minimalistic-2-broken"] = "rbxassetid://90630769893665",
	["key-minimalistic-2-line-duotone"] = "rbxassetid://82452464655609",
	["key-minimalistic-2-linear"] = "rbxassetid://126208371941248",
	["key-minimalistic-2-outline"] = "rbxassetid://120489847862095",
	["key-minimalistic-bold"] = "rbxassetid://133574953255757",
	["key-minimalistic-bold-duotone"] = "rbxassetid://82175402496674",
	["key-minimalistic-broken"] = "rbxassetid://70885761466452",
	["key-minimalistic-line-duotone"] = "rbxassetid://132490064181888",
	["key-minimalistic-linear"] = "rbxassetid://126455954362779",
	["key-minimalistic-outline"] = "rbxassetid://97362201925714",
	["key-minimalistic-square-2-bold"] = "rbxassetid://96035142453800",
	["key-minimalistic-square-2-bold-duotone"] = "rbxassetid://102302314794181",
	["key-minimalistic-square-2-broken"] = "rbxassetid://87850779939409",
	["key-minimalistic-square-2-line-duotone"] = "rbxassetid://71690653297466",
	["key-minimalistic-square-2-linear"] = "rbxassetid://129165714601456",
	["key-minimalistic-square-2-outline"] = "rbxassetid://105451863182561",
	["key-minimalistic-square-3-bold"] = "rbxassetid://137963276929413",
	["key-minimalistic-square-3-bold-duotone"] = "rbxassetid://94646321906508",
	["key-minimalistic-square-3-broken"] = "rbxassetid://131544122857227",
	["key-minimalistic-square-3-line-duotone"] = "rbxassetid://121072539001046",
	["key-minimalistic-square-3-linear"] = "rbxassetid://100134059395367",
	["key-minimalistic-square-3-outline"] = "rbxassetid://111602860784056",
	["key-minimalistic-square-bold"] = "rbxassetid://116865300484698",
	["key-minimalistic-square-bold-duotone"] = "rbxassetid://125254813904107",
	["key-minimalistic-square-broken"] = "rbxassetid://92202440771025",
	["key-minimalistic-square-line-duotone"] = "rbxassetid://127460498040993",
	["key-minimalistic-square-linear"] = "rbxassetid://135213637113180",
	["key-minimalistic-square-outline"] = "rbxassetid://112793130776817",
	["key-outline"] = "rbxassetid://120276566974152",
	["key-square-2-bold"] = "rbxassetid://90069226177359",
	["key-square-2-bold-duotone"] = "rbxassetid://132380125475218",
	["key-square-2-broken"] = "rbxassetid://126108224520531",
	["key-square-2-line-duotone"] = "rbxassetid://120924967569030",
	["key-square-2-linear"] = "rbxassetid://136752658021999",
	["key-square-2-outline"] = "rbxassetid://86803014547146",
	["key-square-bold"] = "rbxassetid://140300865739042",
	["key-square-bold-duotone"] = "rbxassetid://135617676881066",
	["key-square-broken"] = "rbxassetid://103306638956685",
	["key-square-line-duotone"] = "rbxassetid://129031908465119",
	["key-square-linear"] = "rbxassetid://85271706011668",
	["key-square-outline"] = "rbxassetid://135407698958253",
	["keyboard-bold"] = "rbxassetid://140087399831489",
	["keyboard-bold-duotone"] = "rbxassetid://129703290115714",
	["keyboard-broken"] = "rbxassetid://82460154562185",
	["keyboard-line-duotone"] = "rbxassetid://138571081396787",
	["keyboard-linear"] = "rbxassetid://113055385729412",
	["keyboard-outline"] = "rbxassetid://126341137700036",
	["kick-scooter-bold"] = "rbxassetid://77337311538937",
	["kick-scooter-linear"] = "rbxassetid://126157640930562",
	["ladle-bold"] = "rbxassetid://76281632345463",
	["ladle-bold-duotone"] = "rbxassetid://93177501221343",
	["ladle-broken"] = "rbxassetid://85675705789323",
	["ladle-line-duotone"] = "rbxassetid://138712076237748",
	["ladle-linear"] = "rbxassetid://129957351227761",
	["ladle-outline"] = "rbxassetid://73555969817235",
	["lamp-bold"] = "rbxassetid://79510744607245",
	["lamp-bold-duotone"] = "rbxassetid://119773169769589",
	["lamp-broken"] = "rbxassetid://120113681153484",
	["lamp-line-duotone"] = "rbxassetid://137619375265444",
	["lamp-linear"] = "rbxassetid://121715608207125",
	["lamp-outline"] = "rbxassetid://121897238032658",
	["laptop-2-bold"] = "rbxassetid://83146254210014",
	["laptop-2-bold-duotone"] = "rbxassetid://73255631634579",
	["laptop-2-broken"] = "rbxassetid://118499194042967",
	["laptop-2-line-duotone"] = "rbxassetid://81697175916572",
	["laptop-2-linear"] = "rbxassetid://133468672724706",
	["laptop-2-outline"] = "rbxassetid://122983327344341",
	["laptop-3-bold"] = "rbxassetid://108781585715333",
	["laptop-3-bold-duotone"] = "rbxassetid://112626138234212",
	["laptop-3-broken"] = "rbxassetid://140248725817705",
	["laptop-3-line-duotone"] = "rbxassetid://93236330672468",
	["laptop-3-linear"] = "rbxassetid://98675796548102",
	["laptop-3-outline"] = "rbxassetid://131330885244960",
	["laptop-bold"] = "rbxassetid://71947327712110",
	["laptop-bold-duotone"] = "rbxassetid://73811467108735",
	["laptop-broken"] = "rbxassetid://130756907410415",
	["laptop-line-duotone"] = "rbxassetid://134768708461835",
	["laptop-linear"] = "rbxassetid://138211509439239",
	["laptop-minimalistic-bold"] = "rbxassetid://74400581500001",
	["laptop-minimalistic-bold-duotone"] = "rbxassetid://94913706969284",
	["laptop-minimalistic-broken"] = "rbxassetid://105178978192855",
	["laptop-minimalistic-line-duotone"] = "rbxassetid://71347700218089",
	["laptop-minimalistic-linear"] = "rbxassetid://106975681296497",
	["laptop-minimalistic-outline"] = "rbxassetid://78775249567479",
	["laptop-outline"] = "rbxassetid://89734260341146",
	["layers-bold"] = "rbxassetid://76370553090551",
	["layers-bold-duotone"] = "rbxassetid://112417372273558",
	["layers-broken"] = "rbxassetid://100255412898194",
	["layers-line-duotone"] = "rbxassetid://75496740534328",
	["layers-linear"] = "rbxassetid://101145518715776",
	["layers-minimalistic-bold"] = "rbxassetid://112408985270064",
	["layers-minimalistic-bold-duotone"] = "rbxassetid://77317311620588",
	["layers-minimalistic-broken"] = "rbxassetid://105728528447333",
	["layers-minimalistic-line-duotone"] = "rbxassetid://96920402063089",
	["layers-minimalistic-linear"] = "rbxassetid://133312354266097",
	["layers-minimalistic-outline"] = "rbxassetid://135289161522927",
	["layers-outline"] = "rbxassetid://114728407987106",
	["leaf-bold"] = "rbxassetid://121283616337277",
	["leaf-bold-duotone"] = "rbxassetid://76019999639576",
	["leaf-broken"] = "rbxassetid://135014634634478",
	["leaf-line-duotone"] = "rbxassetid://107427557085982",
	["leaf-linear"] = "rbxassetid://72725988750510",
	["leaf-outline"] = "rbxassetid://122718324851712",
	["letter-bold"] = "rbxassetid://97695461226778",
	["letter-bold-duotone"] = "rbxassetid://93916962452911",
	["letter-broken"] = "rbxassetid://110384614005383",
	["letter-line-duotone"] = "rbxassetid://116313259221992",
	["letter-linear"] = "rbxassetid://98487415930615",
	["letter-opened-bold"] = "rbxassetid://100795825334889",
	["letter-opened-bold-duotone"] = "rbxassetid://74610401205460",
	["letter-opened-broken"] = "rbxassetid://82500446617262",
	["letter-opened-line-duotone"] = "rbxassetid://88992869599579",
	["letter-opened-linear"] = "rbxassetid://88031939707868",
	["letter-opened-outline"] = "rbxassetid://72729436324509",
	["letter-outline"] = "rbxassetid://133554998601253",
	["letter-unread-bold"] = "rbxassetid://122970067011164",
	["letter-unread-bold-duotone"] = "rbxassetid://83635567117870",
	["letter-unread-broken"] = "rbxassetid://79187554532507",
	["letter-unread-line-duotone"] = "rbxassetid://124334601863332",
	["letter-unread-linear"] = "rbxassetid://75993614543165",
	["letter-unread-outline"] = "rbxassetid://108664970775267",
	["library-bold"] = "rbxassetid://129335697992755",
	["library-bold-duotone"] = "rbxassetid://120424904137395",
	["library-broken"] = "rbxassetid://86310050631797",
	["library-line-duotone"] = "rbxassetid://135801819572905",
	["library-linear"] = "rbxassetid://96836309640241",
	["library-outline"] = "rbxassetid://84632746680137",
	["lightbulb-bold"] = "rbxassetid://115038153659889",
	["lightbulb-bold-duotone"] = "rbxassetid://139994416384358",
	["lightbulb-bolt-bold"] = "rbxassetid://110944734577584",
	["lightbulb-bolt-bold-duotone"] = "rbxassetid://121584436441698",
	["lightbulb-bolt-broken"] = "rbxassetid://119296641306259",
	["lightbulb-bolt-line-duotone"] = "rbxassetid://70625664541690",
	["lightbulb-bolt-linear"] = "rbxassetid://87585645904755",
	["lightbulb-bolt-outline"] = "rbxassetid://85701839951992",
	["lightbulb-broken"] = "rbxassetid://76260976048775",
	["lightbulb-line-duotone"] = "rbxassetid://85868301467056",
	["lightbulb-linear"] = "rbxassetid://108320101739147",
	["lightbulb-minimalistic-bold"] = "rbxassetid://116487573327398",
	["lightbulb-minimalistic-bold-duotone"] = "rbxassetid://75736376574362",
	["lightbulb-minimalistic-broken"] = "rbxassetid://82630638075639",
	["lightbulb-minimalistic-line-duotone"] = "rbxassetid://130103142177870",
	["lightbulb-minimalistic-linear"] = "rbxassetid://122335513269522",
	["lightbulb-minimalistic-outline"] = "rbxassetid://92749107808191",
	["lightbulb-outline"] = "rbxassetid://129358162373289",
	["lightning-bold"] = "rbxassetid://89278362360178",
	["lightning-bold-duotone"] = "rbxassetid://94156080974945",
	["lightning-broken"] = "rbxassetid://84160856819197",
	["lightning-line-duotone"] = "rbxassetid://139365162950104",
	["lightning-linear"] = "rbxassetid://98289464495631",
	["lightning-outline"] = "rbxassetid://100029894809281",
	["like-bold"] = "rbxassetid://92774442572396",
	["like-bold-duotone"] = "rbxassetid://103394417556622",
	["like-broken"] = "rbxassetid://99635481427733",
	["like-line-duotone"] = "rbxassetid://101578188025677",
	["like-linear"] = "rbxassetid://93108209287179",
	["like-outline"] = "rbxassetid://118921629286639",
	["link-bold"] = "rbxassetid://71038734318580",
	["link-bold-duotone"] = "rbxassetid://72006204990285",
	["link-broken"] = "rbxassetid://96554127469375",
	["link-broken-bold"] = "rbxassetid://120022598023679",
	["link-broken-bold-duotone"] = "rbxassetid://109523688344825",
	["link-broken-broken"] = "rbxassetid://85558035350677",
	["link-broken-line-duotone"] = "rbxassetid://130438257222559",
	["link-broken-linear"] = "rbxassetid://109902624509141",
	["link-broken-minimalistic-bold"] = "rbxassetid://108137121204402",
	["link-broken-minimalistic-bold-duotone"] = "rbxassetid://111459765741730",
	["link-broken-minimalistic-broken"] = "rbxassetid://106545558982252",
	["link-broken-minimalistic-line-duotone"] = "rbxassetid://118103260070599",
	["link-broken-minimalistic-linear"] = "rbxassetid://128649480019080",
	["link-broken-minimalistic-outline"] = "rbxassetid://76679326709428",
	["link-broken-outline"] = "rbxassetid://77465703090651",
	["link-circle-bold"] = "rbxassetid://75912193654076",
	["link-circle-bold-duotone"] = "rbxassetid://110558126466490",
	["link-circle-broken"] = "rbxassetid://88389259663465",
	["link-circle-line-duotone"] = "rbxassetid://89358101700658",
	["link-circle-linear"] = "rbxassetid://101675935979902",
	["link-circle-outline"] = "rbxassetid://82231966342646",
	["link-line-duotone"] = "rbxassetid://75921684805902",
	["link-linear"] = "rbxassetid://98269530128338",
	["link-minimalistic-2-bold"] = "rbxassetid://73371793592887",
	["link-minimalistic-2-bold-duotone"] = "rbxassetid://75793695431687",
	["link-minimalistic-2-broken"] = "rbxassetid://81065134505437",
	["link-minimalistic-2-line-duotone"] = "rbxassetid://138941730272221",
	["link-minimalistic-2-linear"] = "rbxassetid://128752318540649",
	["link-minimalistic-2-outline"] = "rbxassetid://131299740022120",
	["link-minimalistic-bold"] = "rbxassetid://90998085196725",
	["link-minimalistic-bold-duotone"] = "rbxassetid://124563966988179",
	["link-minimalistic-broken"] = "rbxassetid://93489670355314",
	["link-minimalistic-line-duotone"] = "rbxassetid://95883913521347",
	["link-minimalistic-linear"] = "rbxassetid://103400824023369",
	["link-minimalistic-outline"] = "rbxassetid://114164675023193",
	["link-outline"] = "rbxassetid://95589629325178",
	["link-round-angle-bold"] = "rbxassetid://100204314620474",
	["link-round-angle-bold-duotone"] = "rbxassetid://140071567085514",
	["link-round-angle-broken"] = "rbxassetid://119613029666073",
	["link-round-angle-line-duotone"] = "rbxassetid://116259958886417",
	["link-round-angle-linear"] = "rbxassetid://102140072312729",
	["link-round-angle-outline"] = "rbxassetid://114255328783751",
	["link-round-bold"] = "rbxassetid://91263312996877",
	["link-round-bold-duotone"] = "rbxassetid://84967339033820",
	["link-round-broken"] = "rbxassetid://137215759228504",
	["link-round-line-duotone"] = "rbxassetid://91262707448122",
	["link-round-linear"] = "rbxassetid://138163687446265",
	["link-round-outline"] = "rbxassetid://98858295685603",
	["link-square-bold"] = "rbxassetid://138720591143154",
	["link-square-bold-duotone"] = "rbxassetid://81703838465866",
	["link-square-broken"] = "rbxassetid://107186979446611",
	["link-square-line-duotone"] = "rbxassetid://111055212934390",
	["link-square-linear"] = "rbxassetid://82907837732179",
	["link-square-outline"] = "rbxassetid://129377943583913",
	["list-1-bold"] = "rbxassetid://77829614179818",
	["list-1-bold-duotone"] = "rbxassetid://125943209047840",
	["list-1-broken"] = "rbxassetid://118376560075928",
	["list-1-line-duotone"] = "rbxassetid://130434580178796",
	["list-1-linear"] = "rbxassetid://76478134384638",
	["list-1-outline"] = "rbxassetid://125449886494716",
	["list-arrow-down-bold"] = "rbxassetid://100524319044924",
	["list-arrow-down-bold-duotone"] = "rbxassetid://100519458735895",
	["list-arrow-down-broken"] = "rbxassetid://133775058634684",
	["list-arrow-down-line-duotone"] = "rbxassetid://106840759977644",
	["list-arrow-down-linear"] = "rbxassetid://98599096939320",
	["list-arrow-down-minimalistic-bold"] = "rbxassetid://75040706926636",
	["list-arrow-down-minimalistic-bold-duotone"] = "rbxassetid://112562364541481",
	["list-arrow-down-minimalistic-broken"] = "rbxassetid://122874299572626",
	["list-arrow-down-minimalistic-line-duotone"] = "rbxassetid://86047460956675",
	["list-arrow-down-minimalistic-linear"] = "rbxassetid://127315745467828",
	["list-arrow-down-minimalistic-outline"] = "rbxassetid://81403304279525",
	["list-arrow-down-outline"] = "rbxassetid://96026980687191",
	["list-arrow-up-bold"] = "rbxassetid://116073837413607",
	["list-arrow-up-bold-duotone"] = "rbxassetid://95992634181797",
	["list-arrow-up-broken"] = "rbxassetid://105767817419802",
	["list-arrow-up-line-duotone"] = "rbxassetid://101702231559263",
	["list-arrow-up-linear"] = "rbxassetid://132497492111354",
	["list-arrow-up-minimalistic-bold"] = "rbxassetid://81415474234835",
	["list-arrow-up-minimalistic-bold-duotone"] = "rbxassetid://95133956234758",
	["list-arrow-up-minimalistic-broken"] = "rbxassetid://127445215474959",
	["list-arrow-up-minimalistic-line-duotone"] = "rbxassetid://129834292569024",
	["list-arrow-up-minimalistic-linear"] = "rbxassetid://132592373944358",
	["list-arrow-up-minimalistic-outline"] = "rbxassetid://123342346140187",
	["list-arrow-up-outline"] = "rbxassetid://77557060361384",
	["list-bold"] = "rbxassetid://76813409396375",
	["list-bold-duotone"] = "rbxassetid://82893735121175",
	["list-broken"] = "rbxassetid://121717139550136",
	["list-check-bold"] = "rbxassetid://89754806507060",
	["list-check-bold-duotone"] = "rbxassetid://93197821329077",
	["list-check-broken"] = "rbxassetid://124373951994873",
	["list-check-line-duotone"] = "rbxassetid://118384573404337",
	["list-check-linear"] = "rbxassetid://133227621229086",
	["list-check-minimalistic-bold"] = "rbxassetid://81557739889362",
	["list-check-minimalistic-bold-duotone"] = "rbxassetid://77927522219655",
	["list-check-minimalistic-broken"] = "rbxassetid://123103700955117",
	["list-check-minimalistic-line-duotone"] = "rbxassetid://93408020695513",
	["list-check-minimalistic-linear"] = "rbxassetid://121355095577299",
	["list-check-minimalistic-outline"] = "rbxassetid://112120895974129",
	["list-check-outline"] = "rbxassetid://123033013455780",
	["list-cross-bold"] = "rbxassetid://109760310655770",
	["list-cross-bold-duotone"] = "rbxassetid://101618140262275",
	["list-cross-broken"] = "rbxassetid://121571035972923",
	["list-cross-line-duotone"] = "rbxassetid://85189200905322",
	["list-cross-linear"] = "rbxassetid://131904525035138",
	["list-cross-minimalistic-bold"] = "rbxassetid://87719958292663",
	["list-cross-minimalistic-bold-duotone"] = "rbxassetid://97226812090755",
	["list-cross-minimalistic-broken"] = "rbxassetid://98857161831989",
	["list-cross-minimalistic-line-duotone"] = "rbxassetid://125827842834139",
	["list-cross-minimalistic-linear"] = "rbxassetid://95802821599515",
	["list-cross-minimalistic-outline"] = "rbxassetid://106798791124836",
	["list-cross-outline"] = "rbxassetid://101224661428126",
	["list-down-bold"] = "rbxassetid://100158705699286",
	["list-down-bold-duotone"] = "rbxassetid://125056285013924",
	["list-down-broken"] = "rbxassetid://101761608094291",
	["list-down-line-duotone"] = "rbxassetid://80807933902203",
	["list-down-linear"] = "rbxassetid://120307968840975",
	["list-down-minimalistic-bold"] = "rbxassetid://120189029652039",
	["list-down-minimalistic-bold-duotone"] = "rbxassetid://128503484251369",
	["list-down-minimalistic-broken"] = "rbxassetid://119735385044849",
	["list-down-minimalistic-line-duotone"] = "rbxassetid://125126724525533",
	["list-down-minimalistic-linear"] = "rbxassetid://114578762972759",
	["list-down-minimalistic-outline"] = "rbxassetid://73122473309442",
	["list-down-outline"] = "rbxassetid://129928561811073",
	["list-heart-bold"] = "rbxassetid://106712373076387",
	["list-heart-bold-duotone"] = "rbxassetid://81456074078941",
	["list-heart-broken"] = "rbxassetid://109052564571194",
	["list-heart-line-duotone"] = "rbxassetid://106233450601855",
	["list-heart-linear"] = "rbxassetid://104824027608517",
	["list-heart-minimalistic-bold"] = "rbxassetid://104682553146049",
	["list-heart-minimalistic-bold-duotone"] = "rbxassetid://137690242201521",
	["list-heart-minimalistic-broken"] = "rbxassetid://83318424751139",
	["list-heart-minimalistic-line-duotone"] = "rbxassetid://96477311883371",
	["list-heart-minimalistic-linear"] = "rbxassetid://135794953640248",
	["list-heart-minimalistic-outline"] = "rbxassetid://131687446065188",
	["list-heart-outline"] = "rbxassetid://79384336158096",
	["list-line-duotone"] = "rbxassetid://74643637194902",
	["list-linear"] = "rbxassetid://121044678685848",
	["list-outline"] = "rbxassetid://135744134213284",
	["list-up-bold"] = "rbxassetid://113299345449674",
	["list-up-bold-duotone"] = "rbxassetid://110056201277354",
	["list-up-broken"] = "rbxassetid://137904488131939",
	["list-up-line-duotone"] = "rbxassetid://134687444814628",
	["list-up-linear"] = "rbxassetid://137561679382767",
	["list-up-minimalistic-bold"] = "rbxassetid://126556397787371",
	["list-up-minimalistic-bold-duotone"] = "rbxassetid://81451428006822",
	["list-up-minimalistic-broken"] = "rbxassetid://114173078531712",
	["list-up-minimalistic-line-duotone"] = "rbxassetid://116631345517408",
	["list-up-minimalistic-linear"] = "rbxassetid://133598493453322",
	["list-up-minimalistic-outline"] = "rbxassetid://104747376686282",
	["list-up-outline"] = "rbxassetid://140015302138680",
	["lock-bold"] = "rbxassetid://108603238886118",
	["lock-bold-duotone"] = "rbxassetid://83847817519051",
	["lock-broken"] = "rbxassetid://85198630107333",
	["lock-keyhole-bold"] = "rbxassetid://80719048568900",
	["lock-keyhole-bold-duotone"] = "rbxassetid://94336963605314",
	["lock-keyhole-broken"] = "rbxassetid://85278007521182",
	["lock-keyhole-line-duotone"] = "rbxassetid://83891586046705",
	["lock-keyhole-linear"] = "rbxassetid://131199309687292",
	["lock-keyhole-minimalistic-bold"] = "rbxassetid://117620446004855",
	["lock-keyhole-minimalistic-bold-duotone"] = "rbxassetid://104141703829389",
	["lock-keyhole-minimalistic-broken"] = "rbxassetid://107246075940984",
	["lock-keyhole-minimalistic-line-duotone"] = "rbxassetid://79232100377310",
	["lock-keyhole-minimalistic-linear"] = "rbxassetid://76382957317432",
	["lock-keyhole-minimalistic-outline"] = "rbxassetid://92719722740927",
	["lock-keyhole-minimalistic-unlocked-bold"] = "rbxassetid://125741681069531",
	["lock-keyhole-minimalistic-unlocked-bold-duotone"] = "rbxassetid://77267395480555",
	["lock-keyhole-minimalistic-unlocked-broken"] = "rbxassetid://104006990667431",
	["lock-keyhole-minimalistic-unlocked-line-duotone"] = "rbxassetid://98786197251968",
	["lock-keyhole-minimalistic-unlocked-linear"] = "rbxassetid://94386864215076",
	["lock-keyhole-minimalistic-unlocked-outline"] = "rbxassetid://127933320706248",
	["lock-keyhole-outline"] = "rbxassetid://85227903429699",
	["lock-keyhole-unlocked-bold"] = "rbxassetid://98188856634746",
	["lock-keyhole-unlocked-bold-duotone"] = "rbxassetid://72607391547051",
	["lock-keyhole-unlocked-broken"] = "rbxassetid://73150612890868",
	["lock-keyhole-unlocked-line-duotone"] = "rbxassetid://81485922161608",
	["lock-keyhole-unlocked-linear"] = "rbxassetid://133988748530281",
	["lock-keyhole-unlocked-outline"] = "rbxassetid://102441788951773",
	["lock-line-duotone"] = "rbxassetid://94562315625333",
	["lock-linear"] = "rbxassetid://98462160915351",
	["lock-outline"] = "rbxassetid://84671551273645",
	["lock-password-bold"] = "rbxassetid://135892778188250",
	["lock-password-bold-duotone"] = "rbxassetid://139022630577069",
	["lock-password-broken"] = "rbxassetid://136586703829846",
	["lock-password-line-duotone"] = "rbxassetid://75572143091436",
	["lock-password-linear"] = "rbxassetid://91059659907350",
	["lock-password-outline"] = "rbxassetid://98869210056284",
	["lock-password-unlocked-bold"] = "rbxassetid://90454261228974",
	["lock-password-unlocked-bold-duotone"] = "rbxassetid://104771878499677",
	["lock-password-unlocked-broken"] = "rbxassetid://82790475097265",
	["lock-password-unlocked-line-duotone"] = "rbxassetid://131435507816760",
	["lock-password-unlocked-linear"] = "rbxassetid://91002313690204",
	["lock-password-unlocked-outline"] = "rbxassetid://139522350083217",
	["lock-unlocked-bold"] = "rbxassetid://128063016456306",
	["lock-unlocked-bold-duotone"] = "rbxassetid://92761554023747",
	["lock-unlocked-broken"] = "rbxassetid://115331464277145",
	["lock-unlocked-line-duotone"] = "rbxassetid://94705039302043",
	["lock-unlocked-linear"] = "rbxassetid://117442316361058",
	["lock-unlocked-outline"] = "rbxassetid://78687695256809",
	["login-2-bold"] = "rbxassetid://114971775323276",
	["login-2-bold-duotone"] = "rbxassetid://139317194075422",
	["login-2-broken"] = "rbxassetid://90076561668007",
	["login-2-line-duotone"] = "rbxassetid://81761912600182",
	["login-2-linear"] = "rbxassetid://80599608998009",
	["login-2-outline"] = "rbxassetid://116516846646888",
	["login-3-bold"] = "rbxassetid://128849528093452",
	["login-3-bold-duotone"] = "rbxassetid://128106180903603",
	["login-3-broken"] = "rbxassetid://119585035601250",
	["login-3-line-duotone"] = "rbxassetid://80052793056324",
	["login-3-linear"] = "rbxassetid://75674912460552",
	["login-3-outline"] = "rbxassetid://107018941860057",
	["login-bold"] = "rbxassetid://134954817189826",
	["login-bold-duotone"] = "rbxassetid://75648784713664",
	["login-broken"] = "rbxassetid://89401128867606",
	["login-line-duotone"] = "rbxassetid://80564380144801",
	["login-linear"] = "rbxassetid://81443731401344",
	["login-outline"] = "rbxassetid://82262415142962",
	["logout-2-bold"] = "rbxassetid://95446907300146",
	["logout-2-bold-duotone"] = "rbxassetid://114300000092550",
	["logout-2-broken"] = "rbxassetid://72194717903918",
	["logout-2-line-duotone"] = "rbxassetid://129668649028251",
	["logout-2-linear"] = "rbxassetid://129416388854965",
	["logout-2-outline"] = "rbxassetid://99675941655562",
	["logout-3-bold"] = "rbxassetid://75780860392006",
	["logout-3-bold-duotone"] = "rbxassetid://120218118683795",
	["logout-3-broken"] = "rbxassetid://104523887135470",
	["logout-3-line-duotone"] = "rbxassetid://135018189716888",
	["logout-3-linear"] = "rbxassetid://91556870344141",
	["logout-3-outline"] = "rbxassetid://72303658285669",
	["logout-bold"] = "rbxassetid://98485068966564",
	["logout-bold-duotone"] = "rbxassetid://123348018229792",
	["logout-broken"] = "rbxassetid://89045387971426",
	["logout-line-duotone"] = "rbxassetid://137681964003996",
	["logout-linear"] = "rbxassetid://107048331682423",
	["logout-outline"] = "rbxassetid://126935702356792",
	["magic-stick-2-bold"] = "rbxassetid://103228889397546",
	["magic-stick-2-bold-duotone"] = "rbxassetid://93162452683663",
	["magic-stick-2-broken"] = "rbxassetid://117325642046390",
	["magic-stick-2-line-duotone"] = "rbxassetid://109230777736627",
	["magic-stick-2-linear"] = "rbxassetid://108509593217354",
	["magic-stick-2-outline"] = "rbxassetid://109613675829509",
	["magic-stick-3-bold"] = "rbxassetid://134561599449883",
	["magic-stick-3-bold-duotone"] = "rbxassetid://106437662573780",
	["magic-stick-3-broken"] = "rbxassetid://137211049881614",
	["magic-stick-3-line-duotone"] = "rbxassetid://117227057284286",
	["magic-stick-3-linear"] = "rbxassetid://100541978530972",
	["magic-stick-3-outline"] = "rbxassetid://128049765830458",
	["magic-stick-bold"] = "rbxassetid://83508311570631",
	["magic-stick-bold-duotone"] = "rbxassetid://104064464748424",
	["magic-stick-broken"] = "rbxassetid://73910425916602",
	["magic-stick-line-duotone"] = "rbxassetid://87253933422584",
	["magic-stick-linear"] = "rbxassetid://101926753053136",
	["magic-stick-outline"] = "rbxassetid://92765768390568",
	["magnet-bold"] = "rbxassetid://93385488760013",
	["magnet-bold-duotone"] = "rbxassetid://139047596428835",
	["magnet-broken"] = "rbxassetid://89561715867484",
	["magnet-line-duotone"] = "rbxassetid://99941195642850",
	["magnet-linear"] = "rbxassetid://127408058532395",
	["magnet-outline"] = "rbxassetid://92801797178715",
	["magnet-wave-bold"] = "rbxassetid://98654860608359",
	["magnet-wave-bold-duotone"] = "rbxassetid://87271718493821",
	["magnet-wave-broken"] = "rbxassetid://108478622604710",
	["magnet-wave-line-duotone"] = "rbxassetid://88119603619249",
	["magnet-wave-linear"] = "rbxassetid://99979087284880",
	["magnet-wave-outline"] = "rbxassetid://87993816212460",
	["magnifer-bold"] = "rbxassetid://75236956926329",
	["magnifer-bold-duotone"] = "rbxassetid://72259936728551",
	["magnifer-broken"] = "rbxassetid://126627695039401",
	["magnifer-bug-bold"] = "rbxassetid://92109851157710",
	["magnifer-bug-bold-duotone"] = "rbxassetid://75964581300114",
	["magnifer-bug-broken"] = "rbxassetid://128559041096918",
	["magnifer-bug-line-duotone"] = "rbxassetid://103841262355403",
	["magnifer-bug-linear"] = "rbxassetid://91805623698560",
	["magnifer-bug-outline"] = "rbxassetid://86279815715522",
	["magnifer-line-duotone"] = "rbxassetid://125717782373831",
	["magnifer-linear"] = "rbxassetid://79669273658084",
	["magnifer-outline"] = "rbxassetid://80525237105311",
	["magnifer-zoom-in-bold"] = "rbxassetid://138187229750019",
	["magnifer-zoom-in-bold-duotone"] = "rbxassetid://85672463616021",
	["magnifer-zoom-in-broken"] = "rbxassetid://95294279763365",
	["magnifer-zoom-in-line-duotone"] = "rbxassetid://107931415763326",
	["magnifer-zoom-in-linear"] = "rbxassetid://91616047915202",
	["magnifer-zoom-in-outline"] = "rbxassetid://138663476550963",
	["magnifer-zoom-out-bold"] = "rbxassetid://135785169154622",
	["magnifer-zoom-out-bold-duotone"] = "rbxassetid://105387007268842",
	["magnifer-zoom-out-broken"] = "rbxassetid://115889185244855",
	["magnifer-zoom-out-line-duotone"] = "rbxassetid://90639740412010",
	["magnifer-zoom-out-linear"] = "rbxassetid://95767773130270",
	["magnifer-zoom-out-outline"] = "rbxassetid://103100978952733",
	["mailbox-bold"] = "rbxassetid://102244768845572",
	["mailbox-bold-duotone"] = "rbxassetid://120437586811554",
	["mailbox-broken"] = "rbxassetid://138268458564253",
	["mailbox-line-duotone"] = "rbxassetid://91224885300805",
	["mailbox-linear"] = "rbxassetid://124074316195211",
	["mailbox-outline"] = "rbxassetid://86162845539361",
	["map-arrow-down-bold"] = "rbxassetid://108308968641524",
	["map-arrow-down-bold-duotone"] = "rbxassetid://70769825980835",
	["map-arrow-down-broken"] = "rbxassetid://106892968100345",
	["map-arrow-down-line-duotone"] = "rbxassetid://71291933065086",
	["map-arrow-down-linear"] = "rbxassetid://114629893048334",
	["map-arrow-down-outline"] = "rbxassetid://79076005674077",
	["map-arrow-left-bold"] = "rbxassetid://97095461629716",
	["map-arrow-left-bold-duotone"] = "rbxassetid://80428655369474",
	["map-arrow-left-broken"] = "rbxassetid://129319696838630",
	["map-arrow-left-line-duotone"] = "rbxassetid://92433685320717",
	["map-arrow-left-linear"] = "rbxassetid://77556529094011",
	["map-arrow-left-outline"] = "rbxassetid://74856401869676",
	["map-arrow-right-bold"] = "rbxassetid://111905824347529",
	["map-arrow-right-bold-duotone"] = "rbxassetid://92364733744245",
	["map-arrow-right-broken"] = "rbxassetid://78934511787110",
	["map-arrow-right-line-duotone"] = "rbxassetid://116636987953899",
	["map-arrow-right-linear"] = "rbxassetid://87621594668431",
	["map-arrow-right-outline"] = "rbxassetid://128000048349508",
	["map-arrow-square-bold"] = "rbxassetid://136453679510712",
	["map-arrow-square-bold-duotone"] = "rbxassetid://102970499141914",
	["map-arrow-square-broken"] = "rbxassetid://123565002910728",
	["map-arrow-square-line-duotone"] = "rbxassetid://88443741719089",
	["map-arrow-square-linear"] = "rbxassetid://84375025246360",
	["map-arrow-square-outline"] = "rbxassetid://97593114369995",
	["map-arrow-up-bold"] = "rbxassetid://109164912555932",
	["map-arrow-up-bold-duotone"] = "rbxassetid://90854568952990",
	["map-arrow-up-broken"] = "rbxassetid://135523733506777",
	["map-arrow-up-line-duotone"] = "rbxassetid://107676953038513",
	["map-arrow-up-linear"] = "rbxassetid://123905781038009",
	["map-arrow-up-outline"] = "rbxassetid://130123268975988",
	["map-bold"] = "rbxassetid://100008589043828",
	["map-bold-duotone"] = "rbxassetid://101515742820864",
	["map-broken"] = "rbxassetid://92774076449436",
	["map-line-duotone"] = "rbxassetid://137490889440242",
	["map-linear"] = "rbxassetid://131244263198330",
	["map-outline"] = "rbxassetid://138449226411947",
	["map-point-add-bold"] = "rbxassetid://86384257635691",
	["map-point-add-bold-duotone"] = "rbxassetid://89385171768830",
	["map-point-add-broken"] = "rbxassetid://122053652102818",
	["map-point-add-line-duotone"] = "rbxassetid://132060576611187",
	["map-point-add-linear"] = "rbxassetid://83353575840406",
	["map-point-add-outline"] = "rbxassetid://108516445485487",
	["map-point-bold"] = "rbxassetid://81558365588892",
	["map-point-bold-duotone"] = "rbxassetid://79234177948795",
	["map-point-broken"] = "rbxassetid://103388623017879",
	["map-point-favourite-bold"] = "rbxassetid://115064342223946",
	["map-point-favourite-bold-duotone"] = "rbxassetid://112075632018579",
	["map-point-favourite-broken"] = "rbxassetid://85394685159432",
	["map-point-favourite-line-duotone"] = "rbxassetid://112584791394170",
	["map-point-favourite-linear"] = "rbxassetid://94631164983643",
	["map-point-favourite-outline"] = "rbxassetid://72163167947252",
	["map-point-hospital-bold"] = "rbxassetid://86957509039152",
	["map-point-hospital-bold-duotone"] = "rbxassetid://125208165265033",
	["map-point-hospital-broken"] = "rbxassetid://90323121401828",
	["map-point-hospital-line-duotone"] = "rbxassetid://94927519037774",
	["map-point-hospital-linear"] = "rbxassetid://95189576676258",
	["map-point-hospital-outline"] = "rbxassetid://107702341905700",
	["map-point-line-duotone"] = "rbxassetid://121139802633548",
	["map-point-linear"] = "rbxassetid://114557087159852",
	["map-point-outline"] = "rbxassetid://135197284465235",
	["map-point-remove-bold"] = "rbxassetid://122276536498683",
	["map-point-remove-bold-duotone"] = "rbxassetid://90470086902658",
	["map-point-remove-broken"] = "rbxassetid://116055734444659",
	["map-point-remove-line-duotone"] = "rbxassetid://139186369978798",
	["map-point-remove-linear"] = "rbxassetid://106685110100723",
	["map-point-remove-outline"] = "rbxassetid://87952414361301",
	["map-point-rotate-bold"] = "rbxassetid://80973262724422",
	["map-point-rotate-bold-duotone"] = "rbxassetid://117260323084283",
	["map-point-rotate-broken"] = "rbxassetid://81596817188805",
	["map-point-rotate-line-duotone"] = "rbxassetid://113728572277577",
	["map-point-rotate-linear"] = "rbxassetid://129230482872972",
	["map-point-rotate-outline"] = "rbxassetid://89437215681726",
	["map-point-school-bold"] = "rbxassetid://83753429411685",
	["map-point-school-bold-duotone"] = "rbxassetid://73109534091266",
	["map-point-school-broken"] = "rbxassetid://88598681678453",
	["map-point-school-line-duotone"] = "rbxassetid://102907444464921",
	["map-point-school-linear"] = "rbxassetid://80303269480238",
	["map-point-school-outline"] = "rbxassetid://125264001999503",
	["map-point-search-bold"] = "rbxassetid://102729325455587",
	["map-point-search-bold-duotone"] = "rbxassetid://73960658393748",
	["map-point-search-broken"] = "rbxassetid://109324067508581",
	["map-point-search-line-duotone"] = "rbxassetid://77498746664935",
	["map-point-search-linear"] = "rbxassetid://133623537851922",
	["map-point-search-outline"] = "rbxassetid://82740275134754",
	["map-point-wave-bold"] = "rbxassetid://103536088661531",
	["map-point-wave-bold-duotone"] = "rbxassetid://140510432715538",
	["map-point-wave-broken"] = "rbxassetid://72707953778308",
	["map-point-wave-line-duotone"] = "rbxassetid://92702989178844",
	["map-point-wave-linear"] = "rbxassetid://96692545406563",
	["map-point-wave-outline"] = "rbxassetid://92018067642690",
	["mask-happly-bold"] = "rbxassetid://115192008441532",
	["mask-happly-bold-duotone"] = "rbxassetid://139409101374413",
	["mask-happly-broken"] = "rbxassetid://110330568401142",
	["mask-happly-line-duotone"] = "rbxassetid://109095466552436",
	["mask-happly-linear"] = "rbxassetid://114271077115822",
	["mask-happly-outline"] = "rbxassetid://121891681251885",
	["mask-sad-bold"] = "rbxassetid://91365282297784",
	["mask-sad-bold-duotone"] = "rbxassetid://97407726794426",
	["mask-sad-broken"] = "rbxassetid://99517564076139",
	["mask-sad-line-duotone"] = "rbxassetid://115294059874525",
	["mask-sad-linear"] = "rbxassetid://96873150994070",
	["mask-sad-outline"] = "rbxassetid://88779859374822",
	["masks-bold"] = "rbxassetid://117744266908530",
	["masks-bold-duotone"] = "rbxassetid://132782537731356",
	["masks-broken"] = "rbxassetid://114746115329706",
	["masks-line-duotone"] = "rbxassetid://89074513220104",
	["masks-linear"] = "rbxassetid://82069385052802",
	["masks-outline"] = "rbxassetid://105301043338489",
	["maximize-bold"] = "rbxassetid://135835129702009",
	["maximize-bold-duotone"] = "rbxassetid://93571634992243",
	["maximize-broken"] = "rbxassetid://76004526135364",
	["maximize-line-duotone"] = "rbxassetid://70442149178248",
	["maximize-linear"] = "rbxassetid://121710734276253",
	["maximize-outline"] = "rbxassetid://134108070048026",
	["maximize-square-2-bold"] = "rbxassetid://85020484543438",
	["maximize-square-2-bold-duotone"] = "rbxassetid://74431330695424",
	["maximize-square-2-broken"] = "rbxassetid://137768854082963",
	["maximize-square-2-line-duotone"] = "rbxassetid://116314819392812",
	["maximize-square-2-linear"] = "rbxassetid://91543634308612",
	["maximize-square-2-outline"] = "rbxassetid://133657060761164",
	["maximize-square-3-bold"] = "rbxassetid://138780470772627",
	["maximize-square-3-bold-duotone"] = "rbxassetid://135067483093614",
	["maximize-square-3-broken"] = "rbxassetid://120003737060163",
	["maximize-square-3-line-duotone"] = "rbxassetid://76604774324738",
	["maximize-square-3-linear"] = "rbxassetid://96229470655182",
	["maximize-square-3-outline"] = "rbxassetid://81989230219732",
	["maximize-square-bold"] = "rbxassetid://92640655416045",
	["maximize-square-bold-duotone"] = "rbxassetid://100422964542225",
	["maximize-square-broken"] = "rbxassetid://70964685616613",
	["maximize-square-line-duotone"] = "rbxassetid://77690800722794",
	["maximize-square-linear"] = "rbxassetid://91101498118904",
	["maximize-square-minimalistic-bold"] = "rbxassetid://124192972540754",
	["maximize-square-minimalistic-bold-duotone"] = "rbxassetid://137926178748375",
	["maximize-square-minimalistic-broken"] = "rbxassetid://122481891968634",
	["maximize-square-minimalistic-line-duotone"] = "rbxassetid://132020566650947",
	["maximize-square-minimalistic-linear"] = "rbxassetid://127850946294637",
	["maximize-square-minimalistic-outline"] = "rbxassetid://98120147666583",
	["maximize-square-outline"] = "rbxassetid://97351623117243",
	["medal-ribbon-bold"] = "rbxassetid://86474998278598",
	["medal-ribbon-bold-duotone"] = "rbxassetid://92343066605010",
	["medal-ribbon-broken"] = "rbxassetid://105324945372649",
	["medal-ribbon-line-duotone"] = "rbxassetid://85544924903341",
	["medal-ribbon-linear"] = "rbxassetid://130468600543017",
	["medal-ribbon-outline"] = "rbxassetid://113794198620960",
	["medal-ribbon-star-bold"] = "rbxassetid://109915712384772",
	["medal-ribbon-star-bold-duotone"] = "rbxassetid://95324826042375",
	["medal-ribbon-star-broken"] = "rbxassetid://85839441134417",
	["medal-ribbon-star-line-duotone"] = "rbxassetid://116209591339305",
	["medal-ribbon-star-linear"] = "rbxassetid://71254776478759",
	["medal-ribbon-star-outline"] = "rbxassetid://76419760578988",
	["medal-ribbons-star-bold"] = "rbxassetid://137542540514252",
	["medal-ribbons-star-bold-duotone"] = "rbxassetid://96322806005803",
	["medal-ribbons-star-broken"] = "rbxassetid://95362691825941",
	["medal-ribbons-star-line-duotone"] = "rbxassetid://94044633023036",
	["medal-ribbons-star-linear"] = "rbxassetid://127202074667120",
	["medal-ribbons-star-outline"] = "rbxassetid://76531493834053",
	["medal-star-bold"] = "rbxassetid://108976549774193",
	["medal-star-bold-duotone"] = "rbxassetid://122383553080021",
	["medal-star-broken"] = "rbxassetid://136264266293626",
	["medal-star-circle-bold"] = "rbxassetid://116597217497183",
	["medal-star-circle-bold-duotone"] = "rbxassetid://85017341543007",
	["medal-star-circle-broken"] = "rbxassetid://94266153494715",
	["medal-star-circle-line-duotone"] = "rbxassetid://104717207444347",
	["medal-star-circle-linear"] = "rbxassetid://137587094368792",
	["medal-star-circle-outline"] = "rbxassetid://94763057332674",
	["medal-star-line-duotone"] = "rbxassetid://140629690955858",
	["medal-star-linear"] = "rbxassetid://140028830986435",
	["medal-star-outline"] = "rbxassetid://114554888057763",
	["medal-star-square-bold"] = "rbxassetid://133081107505472",
	["medal-star-square-bold-duotone"] = "rbxassetid://140046232060132",
	["medal-star-square-broken"] = "rbxassetid://81784977742366",
	["medal-star-square-line-duotone"] = "rbxassetid://70973453196767",
	["medal-star-square-linear"] = "rbxassetid://74227507818263",
	["medal-star-square-outline"] = "rbxassetid://81269918081049",
	["medical-kit-bold"] = "rbxassetid://109186510977291",
	["medical-kit-bold-duotone"] = "rbxassetid://76448912882365",
	["medical-kit-broken"] = "rbxassetid://83907544030147",
	["medical-kit-line-duotone"] = "rbxassetid://103448189164017",
	["medical-kit-linear"] = "rbxassetid://91758348990481",
	["medical-kit-outline"] = "rbxassetid://91070279360089",
	["meditation-bold"] = "rbxassetid://134230884627081",
	["meditation-bold-duotone"] = "rbxassetid://90831952123618",
	["meditation-broken"] = "rbxassetid://81021067397483",
	["meditation-line-duotone"] = "rbxassetid://99771350683621",
	["meditation-linear"] = "rbxassetid://74063239282643",
	["meditation-outline"] = "rbxassetid://140511972173946",
	["meditation-round-bold"] = "rbxassetid://105326614317912",
	["meditation-round-bold-duotone"] = "rbxassetid://123614566850129",
	["meditation-round-broken"] = "rbxassetid://89230140941539",
	["meditation-round-line-duotone"] = "rbxassetid://77285121453646",
	["meditation-round-linear"] = "rbxassetid://99055835497102",
	["meditation-round-outline"] = "rbxassetid://82333874052142",
	["men-bold"] = "rbxassetid://106732474047966",
	["men-bold-duotone"] = "rbxassetid://102298345124116",
	["men-broken"] = "rbxassetid://104507749492859",
	["men-line-duotone"] = "rbxassetid://139922935123934",
	["men-linear"] = "rbxassetid://98042600955317",
	["men-outline"] = "rbxassetid://127453042929229",
	["mention-circle-bold"] = "rbxassetid://86724094837749",
	["mention-circle-bold-duotone"] = "rbxassetid://119814342504797",
	["mention-circle-broken"] = "rbxassetid://83889687560077",
	["mention-circle-line-duotone"] = "rbxassetid://110838596049058",
	["mention-circle-linear"] = "rbxassetid://137130270711616",
	["mention-circle-outline"] = "rbxassetid://130454548893080",
	["mention-square-bold"] = "rbxassetid://88481159399833",
	["mention-square-bold-duotone"] = "rbxassetid://107285148644084",
	["mention-square-broken"] = "rbxassetid://110718301640672",
	["mention-square-line-duotone"] = "rbxassetid://136082427623536",
	["mention-square-linear"] = "rbxassetid://97654604404429",
	["mention-square-outline"] = "rbxassetid://124612891939686",
	["menu-dots-bold"] = "rbxassetid://97684069841204",
	["menu-dots-bold-duotone"] = "rbxassetid://75418256315917",
	["menu-dots-broken"] = "rbxassetid://127932645732757",
	["menu-dots-circle-bold"] = "rbxassetid://113604546484539",
	["menu-dots-circle-bold-duotone"] = "rbxassetid://131976661098042",
	["menu-dots-circle-broken"] = "rbxassetid://116035901061969",
	["menu-dots-circle-line-duotone"] = "rbxassetid://73147723918577",
	["menu-dots-circle-linear"] = "rbxassetid://70686687870532",
	["menu-dots-circle-outline"] = "rbxassetid://123098644946497",
	["menu-dots-line-duotone"] = "rbxassetid://106989702039909",
	["menu-dots-linear"] = "rbxassetid://108185170662771",
	["menu-dots-outline"] = "rbxassetid://71014783403836",
	["menu-dots-square-bold"] = "rbxassetid://96922289474814",
	["menu-dots-square-bold-duotone"] = "rbxassetid://82189596357262",
	["menu-dots-square-broken"] = "rbxassetid://84099465392325",
	["menu-dots-square-line-duotone"] = "rbxassetid://124956565488530",
	["menu-dots-square-linear"] = "rbxassetid://91420041168048",
	["menu-dots-square-outline"] = "rbxassetid://73461278093840",
	["microphone-2-bold"] = "rbxassetid://97280071273102",
	["microphone-2-bold-duotone"] = "rbxassetid://91449898624148",
	["microphone-2-broken"] = "rbxassetid://132942102587968",
	["microphone-2-line-duotone"] = "rbxassetid://79429783122340",
	["microphone-2-linear"] = "rbxassetid://127578724424123",
	["microphone-2-outline"] = "rbxassetid://136906968512391",
	["microphone-3-bold"] = "rbxassetid://123518127491892",
	["microphone-3-bold-duotone"] = "rbxassetid://119865388292968",
	["microphone-3-broken"] = "rbxassetid://85903472396009",
	["microphone-3-line-duotone"] = "rbxassetid://84037788727278",
	["microphone-3-linear"] = "rbxassetid://78017147936301",
	["microphone-3-outline"] = "rbxassetid://114653705704282",
	["microphone-bold"] = "rbxassetid://120020891918857",
	["microphone-bold-duotone"] = "rbxassetid://71370725324682",
	["microphone-broken"] = "rbxassetid://72729768770860",
	["microphone-large-bold"] = "rbxassetid://108318098992763",
	["microphone-large-bold-duotone"] = "rbxassetid://127629317830327",
	["microphone-large-broken"] = "rbxassetid://133534885911237",
	["microphone-large-line-duotone"] = "rbxassetid://79255071156080",
	["microphone-large-linear"] = "rbxassetid://86529663735848",
	["microphone-large-outline"] = "rbxassetid://119515677981353",
	["microphone-line-duotone"] = "rbxassetid://106115136122771",
	["microphone-linear"] = "rbxassetid://134571596265564",
	["microphone-outline"] = "rbxassetid://135254633998582",
	["minimalistic-magnifer-bold"] = "rbxassetid://70552784281680",
	["minimalistic-magnifer-bold-duotone"] = "rbxassetid://112499479671230",
	["minimalistic-magnifer-broken"] = "rbxassetid://117591647381699",
	["minimalistic-magnifer-bug-bold"] = "rbxassetid://133212897697513",
	["minimalistic-magnifer-bug-bold-duotone"] = "rbxassetid://94762306155412",
	["minimalistic-magnifer-bug-broken"] = "rbxassetid://84255168406958",
	["minimalistic-magnifer-bug-line-duotone"] = "rbxassetid://121539170005383",
	["minimalistic-magnifer-bug-linear"] = "rbxassetid://137896345409779",
	["minimalistic-magnifer-bug-outline"] = "rbxassetid://80574941315865",
	["minimalistic-magnifer-line-duotone"] = "rbxassetid://109405802946025",
	["minimalistic-magnifer-linear"] = "rbxassetid://78636204443332",
	["minimalistic-magnifer-outline"] = "rbxassetid://112612073170500",
	["minimalistic-magnifer-zoom-in-bold"] = "rbxassetid://98656569915187",
	["minimalistic-magnifer-zoom-in-bold-duotone"] = "rbxassetid://128575064515989",
	["minimalistic-magnifer-zoom-in-broken"] = "rbxassetid://70849331231853",
	["minimalistic-magnifer-zoom-in-line-duotone"] = "rbxassetid://120721921800209",
	["minimalistic-magnifer-zoom-in-linear"] = "rbxassetid://127439132819545",
	["minimalistic-magnifer-zoom-in-outline"] = "rbxassetid://110085341566505",
	["minimalistic-magnifer-zoom-out-bold"] = "rbxassetid://79686409038067",
	["minimalistic-magnifer-zoom-out-bold-duotone"] = "rbxassetid://103982250795157",
	["minimalistic-magnifer-zoom-out-broken"] = "rbxassetid://117720913574560",
	["minimalistic-magnifer-zoom-out-line-duotone"] = "rbxassetid://103839153377062",
	["minimalistic-magnifer-zoom-out-linear"] = "rbxassetid://133235799084469",
	["minimalistic-magnifer-zoom-out-outline"] = "rbxassetid://120780722159739",
	["minimize-bold"] = "rbxassetid://75810158557243",
	["minimize-bold-duotone"] = "rbxassetid://125009986305332",
	["minimize-broken"] = "rbxassetid://112770976159537",
	["minimize-line-duotone"] = "rbxassetid://120088043156465",
	["minimize-linear"] = "rbxassetid://102800887856302",
	["minimize-outline"] = "rbxassetid://90601879410769",
	["minimize-square-2-bold"] = "rbxassetid://139234548639631",
	["minimize-square-2-bold-duotone"] = "rbxassetid://77182657688359",
	["minimize-square-2-broken"] = "rbxassetid://110475927187196",
	["minimize-square-2-line-duotone"] = "rbxassetid://107720600632222",
	["minimize-square-2-linear"] = "rbxassetid://83034805103222",
	["minimize-square-2-outline"] = "rbxassetid://95931969984995",
	["minimize-square-3-bold"] = "rbxassetid://86375936396998",
	["minimize-square-3-bold-duotone"] = "rbxassetid://83429534042358",
	["minimize-square-3-broken"] = "rbxassetid://105073120689687",
	["minimize-square-3-line-duotone"] = "rbxassetid://134972937231974",
	["minimize-square-3-linear"] = "rbxassetid://74778489360272",
	["minimize-square-3-outline"] = "rbxassetid://116125200252498",
	["minimize-square-bold"] = "rbxassetid://76780451864744",
	["minimize-square-bold-duotone"] = "rbxassetid://79676165715250",
	["minimize-square-broken"] = "rbxassetid://140264591978872",
	["minimize-square-line-duotone"] = "rbxassetid://80625836139934",
	["minimize-square-linear"] = "rbxassetid://90933870850093",
	["minimize-square-minimalistic-bold"] = "rbxassetid://103626408777602",
	["minimize-square-minimalistic-bold-duotone"] = "rbxassetid://81600729347072",
	["minimize-square-minimalistic-broken"] = "rbxassetid://107708180770148",
	["minimize-square-minimalistic-line-duotone"] = "rbxassetid://100134458518859",
	["minimize-square-minimalistic-linear"] = "rbxassetid://75450469391512",
	["minimize-square-minimalistic-outline"] = "rbxassetid://104384225847734",
	["minimize-square-outline"] = "rbxassetid://127172900858012",
	["minus-circle-bold"] = "rbxassetid://82100189633812",
	["minus-circle-bold-duotone"] = "rbxassetid://76097680514275",
	["minus-circle-broken"] = "rbxassetid://121459885959565",
	["minus-circle-line-duotone"] = "rbxassetid://83118181993956",
	["minus-circle-linear"] = "rbxassetid://83564978767487",
	["minus-circle-outline"] = "rbxassetid://107076644164839",
	["minus-square-bold"] = "rbxassetid://85537484816183",
	["minus-square-bold-duotone"] = "rbxassetid://118475740742750",
	["minus-square-broken"] = "rbxassetid://119942961536179",
	["minus-square-line-duotone"] = "rbxassetid://97686749814874",
	["minus-square-linear"] = "rbxassetid://121694175236987",
	["minus-square-outline"] = "rbxassetid://98407642765934",
	["mirror-bold"] = "rbxassetid://100317746534844",
	["mirror-bold-1"] = "rbxassetid://85548273362188",
	["mirror-bold-duotone"] = "rbxassetid://100108806990315",
	["mirror-bold-duotone-1"] = "rbxassetid://104907587039205",
	["mirror-broken"] = "rbxassetid://135023411930463",
	["mirror-broken-1"] = "rbxassetid://105143865880259",
	["mirror-left-bold"] = "rbxassetid://80263734562480",
	["mirror-left-bold-duotone"] = "rbxassetid://80195482734061",
	["mirror-left-broken"] = "rbxassetid://112043620678653",
	["mirror-left-line-duotone"] = "rbxassetid://102726201835327",
	["mirror-left-linear"] = "rbxassetid://123463536206452",
	["mirror-left-outline"] = "rbxassetid://126027318196628",
	["mirror-line-duotone"] = "rbxassetid://86070772706817",
	["mirror-line-duotone-1"] = "rbxassetid://132741522555818",
	["mirror-linear"] = "rbxassetid://89818433552030",
	["mirror-linear-1"] = "rbxassetid://123051857149638",
	["mirror-outline"] = "rbxassetid://123796716186108",
	["mirror-outline-1"] = "rbxassetid://78397744005255",
	["mirror-right-bold"] = "rbxassetid://125472555950877",
	["mirror-right-bold-duotone"] = "rbxassetid://130862515229470",
	["mirror-right-broken"] = "rbxassetid://109287760153525",
	["mirror-right-line-duotone"] = "rbxassetid://104127857421379",
	["mirror-right-linear"] = "rbxassetid://77625834790333",
	["mirror-right-outline"] = "rbxassetid://113168049449661",
	["money-bag-bold"] = "rbxassetid://117785512690361",
	["money-bag-bold-duotone"] = "rbxassetid://96397506152227",
	["money-bag-broken"] = "rbxassetid://97504919746599",
	["money-bag-line-duotone"] = "rbxassetid://96948288631119",
	["money-bag-linear"] = "rbxassetid://87463242084971",
	["money-bag-outline"] = "rbxassetid://83136346841001",
	["monitor-bold"] = "rbxassetid://79734853554211",
	["monitor-bold-duotone"] = "rbxassetid://92689360612773",
	["monitor-broken"] = "rbxassetid://89620968552544",
	["monitor-camera-bold"] = "rbxassetid://75135248525910",
	["monitor-camera-bold-duotone"] = "rbxassetid://105694367126196",
	["monitor-camera-broken"] = "rbxassetid://114223651039973",
	["monitor-camera-line-duotone"] = "rbxassetid://106114792531403",
	["monitor-camera-linear"] = "rbxassetid://70663250360184",
	["monitor-camera-outline"] = "rbxassetid://93415604290551",
	["monitor-line-duotone"] = "rbxassetid://126125867190251",
	["monitor-linear"] = "rbxassetid://109713247414722",
	["monitor-outline"] = "rbxassetid://103543521728097",
	["monitor-smartphone-bold"] = "rbxassetid://103539301635769",
	["monitor-smartphone-bold-duotone"] = "rbxassetid://84425341985712",
	["monitor-smartphone-broken"] = "rbxassetid://80817819892995",
	["monitor-smartphone-line-duotone"] = "rbxassetid://126815346505971",
	["monitor-smartphone-linear"] = "rbxassetid://127922899821606",
	["monitor-smartphone-outline"] = "rbxassetid://115260527583749",
	["moon-bold"] = "rbxassetid://125873389519219",
	["moon-bold-duotone"] = "rbxassetid://76156653465845",
	["moon-broken"] = "rbxassetid://130039155641232",
	["moon-fog-bold"] = "rbxassetid://139908343281931",
	["moon-fog-bold-duotone"] = "rbxassetid://135633197865254",
	["moon-fog-broken"] = "rbxassetid://90783899673282",
	["moon-fog-line-duotone"] = "rbxassetid://95048500308546",
	["moon-fog-linear"] = "rbxassetid://110892611420131",
	["moon-fog-outline"] = "rbxassetid://118187175755434",
	["moon-line-duotone"] = "rbxassetid://140027689435528",
	["moon-linear"] = "rbxassetid://81955666054188",
	["moon-outline"] = "rbxassetid://113018034773643",
	["moon-sleep-bold"] = "rbxassetid://128595102526074",
	["moon-sleep-bold-duotone"] = "rbxassetid://78722555503758",
	["moon-sleep-broken"] = "rbxassetid://130725010343127",
	["moon-sleep-line-duotone"] = "rbxassetid://77288827828167",
	["moon-sleep-linear"] = "rbxassetid://120031912816405",
	["moon-sleep-outline"] = "rbxassetid://105002613661096",
	["moon-stars-bold"] = "rbxassetid://108940075201970",
	["moon-stars-bold-duotone"] = "rbxassetid://102703856710481",
	["moon-stars-broken"] = "rbxassetid://87208295725217",
	["moon-stars-line-duotone"] = "rbxassetid://107055639840498",
	["moon-stars-linear"] = "rbxassetid://73695704955801",
	["moon-stars-outline"] = "rbxassetid://136104380307062",
	["mouse-bold"] = "rbxassetid://139149894104767",
	["mouse-bold-duotone"] = "rbxassetid://117240993229126",
	["mouse-broken"] = "rbxassetid://101006467427683",
	["mouse-circle-bold"] = "rbxassetid://106321142478582",
	["mouse-circle-bold-duotone"] = "rbxassetid://116066787317293",
	["mouse-circle-broken"] = "rbxassetid://105099896827276",
	["mouse-circle-line-duotone"] = "rbxassetid://113381959539564",
	["mouse-circle-linear"] = "rbxassetid://122613005614507",
	["mouse-circle-outline"] = "rbxassetid://120990820494793",
	["mouse-line-duotone"] = "rbxassetid://104122100285669",
	["mouse-linear"] = "rbxassetid://74859589024739",
	["mouse-minimalistic-bold"] = "rbxassetid://112630969536923",
	["mouse-minimalistic-bold-duotone"] = "rbxassetid://113537330430986",
	["mouse-minimalistic-broken"] = "rbxassetid://129762342168236",
	["mouse-minimalistic-line-duotone"] = "rbxassetid://122452054284777",
	["mouse-minimalistic-linear"] = "rbxassetid://115687057482369",
	["mouse-minimalistic-outline"] = "rbxassetid://92942326680446",
	["mouse-outline"] = "rbxassetid://96754316654109",
	["move-to-folder-bold"] = "rbxassetid://129044278330331",
	["move-to-folder-bold-duotone"] = "rbxassetid://122459795966956",
	["move-to-folder-broken"] = "rbxassetid://104619334322692",
	["move-to-folder-line-duotone"] = "rbxassetid://125224271030988",
	["move-to-folder-linear"] = "rbxassetid://78906738752696",
	["move-to-folder-outline"] = "rbxassetid://133843463057224",
	["multiple-forward-left-bold"] = "rbxassetid://108975997937971",
	["multiple-forward-left-bold-duotone"] = "rbxassetid://118650677162169",
	["multiple-forward-left-broken"] = "rbxassetid://109747876414062",
	["multiple-forward-left-line-duotone"] = "rbxassetid://89493435503610",
	["multiple-forward-left-linear"] = "rbxassetid://118912862345247",
	["multiple-forward-left-outline"] = "rbxassetid://124571700403246",
	["multiple-forward-right-bold"] = "rbxassetid://107355812789520",
	["multiple-forward-right-bold-duotone"] = "rbxassetid://83271886712684",
	["multiple-forward-right-broken"] = "rbxassetid://92862977185819",
	["multiple-forward-right-line-duotone"] = "rbxassetid://87664959453418",
	["multiple-forward-right-linear"] = "rbxassetid://135194662303450",
	["multiple-forward-right-outline"] = "rbxassetid://114794419056526",
	["music-library-2-bold"] = "rbxassetid://99786822107991",
	["music-library-2-bold-duotone"] = "rbxassetid://109887701378446",
	["music-library-2-broken"] = "rbxassetid://116596353092791",
	["music-library-2-line-duotone"] = "rbxassetid://106588544354263",
	["music-library-2-linear"] = "rbxassetid://128033441273267",
	["music-library-2-outline"] = "rbxassetid://106718563491321",
	["music-library-bold"] = "rbxassetid://77994101443980",
	["music-library-bold-duotone"] = "rbxassetid://70965461708491",
	["music-library-broken"] = "rbxassetid://110133205120866",
	["music-library-line-duotone"] = "rbxassetid://121314822965733",
	["music-library-linear"] = "rbxassetid://78499570208941",
	["music-library-outline"] = "rbxassetid://114505437238443",
	["music-note-2-bold"] = "rbxassetid://97445775514198",
	["music-note-2-bold-duotone"] = "rbxassetid://84821938915664",
	["music-note-2-broken"] = "rbxassetid://110795270191150",
	["music-note-2-line-duotone"] = "rbxassetid://106305774649642",
	["music-note-2-linear"] = "rbxassetid://124422417862446",
	["music-note-2-outline"] = "rbxassetid://113542403216579",
	["music-note-3-bold"] = "rbxassetid://74359292721462",
	["music-note-3-bold-duotone"] = "rbxassetid://128772593780589",
	["music-note-3-broken"] = "rbxassetid://138904650833162",
	["music-note-3-line-duotone"] = "rbxassetid://107984151010982",
	["music-note-3-linear"] = "rbxassetid://112123345947493",
	["music-note-3-outline"] = "rbxassetid://73043481083932",
	["music-note-4-bold"] = "rbxassetid://120478072705612",
	["music-note-4-bold-duotone"] = "rbxassetid://118231070550694",
	["music-note-4-broken"] = "rbxassetid://129928857382125",
	["music-note-4-line-duotone"] = "rbxassetid://100364698931996",
	["music-note-4-linear"] = "rbxassetid://121099010197991",
	["music-note-4-outline"] = "rbxassetid://92103896684446",
	["music-note-bold"] = "rbxassetid://123865998868867",
	["music-note-bold-duotone"] = "rbxassetid://85783524309379",
	["music-note-broken"] = "rbxassetid://95254876832635",
	["music-note-line-duotone"] = "rbxassetid://92954161261418",
	["music-note-linear"] = "rbxassetid://110633917017421",
	["music-note-outline"] = "rbxassetid://112042254490057",
	["music-note-slider-2-bold"] = "rbxassetid://104076906079561",
	["music-note-slider-2-bold-duotone"] = "rbxassetid://97739182728057",
	["music-note-slider-2-broken"] = "rbxassetid://130542599756143",
	["music-note-slider-2-line-duotone"] = "rbxassetid://85229961147234",
	["music-note-slider-2-linear"] = "rbxassetid://89109498841708",
	["music-note-slider-2-outline"] = "rbxassetid://132208957655361",
	["music-note-slider-bold"] = "rbxassetid://125710688927378",
	["music-note-slider-bold-duotone"] = "rbxassetid://126792593883696",
	["music-note-slider-broken"] = "rbxassetid://100325509826592",
	["music-note-slider-line-duotone"] = "rbxassetid://114733775855757",
	["music-note-slider-linear"] = "rbxassetid://134815568882109",
	["music-note-slider-outline"] = "rbxassetid://102178747945413",
	["music-notes-bold"] = "rbxassetid://125493609770475",
	["music-notes-bold-duotone"] = "rbxassetid://76837023378376",
	["music-notes-broken"] = "rbxassetid://81100102953188",
	["music-notes-line-duotone"] = "rbxassetid://81636618827682",
	["music-notes-linear"] = "rbxassetid://105009785127858",
	["music-notes-outline"] = "rbxassetid://106173515258879",
	["muted-bold"] = "rbxassetid://138304661448495",
	["muted-bold-duotone"] = "rbxassetid://125252477018508",
	["muted-broken"] = "rbxassetid://74145583442183",
	["muted-line-duotone"] = "rbxassetid://74335073143006",
	["muted-linear"] = "rbxassetid://132802474234701",
	["muted-outline"] = "rbxassetid://122405461080791",
	["notebook-bold"] = "rbxassetid://139800895080670",
	["notebook-bold-1"] = "rbxassetid://136970416308599",
	["notebook-bold-duotone"] = "rbxassetid://103643144053567",
	["notebook-bold-duotone-1"] = "rbxassetid://121793917782137",
	["notebook-bookmark-bold"] = "rbxassetid://96124487254608",
	["notebook-bookmark-bold-duotone"] = "rbxassetid://85248665119056",
	["notebook-bookmark-broken"] = "rbxassetid://70920949950123",
	["notebook-bookmark-line-duotone"] = "rbxassetid://81889052766333",
	["notebook-bookmark-linear"] = "rbxassetid://122996510946203",
	["notebook-bookmark-outline"] = "rbxassetid://72763331268321",
	["notebook-broken"] = "rbxassetid://93805206667332",
	["notebook-broken-1"] = "rbxassetid://84826991006316",
	["notebook-line-duotone"] = "rbxassetid://129816439286601",
	["notebook-line-duotone-1"] = "rbxassetid://75723381651493",
	["notebook-linear"] = "rbxassetid://110145863290341",
	["notebook-linear-1"] = "rbxassetid://93175221116629",
	["notebook-minimalistic-bold"] = "rbxassetid://101747599077050",
	["notebook-minimalistic-bold-duotone"] = "rbxassetid://119079666356878",
	["notebook-minimalistic-broken"] = "rbxassetid://134853482121594",
	["notebook-minimalistic-line-duotone"] = "rbxassetid://127611530172274",
	["notebook-minimalistic-linear"] = "rbxassetid://116043291227065",
	["notebook-minimalistic-outline"] = "rbxassetid://98514530389045",
	["notebook-outline"] = "rbxassetid://128492400365371",
	["notebook-outline-1"] = "rbxassetid://81338492916266",
	["notebook-square-bold"] = "rbxassetid://130858891028085",
	["notebook-square-bold-duotone"] = "rbxassetid://90897028383125",
	["notebook-square-broken"] = "rbxassetid://127936123394235",
	["notebook-square-line-duotone"] = "rbxassetid://117577588560141",
	["notebook-square-linear"] = "rbxassetid://107377022037314",
	["notebook-square-outline"] = "rbxassetid://131208945456273",
	["notes-bold"] = "rbxassetid://116168334467542",
	["notes-bold-duotone"] = "rbxassetid://117437209039137",
	["notes-broken"] = "rbxassetid://95236602895750",
	["notes-line-duotone"] = "rbxassetid://137405585818599",
	["notes-linear"] = "rbxassetid://120555602198188",
	["notes-minimalistic-bold"] = "rbxassetid://125360237781928",
	["notes-minimalistic-bold-duotone"] = "rbxassetid://75588535893480",
	["notes-minimalistic-broken"] = "rbxassetid://84527450394782",
	["notes-minimalistic-line-duotone"] = "rbxassetid://86330900292441",
	["notes-minimalistic-linear"] = "rbxassetid://99357342963913",
	["notes-minimalistic-outline"] = "rbxassetid://97758214694574",
	["notes-outline"] = "rbxassetid://74592713281093",
	["notification-lines-remove-bold"] = "rbxassetid://130830973153831",
	["notification-lines-remove-bold-duotone"] = "rbxassetid://123323519615154",
	["notification-lines-remove-broken"] = "rbxassetid://73959436280811",
	["notification-lines-remove-line-duotone"] = "rbxassetid://80871715847868",
	["notification-lines-remove-linear"] = "rbxassetid://139221326963052",
	["notification-lines-remove-outline"] = "rbxassetid://94830314794397",
	["notification-remove-bold"] = "rbxassetid://76779394800746",
	["notification-remove-bold-duotone"] = "rbxassetid://75474100848194",
	["notification-remove-broken"] = "rbxassetid://84582107841913",
	["notification-remove-line-duotone"] = "rbxassetid://98326032774091",
	["notification-remove-linear"] = "rbxassetid://91984555352136",
	["notification-remove-outline"] = "rbxassetid://106048720796796",
	["notification-unread-bold"] = "rbxassetid://139787932372978",
	["notification-unread-bold-duotone"] = "rbxassetid://94413546315953",
	["notification-unread-broken"] = "rbxassetid://107855221369034",
	["notification-unread-line-duotone"] = "rbxassetid://90689162144541",
	["notification-unread-linear"] = "rbxassetid://128034361728254",
	["notification-unread-lines-bold"] = "rbxassetid://101280095447381",
	["notification-unread-lines-bold-duotone"] = "rbxassetid://120601948342129",
	["notification-unread-lines-broken"] = "rbxassetid://138843023964713",
	["notification-unread-lines-line-duotone"] = "rbxassetid://138790024078724",
	["notification-unread-lines-linear"] = "rbxassetid://136911603207160",
	["notification-unread-lines-outline"] = "rbxassetid://109097858294042",
	["notification-unread-outline"] = "rbxassetid://129912231941146",
	["object-scan-bold"] = "rbxassetid://108611247538232",
	["object-scan-bold-duotone"] = "rbxassetid://95291564288040",
	["object-scan-broken"] = "rbxassetid://99919851294933",
	["object-scan-line-duotone"] = "rbxassetid://130941362321942",
	["object-scan-linear"] = "rbxassetid://109215840894155",
	["object-scan-outline"] = "rbxassetid://87437841476565",
	["outgoing-call-bold"] = "rbxassetid://114725326453202",
	["outgoing-call-bold-duotone"] = "rbxassetid://100579456022664",
	["outgoing-call-broken"] = "rbxassetid://107716145297574",
	["outgoing-call-line-duotone"] = "rbxassetid://87188283274556",
	["outgoing-call-linear"] = "rbxassetid://114163929711550",
	["outgoing-call-outline"] = "rbxassetid://117786907552941",
	["outgoing-call-rounded-bold"] = "rbxassetid://139638671952745",
	["outgoing-call-rounded-bold-duotone"] = "rbxassetid://123535875697973",
	["outgoing-call-rounded-broken"] = "rbxassetid://137043312577075",
	["outgoing-call-rounded-line-duotone"] = "rbxassetid://72535129516227",
	["outgoing-call-rounded-linear"] = "rbxassetid://95419295482882",
	["outgoing-call-rounded-outline"] = "rbxassetid://78394573489351",
	["oven-mitts-bold"] = "rbxassetid://116254499847389",
	["oven-mitts-bold-duotone"] = "rbxassetid://88023226304974",
	["oven-mitts-broken"] = "rbxassetid://115082902633233",
	["oven-mitts-line-duotone"] = "rbxassetid://140272840239983",
	["oven-mitts-linear"] = "rbxassetid://105285849692202",
	["oven-mitts-minimalistic-bold"] = "rbxassetid://101629105567959",
	["oven-mitts-minimalistic-bold-duotone"] = "rbxassetid://96370456759167",
	["oven-mitts-minimalistic-broken"] = "rbxassetid://116746406670771",
	["oven-mitts-minimalistic-line-duotone"] = "rbxassetid://77691104077510",
	["oven-mitts-minimalistic-linear"] = "rbxassetid://103506825255191",
	["oven-mitts-minimalistic-outline"] = "rbxassetid://107190885512923",
	["oven-mitts-outline"] = "rbxassetid://92220150578339",
	["paint-roller-bold"] = "rbxassetid://115221684337796",
	["paint-roller-bold-duotone"] = "rbxassetid://126279426815551",
	["paint-roller-broken"] = "rbxassetid://116668348661765",
	["paint-roller-line-duotone"] = "rbxassetid://135390377434819",
	["paint-roller-linear"] = "rbxassetid://94641740521436",
	["paint-roller-outline"] = "rbxassetid://106263837979483",
	["palette-bold"] = "rbxassetid://71228091130971",
	["palette-bold-duotone"] = "rbxassetid://113995681469609",
	["palette-broken"] = "rbxassetid://137876898580061",
	["palette-line-duotone"] = "rbxassetid://127397149369188",
	["palette-linear"] = "rbxassetid://77900128560816",
	["palette-outline"] = "rbxassetid://133100038211929",
	["palette-round-bold"] = "rbxassetid://135940003948216",
	["palette-round-bold-duotone"] = "rbxassetid://122356726770472",
	["palette-round-broken"] = "rbxassetid://99581268794402",
	["palette-round-line-duotone"] = "rbxassetid://75841543303509",
	["palette-round-linear"] = "rbxassetid://108131416289685",
	["palette-round-outline"] = "rbxassetid://125933567210555",
	["pallete-2-bold"] = "rbxassetid://82581293307519",
	["pallete-2-bold-duotone"] = "rbxassetid://128688531960821",
	["pallete-2-broken"] = "rbxassetid://121357106757054",
	["pallete-2-line-duotone"] = "rbxassetid://105800090036122",
	["pallete-2-linear"] = "rbxassetid://75259537605177",
	["pallete-2-outline"] = "rbxassetid://97781229744044",
	["panorama-bold"] = "rbxassetid://129062576724229",
	["panorama-bold-duotone"] = "rbxassetid://116231579565491",
	["panorama-broken"] = "rbxassetid://88757481687007",
	["panorama-line-duotone"] = "rbxassetid://82643393592880",
	["panorama-linear"] = "rbxassetid://75329456953170",
	["panorama-outline"] = "rbxassetid://129353777636309",
	["paper-bin-bold"] = "rbxassetid://85298397038910",
	["paper-bin-bold-duotone"] = "rbxassetid://84445593993449",
	["paper-bin-broken"] = "rbxassetid://117830623739200",
	["paper-bin-line-duotone"] = "rbxassetid://104072072970534",
	["paper-bin-linear"] = "rbxassetid://88798761206441",
	["paper-bin-outline"] = "rbxassetid://103009203455397",
	["paperclip-2-bold"] = "rbxassetid://112816150233126",
	["paperclip-2-bold-duotone"] = "rbxassetid://70555216585532",
	["paperclip-2-broken"] = "rbxassetid://82146340546149",
	["paperclip-2-line-duotone"] = "rbxassetid://85294335054736",
	["paperclip-2-linear"] = "rbxassetid://121288328376393",
	["paperclip-2-outline"] = "rbxassetid://122394689623346",
	["paperclip-bold"] = "rbxassetid://110226788873111",
	["paperclip-bold-duotone"] = "rbxassetid://70531383991590",
	["paperclip-broken"] = "rbxassetid://99154999556498",
	["paperclip-line-duotone"] = "rbxassetid://104628872016332",
	["paperclip-linear"] = "rbxassetid://115448889935440",
	["paperclip-outline"] = "rbxassetid://94536280518497",
	["paperclip-rounded-2-bold"] = "rbxassetid://95549443574022",
	["paperclip-rounded-2-bold-duotone"] = "rbxassetid://106667342402538",
	["paperclip-rounded-2-broken"] = "rbxassetid://80713211717774",
	["paperclip-rounded-2-line-duotone"] = "rbxassetid://110330063143290",
	["paperclip-rounded-2-linear"] = "rbxassetid://120116976783874",
	["paperclip-rounded-2-outline"] = "rbxassetid://126432627071114",
	["paperclip-rounded-bold"] = "rbxassetid://96771707508519",
	["paperclip-rounded-bold-duotone"] = "rbxassetid://121511461467247",
	["paperclip-rounded-broken"] = "rbxassetid://122401744869757",
	["paperclip-rounded-line-duotone"] = "rbxassetid://98191920646150",
	["paperclip-rounded-linear"] = "rbxassetid://78238371768428",
	["paperclip-rounded-outline"] = "rbxassetid://97103607036856",
	["paragraph-spacing-bold"] = "rbxassetid://90239604766759",
	["paragraph-spacing-bold-duotone"] = "rbxassetid://130779861421762",
	["paragraph-spacing-broken"] = "rbxassetid://93391614195346",
	["paragraph-spacing-line-duotone"] = "rbxassetid://113880782554356",
	["paragraph-spacing-linear"] = "rbxassetid://130401307944608",
	["paragraph-spacing-outline"] = "rbxassetid://107149082018050",
	["passport-bold"] = "rbxassetid://116022167541465",
	["passport-bold-duotone"] = "rbxassetid://77897118413949",
	["passport-broken"] = "rbxassetid://117139551434504",
	["passport-line-duotone"] = "rbxassetid://100113895199350",
	["passport-linear"] = "rbxassetid://98159838815217",
	["passport-minimalistic-bold"] = "rbxassetid://76249147601706",
	["passport-minimalistic-bold-duotone"] = "rbxassetid://78168015804730",
	["passport-minimalistic-broken"] = "rbxassetid://86620723857347",
	["passport-minimalistic-line-duotone"] = "rbxassetid://114309620945555",
	["passport-minimalistic-linear"] = "rbxassetid://119045532707775",
	["passport-minimalistic-outline"] = "rbxassetid://99796932792577",
	["passport-outline"] = "rbxassetid://85010212923729",
	["password-bold"] = "rbxassetid://108958062185057",
	["password-bold-duotone"] = "rbxassetid://123740684525410",
	["password-broken"] = "rbxassetid://71968361844940",
	["password-line-duotone"] = "rbxassetid://117293006021844",
	["password-linear"] = "rbxassetid://97734788810682",
	["password-minimalistic-bold"] = "rbxassetid://114975848070011",
	["password-minimalistic-bold-duotone"] = "rbxassetid://76391372980493",
	["password-minimalistic-broken"] = "rbxassetid://71837202364373",
	["password-minimalistic-input-bold"] = "rbxassetid://135265823252301",
	["password-minimalistic-input-bold-duotone"] = "rbxassetid://82438594697948",
	["password-minimalistic-input-broken"] = "rbxassetid://120628359932042",
	["password-minimalistic-input-line-duotone"] = "rbxassetid://140081219703719",
	["password-minimalistic-input-linear"] = "rbxassetid://140034872312829",
	["password-minimalistic-input-outline"] = "rbxassetid://74953855012007",
	["password-minimalistic-line-duotone"] = "rbxassetid://87531677339467",
	["password-minimalistic-linear"] = "rbxassetid://129505987492813",
	["password-minimalistic-outline"] = "rbxassetid://110850683729807",
	["password-outline"] = "rbxassetid://126154081119684",
	["pause-bold"] = "rbxassetid://108033303358492",
	["pause-bold-duotone"] = "rbxassetid://100454858991095",
	["pause-broken"] = "rbxassetid://109243067255078",
	["pause-circle-bold"] = "rbxassetid://90119286381163",
	["pause-circle-bold-duotone"] = "rbxassetid://133027231450847",
	["pause-circle-broken"] = "rbxassetid://107214664249819",
	["pause-circle-line-duotone"] = "rbxassetid://78205667769516",
	["pause-circle-linear"] = "rbxassetid://107020493231790",
	["pause-circle-outline"] = "rbxassetid://96456834373506",
	["pause-line-duotone"] = "rbxassetid://72323489564861",
	["pause-linear"] = "rbxassetid://79031664551825",
	["pause-outline"] = "rbxassetid://111927212661867",
	["paw-bold"] = "rbxassetid://86004936341358",
	["paw-bold-duotone"] = "rbxassetid://117621402193977",
	["paw-broken"] = "rbxassetid://97102627340560",
	["paw-line-duotone"] = "rbxassetid://138307824840143",
	["paw-linear"] = "rbxassetid://115795977829142",
	["paw-outline"] = "rbxassetid://78389972215399",
	["pen-2-bold"] = "rbxassetid://79579669580124",
	["pen-2-bold-duotone"] = "rbxassetid://71052170213333",
	["pen-2-broken"] = "rbxassetid://128818199326492",
	["pen-2-line-duotone"] = "rbxassetid://131601636680992",
	["pen-2-linear"] = "rbxassetid://85817156087387",
	["pen-2-outline"] = "rbxassetid://139754970658751",
	["pen-bold"] = "rbxassetid://139224507144471",
	["pen-bold-duotone"] = "rbxassetid://111586157564043",
	["pen-broken"] = "rbxassetid://89167867241160",
	["pen-line-duotone"] = "rbxassetid://140118887022175",
	["pen-linear"] = "rbxassetid://79051750479308",
	["pen-new-round-bold"] = "rbxassetid://139995667511791",
	["pen-new-round-bold-duotone"] = "rbxassetid://95147697847316",
	["pen-new-round-broken"] = "rbxassetid://109655109430564",
	["pen-new-round-line-duotone"] = "rbxassetid://98032132994976",
	["pen-new-round-linear"] = "rbxassetid://133908205387272",
	["pen-new-round-outline"] = "rbxassetid://90253094281911",
	["pen-new-square-bold"] = "rbxassetid://107532273565583",
	["pen-new-square-bold-duotone"] = "rbxassetid://116254975535301",
	["pen-new-square-broken"] = "rbxassetid://106345809329767",
	["pen-new-square-line-duotone"] = "rbxassetid://140037094025139",
	["pen-new-square-linear"] = "rbxassetid://94417659863310",
	["pen-new-square-outline"] = "rbxassetid://106675040806677",
	["pen-outline"] = "rbxassetid://137850322431385",
	["people-nearby-bold"] = "rbxassetid://93753043517782",
	["people-nearby-bold-duotone"] = "rbxassetid://122708768262598",
	["people-nearby-broken"] = "rbxassetid://134064166427618",
	["people-nearby-line-duotone"] = "rbxassetid://86846545880090",
	["people-nearby-linear"] = "rbxassetid://95108929862231",
	["people-nearby-outline"] = "rbxassetid://137027674945410",
	["perfume-bold"] = "rbxassetid://89665077488198",
	["perfume-bold-duotone"] = "rbxassetid://106907565530555",
	["perfume-broken"] = "rbxassetid://89007725804538",
	["perfume-line-duotone"] = "rbxassetid://109513376723884",
	["perfume-linear"] = "rbxassetid://86153628175247",
	["perfume-outline"] = "rbxassetid://120337110098764",
	["phone-bold"] = "rbxassetid://106627490150757",
	["phone-bold-duotone"] = "rbxassetid://105399738036336",
	["phone-broken"] = "rbxassetid://106948073992840",
	["phone-calling-bold"] = "rbxassetid://118497451278440",
	["phone-calling-bold-duotone"] = "rbxassetid://126200697697218",
	["phone-calling-broken"] = "rbxassetid://91858425012137",
	["phone-calling-line-duotone"] = "rbxassetid://130038322606970",
	["phone-calling-linear"] = "rbxassetid://114832264459365",
	["phone-calling-outline"] = "rbxassetid://136113639169928",
	["phone-calling-rounded-bold"] = "rbxassetid://126846816166614",
	["phone-calling-rounded-bold-duotone"] = "rbxassetid://123055958911116",
	["phone-calling-rounded-broken"] = "rbxassetid://120107769194485",
	["phone-calling-rounded-line-duotone"] = "rbxassetid://131100384959679",
	["phone-calling-rounded-linear"] = "rbxassetid://119410186704163",
	["phone-calling-rounded-outline"] = "rbxassetid://124728980083282",
	["phone-line-duotone"] = "rbxassetid://93888520584767",
	["phone-linear"] = "rbxassetid://125632284485576",
	["phone-outline"] = "rbxassetid://85307309992736",
	["phone-rounded-bold"] = "rbxassetid://138803353466491",
	["phone-rounded-bold-duotone"] = "rbxassetid://100488589597132",
	["phone-rounded-broken"] = "rbxassetid://95384402364799",
	["phone-rounded-line-duotone"] = "rbxassetid://122784009020712",
	["phone-rounded-linear"] = "rbxassetid://113434773826498",
	["phone-rounded-outline"] = "rbxassetid://134483378057293",
	["pie-chart-2-bold"] = "rbxassetid://119052305114673",
	["pie-chart-2-bold-duotone"] = "rbxassetid://86676416750937",
	["pie-chart-2-broken"] = "rbxassetid://74379584825993",
	["pie-chart-2-line-duotone"] = "rbxassetid://71205569857687",
	["pie-chart-2-linear"] = "rbxassetid://102595883999811",
	["pie-chart-2-outline"] = "rbxassetid://83618773121729",
	["pie-chart-3-bold"] = "rbxassetid://75874792169097",
	["pie-chart-3-bold-duotone"] = "rbxassetid://86386370487576",
	["pie-chart-3-broken"] = "rbxassetid://72276628854934",
	["pie-chart-3-line-duotone"] = "rbxassetid://90961787540520",
	["pie-chart-3-linear"] = "rbxassetid://75953519583630",
	["pie-chart-3-outline"] = "rbxassetid://126407321100169",
	["pie-chart-bold"] = "rbxassetid://116180090774230",
	["pie-chart-bold-duotone"] = "rbxassetid://124998778267410",
	["pie-chart-broken"] = "rbxassetid://72148835759038",
	["pie-chart-line-duotone"] = "rbxassetid://104788848341873",
	["pie-chart-linear"] = "rbxassetid://106803434251458",
	["pie-chart-outline"] = "rbxassetid://138970603694485",
	["pill-bold"] = "rbxassetid://100372428511072",
	["pill-bold-duotone"] = "rbxassetid://135844002516591",
	["pill-broken"] = "rbxassetid://87974723490914",
	["pill-line-duotone"] = "rbxassetid://123144668127693",
	["pill-linear"] = "rbxassetid://96352981256656",
	["pill-outline"] = "rbxassetid://71967589047817",
	["pills-2-bold"] = "rbxassetid://118250365651780",
	["pills-2-bold-duotone"] = "rbxassetid://108858405290644",
	["pills-2-broken"] = "rbxassetid://132099131736182",
	["pills-2-line-duotone"] = "rbxassetid://92844877154419",
	["pills-2-linear"] = "rbxassetid://122955557246965",
	["pills-2-outline"] = "rbxassetid://73925060334432",
	["pills-3-bold"] = "rbxassetid://72133979211424",
	["pills-3-bold-duotone"] = "rbxassetid://72513301563211",
	["pills-3-broken"] = "rbxassetid://89663614825029",
	["pills-3-line-duotone"] = "rbxassetid://124576652624508",
	["pills-3-linear"] = "rbxassetid://99309729222262",
	["pills-3-outline"] = "rbxassetid://135607563530679",
	["pills-bold"] = "rbxassetid://78028338389518",
	["pills-bold-duotone"] = "rbxassetid://131491941224212",
	["pills-broken"] = "rbxassetid://103022575468419",
	["pills-line-duotone"] = "rbxassetid://121116608781340",
	["pills-linear"] = "rbxassetid://78401433637561",
	["pills-outline"] = "rbxassetid://107437650521518",
	["pin-bold"] = "rbxassetid://81516746276415",
	["pin-bold-duotone"] = "rbxassetid://118698282404577",
	["pin-broken"] = "rbxassetid://121203923983610",
	["pin-circle-bold"] = "rbxassetid://99319242174185",
	["pin-circle-bold-duotone"] = "rbxassetid://90404611590729",
	["pin-circle-broken"] = "rbxassetid://108219043407326",
	["pin-circle-line-duotone"] = "rbxassetid://77094302274514",
	["pin-circle-linear"] = "rbxassetid://137148545391842",
	["pin-circle-outline"] = "rbxassetid://119277827513937",
	["pin-line-duotone"] = "rbxassetid://85967228536514",
	["pin-linear"] = "rbxassetid://135228566547657",
	["pin-list-bold"] = "rbxassetid://127244881692694",
	["pin-list-bold-duotone"] = "rbxassetid://88595250249200",
	["pin-list-broken"] = "rbxassetid://98250238890164",
	["pin-list-line-duotone"] = "rbxassetid://120006581270700",
	["pin-list-linear"] = "rbxassetid://78901913518507",
	["pin-list-outline"] = "rbxassetid://102914514800164",
	["pin-outline"] = "rbxassetid://94963834932557",
	["pip-2-bold"] = "rbxassetid://95652338235167",
	["pip-2-bold-duotone"] = "rbxassetid://101318806554553",
	["pip-2-broken"] = "rbxassetid://102352471888099",
	["pip-2-line-duotone"] = "rbxassetid://117879422993917",
	["pip-2-linear"] = "rbxassetid://110116530511737",
	["pip-2-outline"] = "rbxassetid://129288432485625",
	["pip-bold"] = "rbxassetid://74918487335973",
	["pip-bold-duotone"] = "rbxassetid://94395542781001",
	["pip-broken"] = "rbxassetid://99073967267286",
	["pip-line-duotone"] = "rbxassetid://129321556012757",
	["pip-linear"] = "rbxassetid://105362124938126",
	["pip-outline"] = "rbxassetid://93428725882602",
	["pipette-bold"] = "rbxassetid://133581508341712",
	["pipette-bold-duotone"] = "rbxassetid://139641307902690",
	["pipette-broken"] = "rbxassetid://75655585381237",
	["pipette-line-duotone"] = "rbxassetid://121985712661421",
	["pipette-linear"] = "rbxassetid://78963687079460",
	["pipette-outline"] = "rbxassetid://92869847198403",
	["plaaylist-minimalistic-bold"] = "rbxassetid://101958669557540",
	["plaaylist-minimalistic-bold-duotone"] = "rbxassetid://90265124957979",
	["plaaylist-minimalistic-broken"] = "rbxassetid://105680350170445",
	["plaaylist-minimalistic-line-duotone"] = "rbxassetid://113979757712051",
	["plaaylist-minimalistic-linear"] = "rbxassetid://135180807831299",
	["plaaylist-minimalistic-outline"] = "rbxassetid://115446488202403",
	["plain-2-bold"] = "rbxassetid://135764877723540",
	["plain-2-bold-duotone"] = "rbxassetid://92761612440706",
	["plain-2-broken"] = "rbxassetid://121480457634967",
	["plain-2-line-duotone"] = "rbxassetid://125814446675034",
	["plain-2-linear"] = "rbxassetid://139689249851113",
	["plain-2-outline"] = "rbxassetid://74590504224437",
	["plain-3-bold"] = "rbxassetid://110444508953815",
	["plain-3-bold-duotone"] = "rbxassetid://73262121764010",
	["plain-3-broken"] = "rbxassetid://83395226620234",
	["plain-3-line-duotone"] = "rbxassetid://132629987647742",
	["plain-3-linear"] = "rbxassetid://138081743161851",
	["plain-3-outline"] = "rbxassetid://111096884411353",
	["plain-bold"] = "rbxassetid://104436508665228",
	["plain-bold-duotone"] = "rbxassetid://125044400085010",
	["plain-broken"] = "rbxassetid://110982047244538",
	["plain-line-duotone"] = "rbxassetid://135519974136997",
	["plain-linear"] = "rbxassetid://116582178325477",
	["plain-outline"] = "rbxassetid://111885722718655",
	["planet-2-bold"] = "rbxassetid://97685269906778",
	["planet-2-bold-duotone"] = "rbxassetid://130069391921036",
	["planet-2-broken"] = "rbxassetid://107406813304145",
	["planet-2-line-duotone"] = "rbxassetid://92985225969298",
	["planet-2-linear"] = "rbxassetid://115286033338718",
	["planet-2-outline"] = "rbxassetid://130915534221207",
	["planet-3-bold"] = "rbxassetid://114584522323443",
	["planet-3-bold-duotone"] = "rbxassetid://138139681750902",
	["planet-3-broken"] = "rbxassetid://124522494588031",
	["planet-3-line-duotone"] = "rbxassetid://85758320778133",
	["planet-3-linear"] = "rbxassetid://133557027205352",
	["planet-3-outline"] = "rbxassetid://124733380879873",
	["planet-4-bold"] = "rbxassetid://126853183441271",
	["planet-4-bold-duotone"] = "rbxassetid://110933914451189",
	["planet-4-broken"] = "rbxassetid://131522234746463",
	["planet-4-line-duotone"] = "rbxassetid://115142346622642",
	["planet-4-linear"] = "rbxassetid://122406740041082",
	["planet-4-outline"] = "rbxassetid://98964372338924",
	["planet-bold"] = "rbxassetid://110926118391987",
	["planet-bold-duotone"] = "rbxassetid://87833299354736",
	["planet-broken"] = "rbxassetid://70995120446421",
	["planet-line-duotone"] = "rbxassetid://117338641327344",
	["planet-linear"] = "rbxassetid://78094309343073",
	["planet-outline"] = "rbxassetid://112602848166679",
	["plate-bold"] = "rbxassetid://131126152251497",
	["plate-bold-duotone"] = "rbxassetid://92968039230245",
	["plate-broken"] = "rbxassetid://138163898487093",
	["plate-line-duotone"] = "rbxassetid://111098798052604",
	["plate-linear"] = "rbxassetid://108175384662985",
	["plate-outline"] = "rbxassetid://113859778720028",
	["play-bold"] = "rbxassetid://94251290360710",
	["play-bold-duotone"] = "rbxassetid://94651018756041",
	["play-broken"] = "rbxassetid://107986264607879",
	["play-circle-bold"] = "rbxassetid://126174487049903",
	["play-circle-bold-duotone"] = "rbxassetid://79056958803029",
	["play-circle-broken"] = "rbxassetid://125443121949639",
	["play-circle-line-duotone"] = "rbxassetid://73436919172084",
	["play-circle-linear"] = "rbxassetid://116494241123123",
	["play-circle-outline"] = "rbxassetid://87429238520331",
	["play-line-duotone"] = "rbxassetid://128192205547505",
	["play-linear"] = "rbxassetid://134330694652001",
	["play-outline"] = "rbxassetid://98384714205476",
	["play-stream-bold"] = "rbxassetid://71973979059922",
	["play-stream-bold-duotone"] = "rbxassetid://105152964809195",
	["play-stream-broken"] = "rbxassetid://75174566664577",
	["play-stream-line-duotone"] = "rbxassetid://99837057062129",
	["play-stream-linear"] = "rbxassetid://128359617893313",
	["play-stream-outline"] = "rbxassetid://89105642182726",
	["playback-speed-bold"] = "rbxassetid://75658442425524",
	["playback-speed-bold-duotone"] = "rbxassetid://93998213222149",
	["playback-speed-broken"] = "rbxassetid://112427331466536",
	["playback-speed-line-duotone"] = "rbxassetid://132253174377481",
	["playback-speed-linear"] = "rbxassetid://128057611209522",
	["playback-speed-outline"] = "rbxassetid://99081098513773",
	["playlist-2-bold"] = "rbxassetid://101883736307128",
	["playlist-2-bold-duotone"] = "rbxassetid://91263908838558",
	["playlist-2-broken"] = "rbxassetid://95307250176805",
	["playlist-2-line-duotone"] = "rbxassetid://83539952218364",
	["playlist-2-linear"] = "rbxassetid://70550460702374",
	["playlist-2-outline"] = "rbxassetid://108879487727985",
	["playlist-bold"] = "rbxassetid://132670286884790",
	["playlist-bold-duotone"] = "rbxassetid://74988205470510",
	["playlist-broken"] = "rbxassetid://122661686236412",
	["playlist-line-duotone"] = "rbxassetid://138267624905089",
	["playlist-linear"] = "rbxassetid://116891784095684",
	["playlist-minimalistic-2-bold"] = "rbxassetid://134106383085691",
	["playlist-minimalistic-2-bold-duotone"] = "rbxassetid://73294544125748",
	["playlist-minimalistic-2-broken"] = "rbxassetid://137982264070301",
	["playlist-minimalistic-2-line-duotone"] = "rbxassetid://97051975762085",
	["playlist-minimalistic-2-linear"] = "rbxassetid://121495572012041",
	["playlist-minimalistic-2-outline"] = "rbxassetid://74653587601880",
	["playlist-minimalistic-3-bold"] = "rbxassetid://92247757217964",
	["playlist-minimalistic-3-bold-duotone"] = "rbxassetid://102994442590003",
	["playlist-minimalistic-3-broken"] = "rbxassetid://90829530285366",
	["playlist-minimalistic-3-line-duotone"] = "rbxassetid://110197860023861",
	["playlist-minimalistic-3-linear"] = "rbxassetid://99867344439781",
	["playlist-minimalistic-3-outline"] = "rbxassetid://133862735291458",
	["playlist-outline"] = "rbxassetid://123116313677100",
	["plug-circle-bold"] = "rbxassetid://138180123830220",
	["plug-circle-bold-duotone"] = "rbxassetid://91215598972060",
	["plug-circle-broken"] = "rbxassetid://140491902768964",
	["plug-circle-line-duotone"] = "rbxassetid://124034540264300",
	["plug-circle-linear"] = "rbxassetid://98551790337824",
	["plug-circle-outline"] = "rbxassetid://78479862748117",
	["plus-minus-bold"] = "rbxassetid://104295007565085",
	["plus-minus-bold-duotone"] = "rbxassetid://127958266781009",
	["plus-minus-broken"] = "rbxassetid://130633397037397",
	["plus-minus-line-duotone"] = "rbxassetid://101374580071139",
	["plus-minus-linear"] = "rbxassetid://109108094582727",
	["plus-minus-outline"] = "rbxassetid://105460082222068",
	["podcast-bold"] = "rbxassetid://73356483225559",
	["podcast-bold-duotone"] = "rbxassetid://110963458127932",
	["podcast-broken"] = "rbxassetid://96972284410551",
	["podcast-line-duotone"] = "rbxassetid://128144697763975",
	["podcast-linear"] = "rbxassetid://73047404052535",
	["podcast-outline"] = "rbxassetid://83174682184219",
	["point-on-map-bold"] = "rbxassetid://71186034817192",
	["point-on-map-bold-duotone"] = "rbxassetid://128032422428576",
	["point-on-map-broken"] = "rbxassetid://120329884954299",
	["point-on-map-line-duotone"] = "rbxassetid://101258889124741",
	["point-on-map-linear"] = "rbxassetid://95378604973673",
	["point-on-map-outline"] = "rbxassetid://96250901575148",
	["point-on-map-perspective-bold"] = "rbxassetid://110360883026668",
	["point-on-map-perspective-bold-duotone"] = "rbxassetid://109048427130425",
	["point-on-map-perspective-broken"] = "rbxassetid://118804623701303",
	["point-on-map-perspective-line-duotone"] = "rbxassetid://119179717823549",
	["point-on-map-perspective-linear"] = "rbxassetid://121862721156388",
	["point-on-map-perspective-outline"] = "rbxassetid://136114233348533",
	["posts-carousel-horizontal-bold"] = "rbxassetid://116942123304048",
	["posts-carousel-horizontal-bold-duotone"] = "rbxassetid://78754037102702",
	["posts-carousel-horizontal-broken"] = "rbxassetid://130298954909700",
	["posts-carousel-horizontal-line-duotone"] = "rbxassetid://81179365313774",
	["posts-carousel-horizontal-linear"] = "rbxassetid://119159680696179",
	["posts-carousel-horizontal-outline"] = "rbxassetid://85603437956562",
	["posts-carousel-vertical-bold"] = "rbxassetid://89038238613961",
	["posts-carousel-vertical-bold-duotone"] = "rbxassetid://72679842003208",
	["posts-carousel-vertical-broken"] = "rbxassetid://94871156141357",
	["posts-carousel-vertical-line-duotone"] = "rbxassetid://98008695280482",
	["posts-carousel-vertical-linear"] = "rbxassetid://109234187896288",
	["posts-carousel-vertical-outline"] = "rbxassetid://92447583122530",
	["power-bold"] = "rbxassetid://116822581093037",
	["power-bold-duotone"] = "rbxassetid://112979836098775",
	["power-broken"] = "rbxassetid://94406988983037",
	["power-line-duotone"] = "rbxassetid://89492949018538",
	["power-linear"] = "rbxassetid://140690180001941",
	["power-outline"] = "rbxassetid://114104386458844",
	["presentation-graph-bold"] = "rbxassetid://116656393464390",
	["presentation-graph-bold-duotone"] = "rbxassetid://122403665119640",
	["presentation-graph-broken"] = "rbxassetid://136616585358646",
	["presentation-graph-line-duotone"] = "rbxassetid://96717943957490",
	["presentation-graph-linear"] = "rbxassetid://99931389048436",
	["presentation-graph-outline"] = "rbxassetid://133301673992793",
	["printer-2-bold"] = "rbxassetid://130778080492218",
	["printer-2-bold-duotone"] = "rbxassetid://118246260665242",
	["printer-2-broken"] = "rbxassetid://103167474604566",
	["printer-2-line-duotone"] = "rbxassetid://120099920221609",
	["printer-2-linear"] = "rbxassetid://72263018022568",
	["printer-2-outline"] = "rbxassetid://83450979352591",
	["printer-bold"] = "rbxassetid://99889574534641",
	["printer-bold-duotone"] = "rbxassetid://86171089338468",
	["printer-broken"] = "rbxassetid://138782890865116",
	["printer-line-duotone"] = "rbxassetid://113041558554215",
	["printer-linear"] = "rbxassetid://118037406295441",
	["printer-minimalistic-bold"] = "rbxassetid://81275571341906",
	["printer-minimalistic-bold-duotone"] = "rbxassetid://114791893199878",
	["printer-minimalistic-broken"] = "rbxassetid://119115912668016",
	["printer-minimalistic-line-duotone"] = "rbxassetid://134743747615820",
	["printer-minimalistic-linear"] = "rbxassetid://72954555632432",
	["printer-minimalistic-outline"] = "rbxassetid://103769715487286",
	["printer-outline"] = "rbxassetid://89242825092833",
	["programming-bold"] = "rbxassetid://71466343335951",
	["programming-bold-duotone"] = "rbxassetid://79274221484621",
	["programming-broken"] = "rbxassetid://91162927003183",
	["programming-line-duotone"] = "rbxassetid://134695685453849",
	["programming-linear"] = "rbxassetid://128841187654614",
	["programming-outline"] = "rbxassetid://74600602451059",
	["projector-bold"] = "rbxassetid://139210998852889",
	["projector-bold-duotone"] = "rbxassetid://82925938341487",
	["projector-broken"] = "rbxassetid://86203314717463",
	["projector-line-duotone"] = "rbxassetid://138639373652049",
	["projector-linear"] = "rbxassetid://108915795822336",
	["projector-outline"] = "rbxassetid://135448947431970",
	["pulse-2-bold"] = "rbxassetid://139106093250291",
	["pulse-2-bold-duotone"] = "rbxassetid://118140544072056",
	["pulse-2-broken"] = "rbxassetid://97835097975637",
	["pulse-2-line-duotone"] = "rbxassetid://85711734001012",
	["pulse-2-linear"] = "rbxassetid://139882349825161",
	["pulse-2-outline"] = "rbxassetid://97005396148892",
	["pulse-bold"] = "rbxassetid://89560893175804",
	["pulse-bold-duotone"] = "rbxassetid://139179396316272",
	["pulse-broken"] = "rbxassetid://127374037421678",
	["pulse-line-duotone"] = "rbxassetid://122293834961284",
	["pulse-linear"] = "rbxassetid://75243850068848",
	["pulse-outline"] = "rbxassetid://89976732237608",
	["qr-code-bold"] = "rbxassetid://112581659796854",
	["qr-code-bold-duotone"] = "rbxassetid://84498671397488",
	["qr-code-broken"] = "rbxassetid://109531660630315",
	["qr-code-line-duotone"] = "rbxassetid://104487792268620",
	["qr-code-linear"] = "rbxassetid://135652098262839",
	["qr-code-outline"] = "rbxassetid://113676885326330",
	["question-circle-bold"] = "rbxassetid://138795625519584",
	["question-circle-bold-duotone"] = "rbxassetid://105516252809144",
	["question-circle-broken"] = "rbxassetid://100640772440718",
	["question-circle-line-duotone"] = "rbxassetid://88473931796873",
	["question-circle-linear"] = "rbxassetid://83759727452544",
	["question-circle-outline"] = "rbxassetid://99867286906748",
	["question-square-bold"] = "rbxassetid://99401628420524",
	["question-square-bold-duotone"] = "rbxassetid://74516515616226",
	["question-square-broken"] = "rbxassetid://83747794605699",
	["question-square-line-duotone"] = "rbxassetid://123597013592550",
	["question-square-linear"] = "rbxassetid://74726826506633",
	["question-square-outline"] = "rbxassetid://82095306642285",
	["quit-full-screen-bold"] = "rbxassetid://82801632530658",
	["quit-full-screen-bold-duotone"] = "rbxassetid://80231757775194",
	["quit-full-screen-broken"] = "rbxassetid://106183253487910",
	["quit-full-screen-circle-bold"] = "rbxassetid://105519683035641",
	["quit-full-screen-circle-bold-duotone"] = "rbxassetid://83741726926212",
	["quit-full-screen-circle-broken"] = "rbxassetid://72399527817024",
	["quit-full-screen-circle-line-duotone"] = "rbxassetid://120931145898596",
	["quit-full-screen-circle-linear"] = "rbxassetid://73303452253646",
	["quit-full-screen-circle-outline"] = "rbxassetid://70766046389300",
	["quit-full-screen-line-duotone"] = "rbxassetid://95726184696207",
	["quit-full-screen-linear"] = "rbxassetid://106175468569482",
	["quit-full-screen-outline"] = "rbxassetid://131234828256707",
	["quit-full-screen-square-bold"] = "rbxassetid://98332680832491",
	["quit-full-screen-square-bold-duotone"] = "rbxassetid://114358960732596",
	["quit-full-screen-square-broken"] = "rbxassetid://71662398367057",
	["quit-full-screen-square-line-duotone"] = "rbxassetid://113782455083768",
	["quit-full-screen-square-linear"] = "rbxassetid://73049274597685",
	["quit-full-screen-square-outline"] = "rbxassetid://140342603441880",
	["quit-pip-bold"] = "rbxassetid://94122003472728",
	["quit-pip-bold-duotone"] = "rbxassetid://88156580942872",
	["quit-pip-broken"] = "rbxassetid://139483918350862",
	["quit-pip-line-duotone"] = "rbxassetid://136849467134913",
	["quit-pip-linear"] = "rbxassetid://79883076031158",
	["quit-pip-outline"] = "rbxassetid://115228264146140",
	["radar-2-bold"] = "rbxassetid://138254839603600",
	["radar-2-bold-duotone"] = "rbxassetid://108502185160318",
	["radar-2-broken"] = "rbxassetid://117067002398187",
	["radar-2-line-duotone"] = "rbxassetid://106404290722876",
	["radar-2-linear"] = "rbxassetid://94509043971234",
	["radar-2-outline"] = "rbxassetid://107000762683788",
	["radar-bold"] = "rbxassetid://131644584628608",
	["radar-bold-duotone"] = "rbxassetid://119077728194718",
	["radar-broken"] = "rbxassetid://102454223654160",
	["radar-line-duotone"] = "rbxassetid://81924243925504",
	["radar-linear"] = "rbxassetid://84870943841943",
	["radar-outline"] = "rbxassetid://103269381651152",
	["radial-blur-bold"] = "rbxassetid://132056974448622",
	["radial-blur-bold-duotone"] = "rbxassetid://77608510850455",
	["radial-blur-broken"] = "rbxassetid://92438913552987",
	["radial-blur-line-duotone"] = "rbxassetid://110469661810043",
	["radial-blur-linear"] = "rbxassetid://87454216022897",
	["radial-blur-outline"] = "rbxassetid://78701145449624",
	["radio-bold"] = "rbxassetid://107842194557490",
	["radio-bold-duotone"] = "rbxassetid://138831630707253",
	["radio-broken"] = "rbxassetid://100104782913355",
	["radio-line-duotone"] = "rbxassetid://80160162980765",
	["radio-linear"] = "rbxassetid://94555000975093",
	["radio-minimalistic-bold"] = "rbxassetid://89235653631008",
	["radio-minimalistic-bold-duotone"] = "rbxassetid://77695178669239",
	["radio-minimalistic-broken"] = "rbxassetid://140477798885251",
	["radio-minimalistic-line-duotone"] = "rbxassetid://71021808353964",
	["radio-minimalistic-linear"] = "rbxassetid://140674132849045",
	["radio-minimalistic-outline"] = "rbxassetid://103571328286486",
	["radio-outline"] = "rbxassetid://114413399924952",
	["ranking-bold"] = "rbxassetid://90937800962544",
	["ranking-bold-duotone"] = "rbxassetid://79374157768873",
	["ranking-broken"] = "rbxassetid://97277979760300",
	["ranking-line-duotone"] = "rbxassetid://102560175937558",
	["ranking-linear"] = "rbxassetid://102637532547063",
	["ranking-outline"] = "rbxassetid://78815323776097",
	["recive-square-bold"] = "rbxassetid://93342429514158",
	["recive-square-bold-duotone"] = "rbxassetid://123602448811841",
	["recive-square-broken"] = "rbxassetid://133949893029586",
	["recive-square-line-duotone"] = "rbxassetid://117231474611477",
	["recive-square-linear"] = "rbxassetid://85519735704143",
	["recive-square-outline"] = "rbxassetid://93174555185859",
	["recive-twice-square-bold"] = "rbxassetid://71439700201365",
	["recive-twice-square-bold-duotone"] = "rbxassetid://108524782304106",
	["recive-twice-square-broken"] = "rbxassetid://106425758138241",
	["recive-twice-square-line-duotone"] = "rbxassetid://73695291288247",
	["recive-twice-square-linear"] = "rbxassetid://105856251978240",
	["recive-twice-square-outline"] = "rbxassetid://106564089857349",
	["record-bold"] = "rbxassetid://122485335253573",
	["record-bold-duotone"] = "rbxassetid://120514697835705",
	["record-broken"] = "rbxassetid://118713880107381",
	["record-circle-bold"] = "rbxassetid://132489804811974",
	["record-circle-bold-1"] = "rbxassetid://86216515398982",
	["record-circle-bold-duotone"] = "rbxassetid://100211469422943",
	["record-circle-bold-duotone-1"] = "rbxassetid://74017292347233",
	["record-circle-broken"] = "rbxassetid://118946797744389",
	["record-circle-broken-1"] = "rbxassetid://114794350988371",
	["record-circle-line-duotone"] = "rbxassetid://91422461467769",
	["record-circle-line-duotone-1"] = "rbxassetid://122169646206117",
	["record-circle-linear"] = "rbxassetid://82065871376265",
	["record-circle-linear-1"] = "rbxassetid://107462186325628",
	["record-circle-outline"] = "rbxassetid://81423949986481",
	["record-circle-outline-1"] = "rbxassetid://119989987720755",
	["record-line-duotone"] = "rbxassetid://108642318815569",
	["record-linear"] = "rbxassetid://92907501947531",
	["record-minimalistic-bold"] = "rbxassetid://132191068013875",
	["record-minimalistic-bold-duotone"] = "rbxassetid://113363630369149",
	["record-minimalistic-broken"] = "rbxassetid://127385171636040",
	["record-minimalistic-line-duotone"] = "rbxassetid://132866873016156",
	["record-minimalistic-linear"] = "rbxassetid://140323634528899",
	["record-minimalistic-outline"] = "rbxassetid://101898168571397",
	["record-outline"] = "rbxassetid://120476349570587",
	["record-square-bold"] = "rbxassetid://78471724812306",
	["record-square-bold-duotone"] = "rbxassetid://72238316259372",
	["record-square-broken"] = "rbxassetid://108310097093114",
	["record-square-line-duotone"] = "rbxassetid://78318759297856",
	["record-square-linear"] = "rbxassetid://88129784635823",
	["record-square-outline"] = "rbxassetid://100031471668087",
	["reel-2-bold"] = "rbxassetid://116423317770454",
	["reel-2-bold-duotone"] = "rbxassetid://74591787282128",
	["reel-2-broken"] = "rbxassetid://104286618566802",
	["reel-2-line-duotone"] = "rbxassetid://130676639314790",
	["reel-2-linear"] = "rbxassetid://110424886166593",
	["reel-2-outline"] = "rbxassetid://100308491553443",
	["reel-bold"] = "rbxassetid://101242709875910",
	["reel-bold-duotone"] = "rbxassetid://84364745996119",
	["reel-broken"] = "rbxassetid://125139158585033",
	["reel-line-duotone"] = "rbxassetid://111982753412836",
	["reel-linear"] = "rbxassetid://97106687926785",
	["reel-outline"] = "rbxassetid://114908521667945",
	["refresh-bold"] = "rbxassetid://129337684713976",
	["refresh-bold-duotone"] = "rbxassetid://134528330846063",
	["refresh-broken"] = "rbxassetid://124571135248118",
	["refresh-circle-bold"] = "rbxassetid://134055602900175",
	["refresh-circle-bold-duotone"] = "rbxassetid://125978127272464",
	["refresh-circle-broken"] = "rbxassetid://131466620541211",
	["refresh-circle-line-duotone"] = "rbxassetid://117880878512688",
	["refresh-circle-linear"] = "rbxassetid://78990316508083",
	["refresh-circle-outline"] = "rbxassetid://115724343265349",
	["refresh-line-duotone"] = "rbxassetid://87825702883845",
	["refresh-linear"] = "rbxassetid://102103131425772",
	["refresh-outline"] = "rbxassetid://111629867439041",
	["refresh-square-bold"] = "rbxassetid://129609205924612",
	["refresh-square-bold-duotone"] = "rbxassetid://116831973251214",
	["refresh-square-broken"] = "rbxassetid://76996707302338",
	["refresh-square-line-duotone"] = "rbxassetid://128229990204760",
	["refresh-square-linear"] = "rbxassetid://107515701645926",
	["refresh-square-outline"] = "rbxassetid://97073348041202",
	["remote-controller-2-bold"] = "rbxassetid://72902150820770",
	["remote-controller-2-bold-duotone"] = "rbxassetid://80033629048312",
	["remote-controller-2-broken"] = "rbxassetid://75757331272528",
	["remote-controller-2-line-duotone"] = "rbxassetid://88564965576043",
	["remote-controller-2-linear"] = "rbxassetid://101881516079612",
	["remote-controller-2-outline"] = "rbxassetid://106650561108950",
	["remote-controller-bold"] = "rbxassetid://92924216388680",
	["remote-controller-bold-duotone"] = "rbxassetid://139802928057950",
	["remote-controller-broken"] = "rbxassetid://92790253493387",
	["remote-controller-line-duotone"] = "rbxassetid://135084445101609",
	["remote-controller-linear"] = "rbxassetid://133454703207235",
	["remote-controller-minimalistic-bold"] = "rbxassetid://98183943186563",
	["remote-controller-minimalistic-bold-duotone"] = "rbxassetid://124411844477856",
	["remote-controller-minimalistic-broken"] = "rbxassetid://89381771773967",
	["remote-controller-minimalistic-line-duotone"] = "rbxassetid://131850487775391",
	["remote-controller-minimalistic-linear"] = "rbxassetid://134726416507737",
	["remote-controller-minimalistic-outline"] = "rbxassetid://137761122141623",
	["remote-controller-outline"] = "rbxassetid://73288144213511",
	["remove-folder-bold"] = "rbxassetid://126400094160951",
	["remove-folder-bold-duotone"] = "rbxassetid://76080830019340",
	["remove-folder-broken"] = "rbxassetid://109644738974784",
	["remove-folder-line-duotone"] = "rbxassetid://119389449943210",
	["remove-folder-linear"] = "rbxassetid://86824589481682",
	["remove-folder-outline"] = "rbxassetid://103249848639523",
	["reorder-bold"] = "rbxassetid://119032799762106",
	["reorder-bold-1"] = "rbxassetid://136594072352016",
	["reorder-bold-duotone"] = "rbxassetid://128228309277035",
	["reorder-bold-duotone-1"] = "rbxassetid://103144037545949",
	["reorder-broken"] = "rbxassetid://131305819403619",
	["reorder-broken-1"] = "rbxassetid://128638364073138",
	["reorder-line-duotone"] = "rbxassetid://118903725912121",
	["reorder-line-duotone-1"] = "rbxassetid://100687486035991",
	["reorder-linear"] = "rbxassetid://72770969823397",
	["reorder-linear-1"] = "rbxassetid://96985140615201",
	["reorder-outline"] = "rbxassetid://97582624885106",
	["reorder-outline-1"] = "rbxassetid://91721504989483",
	["repeat-bold"] = "rbxassetid://114726563873786",
	["repeat-bold-duotone"] = "rbxassetid://76654316376064",
	["repeat-broken"] = "rbxassetid://122944695352082",
	["repeat-line-duotone"] = "rbxassetid://109301604825879",
	["repeat-linear"] = "rbxassetid://120344110979460",
	["repeat-one-bold"] = "rbxassetid://131686730007022",
	["repeat-one-bold-duotone"] = "rbxassetid://109852127584121",
	["repeat-one-broken"] = "rbxassetid://119445152897348",
	["repeat-one-line-duotone"] = "rbxassetid://137313868798510",
	["repeat-one-linear"] = "rbxassetid://90680530261754",
	["repeat-one-minimalistic-bold"] = "rbxassetid://70753920636219",
	["repeat-one-minimalistic-bold-duotone"] = "rbxassetid://117856671255441",
	["repeat-one-minimalistic-broken"] = "rbxassetid://123816871734064",
	["repeat-one-minimalistic-line-duotone"] = "rbxassetid://89589846642292",
	["repeat-one-minimalistic-linear"] = "rbxassetid://90453506177270",
	["repeat-one-minimalistic-outline"] = "rbxassetid://134630092052236",
	["repeat-one-outline"] = "rbxassetid://140343641713904",
	["repeat-outline"] = "rbxassetid://105745370659070",
	["reply-2-bold"] = "rbxassetid://84607993329604",
	["reply-2-bold-duotone"] = "rbxassetid://80772646474862",
	["reply-2-broken"] = "rbxassetid://82511358528397",
	["reply-2-line-duotone"] = "rbxassetid://77835299609250",
	["reply-2-linear"] = "rbxassetid://133351674634555",
	["reply-2-outline"] = "rbxassetid://99206748495571",
	["reply-bold"] = "rbxassetid://139095646898247",
	["reply-bold-duotone"] = "rbxassetid://84628267981537",
	["reply-broken"] = "rbxassetid://127819181561862",
	["reply-line-duotone"] = "rbxassetid://88385650017965",
	["reply-linear"] = "rbxassetid://104095591996616",
	["reply-outline"] = "rbxassetid://137878539384722",
	["restart-bold"] = "rbxassetid://95329801274970",
	["restart-bold-duotone"] = "rbxassetid://114657347474896",
	["restart-broken"] = "rbxassetid://116944963626876",
	["restart-circle-bold"] = "rbxassetid://97403133577547",
	["restart-circle-bold-duotone"] = "rbxassetid://106683099260890",
	["restart-circle-broken"] = "rbxassetid://104911868711188",
	["restart-circle-line-duotone"] = "rbxassetid://76251342606053",
	["restart-circle-linear"] = "rbxassetid://126536396061067",
	["restart-circle-outline"] = "rbxassetid://75010895928753",
	["restart-line-duotone"] = "rbxassetid://133191682050115",
	["restart-linear"] = "rbxassetid://126400855148244",
	["restart-outline"] = "rbxassetid://92403267975856",
	["restart-square-bold"] = "rbxassetid://112122170803458",
	["restart-square-bold-duotone"] = "rbxassetid://100602558287124",
	["restart-square-broken"] = "rbxassetid://126305501920426",
	["restart-square-line-duotone"] = "rbxassetid://110054754367331",
	["restart-square-linear"] = "rbxassetid://123065906444979",
	["restart-square-outline"] = "rbxassetid://71851035573966",
	["revote-bold"] = "rbxassetid://95931868367643",
	["revote-bold-duotone"] = "rbxassetid://102043589949480",
	["revote-broken"] = "rbxassetid://116479030656761",
	["revote-line-duotone"] = "rbxassetid://97485383191708",
	["revote-linear"] = "rbxassetid://98135031253137",
	["revote-outline"] = "rbxassetid://132227080639716",
	["rewind-10-seconds-back-bold"] = "rbxassetid://91537197722698",
	["rewind-10-seconds-back-bold-duotone"] = "rbxassetid://80134890136839",
	["rewind-10-seconds-back-broken"] = "rbxassetid://130937012650196",
	["rewind-10-seconds-back-line-duotone"] = "rbxassetid://106109914971311",
	["rewind-10-seconds-back-linear"] = "rbxassetid://81890487973263",
	["rewind-10-seconds-back-outline"] = "rbxassetid://114166052866789",
	["rewind-10-seconds-forward-bold"] = "rbxassetid://123931123372126",
	["rewind-10-seconds-forward-bold-duotone"] = "rbxassetid://119292554035410",
	["rewind-10-seconds-forward-broken"] = "rbxassetid://120649276022587",
	["rewind-10-seconds-forward-line-duotone"] = "rbxassetid://115539876638857",
	["rewind-10-seconds-forward-linear"] = "rbxassetid://139336346990345",
	["rewind-10-seconds-forward-outline"] = "rbxassetid://86151667459263",
	["rewind-15-seconds-back-bold"] = "rbxassetid://106117742518223",
	["rewind-15-seconds-back-bold-duotone"] = "rbxassetid://94187436085506",
	["rewind-15-seconds-back-broken"] = "rbxassetid://129954118242367",
	["rewind-15-seconds-back-line-duotone"] = "rbxassetid://136379131785506",
	["rewind-15-seconds-back-linear"] = "rbxassetid://88488897905772",
	["rewind-15-seconds-back-outline"] = "rbxassetid://99600339671609",
	["rewind-15-seconds-forward-bold"] = "rbxassetid://99986591566860",
	["rewind-15-seconds-forward-bold-duotone"] = "rbxassetid://96015099539568",
	["rewind-15-seconds-forward-broken"] = "rbxassetid://99777278141369",
	["rewind-15-seconds-forward-line-duotone"] = "rbxassetid://101402952855806",
	["rewind-15-seconds-forward-linear"] = "rbxassetid://109398004807153",
	["rewind-15-seconds-forward-outline"] = "rbxassetid://92391462224931",
	["rewind-5-seconds-back-bold"] = "rbxassetid://108620182757782",
	["rewind-5-seconds-back-bold-duotone"] = "rbxassetid://89225316698330",
	["rewind-5-seconds-back-broken"] = "rbxassetid://132152596502871",
	["rewind-5-seconds-back-line-duotone"] = "rbxassetid://80355870127764",
	["rewind-5-seconds-back-linear"] = "rbxassetid://124830335104326",
	["rewind-5-seconds-back-outline"] = "rbxassetid://78297365440199",
	["rewind-5-seconds-forward-bold"] = "rbxassetid://132426312965837",
	["rewind-5-seconds-forward-bold-duotone"] = "rbxassetid://131443915205975",
	["rewind-5-seconds-forward-broken"] = "rbxassetid://85622344145217",
	["rewind-5-seconds-forward-line-duotone"] = "rbxassetid://128084095835056",
	["rewind-5-seconds-forward-linear"] = "rbxassetid://95378772242176",
	["rewind-5-seconds-forward-outline"] = "rbxassetid://140072187810813",
	["rewind-back-bold"] = "rbxassetid://129702345365553",
	["rewind-back-bold-duotone"] = "rbxassetid://98945057911374",
	["rewind-back-broken"] = "rbxassetid://103267408763824",
	["rewind-back-circle-bold"] = "rbxassetid://77065883077930",
	["rewind-back-circle-bold-duotone"] = "rbxassetid://94633300920347",
	["rewind-back-circle-broken"] = "rbxassetid://138546811401673",
	["rewind-back-circle-line-duotone"] = "rbxassetid://139596126101036",
	["rewind-back-circle-linear"] = "rbxassetid://102425455251470",
	["rewind-back-circle-outline"] = "rbxassetid://85221067478212",
	["rewind-back-line-duotone"] = "rbxassetid://132512212164197",
	["rewind-back-linear"] = "rbxassetid://119363003203720",
	["rewind-back-outline"] = "rbxassetid://85222670290837",
	["rewind-forward-bold"] = "rbxassetid://135347483133717",
	["rewind-forward-bold-duotone"] = "rbxassetid://110566707911082",
	["rewind-forward-broken"] = "rbxassetid://88987052665427",
	["rewind-forward-circle-bold"] = "rbxassetid://137261432367607",
	["rewind-forward-circle-bold-duotone"] = "rbxassetid://119574578820645",
	["rewind-forward-circle-broken"] = "rbxassetid://130951383140083",
	["rewind-forward-circle-line-duotone"] = "rbxassetid://73692972388256",
	["rewind-forward-circle-linear"] = "rbxassetid://79031741292526",
	["rewind-forward-circle-outline"] = "rbxassetid://116970005711042",
	["rewind-forward-line-duotone"] = "rbxassetid://86990376369229",
	["rewind-forward-linear"] = "rbxassetid://106897150090672",
	["rewind-forward-outline"] = "rbxassetid://89392591882059",
	["rocket-2-bold"] = "rbxassetid://107854914989794",
	["rocket-2-bold-duotone"] = "rbxassetid://87956089971327",
	["rocket-2-broken"] = "rbxassetid://72127857535321",
	["rocket-2-line-duotone"] = "rbxassetid://110760999717589",
	["rocket-2-linear"] = "rbxassetid://72484476045661",
	["rocket-2-outline"] = "rbxassetid://75234967914730",
	["rocket-bold"] = "rbxassetid://125278137665075",
	["rocket-bold-duotone"] = "rbxassetid://130139492156046",
	["rocket-broken"] = "rbxassetid://76957527156888",
	["rocket-line-duotone"] = "rbxassetid://73338789620777",
	["rocket-linear"] = "rbxassetid://75002336361211",
	["rocket-outline"] = "rbxassetid://105451820488629",
	["rolling-pin-bold"] = "rbxassetid://134785489472314",
	["rolling-pin-bold-duotone"] = "rbxassetid://83207318073740",
	["rolling-pin-broken"] = "rbxassetid://113350358564542",
	["rolling-pin-line-duotone"] = "rbxassetid://90190634437417",
	["rolling-pin-linear"] = "rbxassetid://82384690700443",
	["rolling-pin-outline"] = "rbxassetid://74672077937087",
	["round-alt-arrow-down-bold"] = "rbxassetid://137709206640172",
	["round-alt-arrow-down-bold-duotone"] = "rbxassetid://122960284270710",
	["round-alt-arrow-down-broken"] = "rbxassetid://93683917858362",
	["round-alt-arrow-down-line-duotone"] = "rbxassetid://128995089619533",
	["round-alt-arrow-down-linear"] = "rbxassetid://116586040866084",
	["round-alt-arrow-down-outline"] = "rbxassetid://112219695157421",
	["round-alt-arrow-left-bold"] = "rbxassetid://122911768123230",
	["round-alt-arrow-left-bold-duotone"] = "rbxassetid://91671923040680",
	["round-alt-arrow-left-broken"] = "rbxassetid://133541178003751",
	["round-alt-arrow-left-line-duotone"] = "rbxassetid://111763890371658",
	["round-alt-arrow-left-linear"] = "rbxassetid://121616524660231",
	["round-alt-arrow-left-outline"] = "rbxassetid://102634044062907",
	["round-alt-arrow-right-bold"] = "rbxassetid://108253689573115",
	["round-alt-arrow-right-bold-duotone"] = "rbxassetid://96109842476582",
	["round-alt-arrow-right-broken"] = "rbxassetid://135441586930429",
	["round-alt-arrow-right-line-duotone"] = "rbxassetid://78929627024416",
	["round-alt-arrow-right-linear"] = "rbxassetid://119446089460986",
	["round-alt-arrow-right-outline"] = "rbxassetid://123461464066287",
	["round-alt-arrow-up-bold"] = "rbxassetid://119474588732740",
	["round-alt-arrow-up-bold-duotone"] = "rbxassetid://98504055348229",
	["round-alt-arrow-up-broken"] = "rbxassetid://106486739250938",
	["round-alt-arrow-up-line-duotone"] = "rbxassetid://88760345285273",
	["round-alt-arrow-up-linear"] = "rbxassetid://87115431748577",
	["round-alt-arrow-up-outline"] = "rbxassetid://110794106057118",
	["round-arrow-down-bold"] = "rbxassetid://78105440389214",
	["round-arrow-down-bold-duotone"] = "rbxassetid://84921772263064",
	["round-arrow-down-broken"] = "rbxassetid://126896144566338",
	["round-arrow-down-line-duotone"] = "rbxassetid://128934527511500",
	["round-arrow-down-linear"] = "rbxassetid://134487767565058",
	["round-arrow-down-outline"] = "rbxassetid://134118672810297",
	["round-arrow-left-bold"] = "rbxassetid://121202406353568",
	["round-arrow-left-bold-duotone"] = "rbxassetid://92165125240461",
	["round-arrow-left-broken"] = "rbxassetid://76292683935665",
	["round-arrow-left-down-bold"] = "rbxassetid://81318168220860",
	["round-arrow-left-down-bold-duotone"] = "rbxassetid://118035624428460",
	["round-arrow-left-down-broken"] = "rbxassetid://72865809055801",
	["round-arrow-left-down-line-duotone"] = "rbxassetid://132403728501448",
	["round-arrow-left-down-linear"] = "rbxassetid://87611833667737",
	["round-arrow-left-down-outline"] = "rbxassetid://140264633431992",
	["round-arrow-left-line-duotone"] = "rbxassetid://135872811194867",
	["round-arrow-left-linear"] = "rbxassetid://131484011524274",
	["round-arrow-left-outline"] = "rbxassetid://132800430493869",
	["round-arrow-left-up-bold"] = "rbxassetid://135262425341860",
	["round-arrow-left-up-bold-duotone"] = "rbxassetid://89407661115281",
	["round-arrow-left-up-broken"] = "rbxassetid://113227350154899",
	["round-arrow-left-up-line-duotone"] = "rbxassetid://132676485450951",
	["round-arrow-left-up-linear"] = "rbxassetid://73958982087969",
	["round-arrow-left-up-outline"] = "rbxassetid://134226218014735",
	["round-arrow-right-bold"] = "rbxassetid://99296997150346",
	["round-arrow-right-bold-duotone"] = "rbxassetid://79243188351347",
	["round-arrow-right-broken"] = "rbxassetid://120468337767823",
	["round-arrow-right-down-bold"] = "rbxassetid://107383245038267",
	["round-arrow-right-down-bold-duotone"] = "rbxassetid://102929669017953",
	["round-arrow-right-down-broken"] = "rbxassetid://139483877592957",
	["round-arrow-right-down-line-duotone"] = "rbxassetid://101020707876537",
	["round-arrow-right-down-linear"] = "rbxassetid://77054862945837",
	["round-arrow-right-down-outline"] = "rbxassetid://109889011918478",
	["round-arrow-right-line-duotone"] = "rbxassetid://113752459388811",
	["round-arrow-right-linear"] = "rbxassetid://140380128851116",
	["round-arrow-right-outline"] = "rbxassetid://115798839958236",
	["round-arrow-right-up-bold"] = "rbxassetid://79681232750390",
	["round-arrow-right-up-bold-duotone"] = "rbxassetid://80857305427466",
	["round-arrow-right-up-broken"] = "rbxassetid://87818652929826",
	["round-arrow-right-up-line-duotone"] = "rbxassetid://108499161193359",
	["round-arrow-right-up-linear"] = "rbxassetid://109269435341762",
	["round-arrow-right-up-outline"] = "rbxassetid://81766645689597",
	["round-arrow-up-bold"] = "rbxassetid://95823152130765",
	["round-arrow-up-bold-duotone"] = "rbxassetid://110927724967594",
	["round-arrow-up-broken"] = "rbxassetid://105265357385683",
	["round-arrow-up-line-duotone"] = "rbxassetid://83505985414503",
	["round-arrow-up-linear"] = "rbxassetid://81374316860827",
	["round-arrow-up-outline"] = "rbxassetid://97052705909765",
	["round-double-alt-arrow-down-bold"] = "rbxassetid://120876685531946",
	["round-double-alt-arrow-down-bold-duotone"] = "rbxassetid://105580844727440",
	["round-double-alt-arrow-down-broken"] = "rbxassetid://89655433344292",
	["round-double-alt-arrow-down-line-duotone"] = "rbxassetid://80681311807406",
	["round-double-alt-arrow-down-linear"] = "rbxassetid://116090089894924",
	["round-double-alt-arrow-down-outline"] = "rbxassetid://89454676722237",
	["round-double-alt-arrow-left-bold"] = "rbxassetid://111304144085829",
	["round-double-alt-arrow-left-bold-duotone"] = "rbxassetid://110122815086751",
	["round-double-alt-arrow-left-broken"] = "rbxassetid://91446200592419",
	["round-double-alt-arrow-left-line-duotone"] = "rbxassetid://109801183206202",
	["round-double-alt-arrow-left-linear"] = "rbxassetid://94848590774143",
	["round-double-alt-arrow-left-outline"] = "rbxassetid://96597570078896",
	["round-double-alt-arrow-right-bold"] = "rbxassetid://108681982512244",
	["round-double-alt-arrow-right-bold-duotone"] = "rbxassetid://80621263943384",
	["round-double-alt-arrow-right-broken"] = "rbxassetid://76936292496848",
	["round-double-alt-arrow-right-line-duotone"] = "rbxassetid://82812976297149",
	["round-double-alt-arrow-right-linear"] = "rbxassetid://82558883409768",
	["round-double-alt-arrow-right-outline"] = "rbxassetid://89039655956054",
	["round-double-alt-arrow-up-bold"] = "rbxassetid://91877668365698",
	["round-double-alt-arrow-up-bold-duotone"] = "rbxassetid://85125053350982",
	["round-double-alt-arrow-up-broken"] = "rbxassetid://119620284731797",
	["round-double-alt-arrow-up-line-duotone"] = "rbxassetid://114044748413465",
	["round-double-alt-arrow-up-linear"] = "rbxassetid://103062581824141",
	["round-double-alt-arrow-up-outline"] = "rbxassetid://109187136279487",
	["round-graph-bold"] = "rbxassetid://140254424979639",
	["round-graph-bold-duotone"] = "rbxassetid://102199661569813",
	["round-graph-broken"] = "rbxassetid://137384484150154",
	["round-graph-line-duotone"] = "rbxassetid://80465842771217",
	["round-graph-linear"] = "rbxassetid://72994456618021",
	["round-graph-outline"] = "rbxassetid://124828922472051",
	["round-sort-horizontal-bold"] = "rbxassetid://115178957119835",
	["round-sort-horizontal-bold-duotone"] = "rbxassetid://120637528248744",
	["round-sort-horizontal-broken"] = "rbxassetid://128871544312106",
	["round-sort-horizontal-line-duotone"] = "rbxassetid://100244345472727",
	["round-sort-horizontal-linear"] = "rbxassetid://83510032140806",
	["round-sort-horizontal-outline"] = "rbxassetid://130265606811602",
	["round-sort-vertical-bold"] = "rbxassetid://87456118802330",
	["round-sort-vertical-bold-duotone"] = "rbxassetid://118530240112726",
	["round-sort-vertical-broken"] = "rbxassetid://81985272307486",
	["round-sort-vertical-line-duotone"] = "rbxassetid://74155955989337",
	["round-sort-vertical-linear"] = "rbxassetid://88402224142422",
	["round-sort-vertical-outline"] = "rbxassetid://99776528544538",
	["round-transfer-diagonal-bold"] = "rbxassetid://116195469047434",
	["round-transfer-diagonal-bold-duotone"] = "rbxassetid://138141786201710",
	["round-transfer-diagonal-broken"] = "rbxassetid://140424988031717",
	["round-transfer-diagonal-line-duotone"] = "rbxassetid://113482237245250",
	["round-transfer-diagonal-linear"] = "rbxassetid://107972777053037",
	["round-transfer-diagonal-outline"] = "rbxassetid://139635936580693",
	["round-transfer-horizontal-bold"] = "rbxassetid://76835017137335",
	["round-transfer-horizontal-bold-duotone"] = "rbxassetid://138722078932370",
	["round-transfer-horizontal-broken"] = "rbxassetid://137601297323030",
	["round-transfer-horizontal-line-duotone"] = "rbxassetid://123350517194944",
	["round-transfer-horizontal-linear"] = "rbxassetid://93852835639025",
	["round-transfer-horizontal-outline"] = "rbxassetid://93114429499958",
	["round-transfer-vertical-bold"] = "rbxassetid://119101653132288",
	["round-transfer-vertical-bold-duotone"] = "rbxassetid://72663803941419",
	["round-transfer-vertical-broken"] = "rbxassetid://106221813370863",
	["round-transfer-vertical-line-duotone"] = "rbxassetid://74512891116496",
	["round-transfer-vertical-linear"] = "rbxassetid://75848410861161",
	["round-transfer-vertical-outline"] = "rbxassetid://97389350685598",
	["rounded-magnifer-bold"] = "rbxassetid://95134607537185",
	["rounded-magnifer-bold-duotone"] = "rbxassetid://100057576259527",
	["rounded-magnifer-broken"] = "rbxassetid://95826125454756",
	["rounded-magnifer-bug-bold"] = "rbxassetid://94433058810000",
	["rounded-magnifer-bug-bold-duotone"] = "rbxassetid://96146107699188",
	["rounded-magnifer-bug-broken"] = "rbxassetid://100432774347139",
	["rounded-magnifer-bug-line-duotone"] = "rbxassetid://111265564888350",
	["rounded-magnifer-bug-linear"] = "rbxassetid://74654770172798",
	["rounded-magnifer-bug-outline"] = "rbxassetid://96469774561511",
	["rounded-magnifer-line-duotone"] = "rbxassetid://116809143852426",
	["rounded-magnifer-linear"] = "rbxassetid://88162156300036",
	["rounded-magnifer-outline"] = "rbxassetid://89161382391667",
	["rounded-magnifer-zoom-in-bold"] = "rbxassetid://78773101290333",
	["rounded-magnifer-zoom-in-bold-duotone"] = "rbxassetid://117097385731397",
	["rounded-magnifer-zoom-in-broken"] = "rbxassetid://84886391708300",
	["rounded-magnifer-zoom-in-line-duotone"] = "rbxassetid://107495125812982",
	["rounded-magnifer-zoom-in-linear"] = "rbxassetid://95390021950088",
	["rounded-magnifer-zoom-in-outline"] = "rbxassetid://92074080934971",
	["rounded-magnifer-zoom-out-bold"] = "rbxassetid://126519861479187",
	["rounded-magnifer-zoom-out-bold-duotone"] = "rbxassetid://76046096125494",
	["rounded-magnifer-zoom-out-broken"] = "rbxassetid://120959242704446",
	["rounded-magnifer-zoom-out-line-duotone"] = "rbxassetid://126742701649916",
	["rounded-magnifer-zoom-out-linear"] = "rbxassetid://130753580808695",
	["rounded-magnifer-zoom-out-outline"] = "rbxassetid://126832591086846",
	["route-bold"] = "rbxassetid://102943663013157",
	["route-bold-duotone"] = "rbxassetid://100361725530069",
	["route-broken"] = "rbxassetid://87749300659258",
	["route-line-duotone"] = "rbxassetid://76962489309036",
	["route-linear"] = "rbxassetid://131056195565537",
	["route-outline"] = "rbxassetid://113938820843799",
	["routing-2-bold"] = "rbxassetid://88159920359144",
	["routing-2-bold-duotone"] = "rbxassetid://78232575510706",
	["routing-2-broken"] = "rbxassetid://129600584094061",
	["routing-2-line-duotone"] = "rbxassetid://103211231346216",
	["routing-2-linear"] = "rbxassetid://78507983230003",
	["routing-2-outline"] = "rbxassetid://119010856989276",
	["routing-3-bold"] = "rbxassetid://75106024435859",
	["routing-3-bold-duotone"] = "rbxassetid://83895868618601",
	["routing-3-broken"] = "rbxassetid://100616570582614",
	["routing-3-line-duotone"] = "rbxassetid://128279597111378",
	["routing-3-linear"] = "rbxassetid://85960211142547",
	["routing-3-outline"] = "rbxassetid://95694499207941",
	["routing-bold"] = "rbxassetid://78564691541876",
	["routing-bold-duotone"] = "rbxassetid://95143002641523",
	["routing-broken"] = "rbxassetid://84701916908248",
	["routing-line-duotone"] = "rbxassetid://127973542352166",
	["routing-linear"] = "rbxassetid://71547987958877",
	["routing-outline"] = "rbxassetid://117580024944722",
	["ruble-bold"] = "rbxassetid://122151992699406",
	["ruble-bold-duotone"] = "rbxassetid://105718468816214",
	["ruble-broken"] = "rbxassetid://70882486370045",
	["ruble-line-duotone"] = "rbxassetid://110652322903622",
	["ruble-linear"] = "rbxassetid://122464813311335",
	["ruble-outline"] = "rbxassetid://90928370390072",
	["rugby-bold"] = "rbxassetid://95222072436079",
	["rugby-bold-duotone"] = "rbxassetid://138709756253366",
	["rugby-broken"] = "rbxassetid://82055013184076",
	["rugby-line-duotone"] = "rbxassetid://111882558884417",
	["rugby-linear"] = "rbxassetid://88575681854020",
	["rugby-outline"] = "rbxassetid://103182942967314",
	["ruler-angular-bold"] = "rbxassetid://125826556933725",
	["ruler-angular-bold-duotone"] = "rbxassetid://126648713641079",
	["ruler-angular-broken"] = "rbxassetid://86998103829859",
	["ruler-angular-line-duotone"] = "rbxassetid://92155418736172",
	["ruler-angular-linear"] = "rbxassetid://139982570079409",
	["ruler-angular-outline"] = "rbxassetid://107706248335720",
	["ruler-bold"] = "rbxassetid://119326382853863",
	["ruler-bold-duotone"] = "rbxassetid://75968773388510",
	["ruler-broken"] = "rbxassetid://132558272933053",
	["ruler-cross-pen-bold"] = "rbxassetid://101501765759599",
	["ruler-cross-pen-bold-duotone"] = "rbxassetid://118516108756132",
	["ruler-cross-pen-broken"] = "rbxassetid://121996187565115",
	["ruler-cross-pen-line-duotone"] = "rbxassetid://74230770655935",
	["ruler-cross-pen-linear"] = "rbxassetid://126888896199943",
	["ruler-cross-pen-outline"] = "rbxassetid://132548089573475",
	["ruler-line-duotone"] = "rbxassetid://73768258905566",
	["ruler-linear"] = "rbxassetid://100487501300781",
	["ruler-outline"] = "rbxassetid://123792055355500",
	["ruler-pen-bold"] = "rbxassetid://96737749067188",
	["ruler-pen-bold-duotone"] = "rbxassetid://101546333538298",
	["ruler-pen-broken"] = "rbxassetid://86792025342538",
	["ruler-pen-line-duotone"] = "rbxassetid://125351561229017",
	["ruler-pen-linear"] = "rbxassetid://140301039415317",
	["ruler-pen-outline"] = "rbxassetid://73884299733126",
	["running-2-bold"] = "rbxassetid://97162339719605",
	["running-2-bold-duotone"] = "rbxassetid://111440303310169",
	["running-2-broken"] = "rbxassetid://94250953563534",
	["running-2-line-duotone"] = "rbxassetid://121414422465995",
	["running-2-linear"] = "rbxassetid://98937781975937",
	["running-2-outline"] = "rbxassetid://71157462087288",
	["running-bold"] = "rbxassetid://89759466188696",
	["running-bold-duotone"] = "rbxassetid://114308696043456",
	["running-broken"] = "rbxassetid://82838841307125",
	["running-line-duotone"] = "rbxassetid://95744038871959",
	["running-linear"] = "rbxassetid://79102831159559",
	["running-outline"] = "rbxassetid://76205314960872",
	["running-round-bold"] = "rbxassetid://136675007343963",
	["running-round-bold-duotone"] = "rbxassetid://100957547486099",
	["running-round-broken"] = "rbxassetid://122866099882993",
	["running-round-line-duotone"] = "rbxassetid://112842593090399",
	["running-round-linear"] = "rbxassetid://92463245391114",
	["running-round-outline"] = "rbxassetid://102016898854307",
	["sad-circle-bold"] = "rbxassetid://102956731011118",
	["sad-circle-bold-duotone"] = "rbxassetid://92755076450509",
	["sad-circle-broken"] = "rbxassetid://128863133200859",
	["sad-circle-line-duotone"] = "rbxassetid://138453390169068",
	["sad-circle-linear"] = "rbxassetid://71746814831376",
	["sad-circle-outline"] = "rbxassetid://77014601129417",
	["sad-square-bold"] = "rbxassetid://75434403130641",
	["sad-square-bold-duotone"] = "rbxassetid://80052773745859",
	["sad-square-broken"] = "rbxassetid://134215107726698",
	["sad-square-line-duotone"] = "rbxassetid://115833338627291",
	["sad-square-linear"] = "rbxassetid://131995673431351",
	["sad-square-outline"] = "rbxassetid://126191320429933",
	["safe-2-bold"] = "rbxassetid://96825790870143",
	["safe-2-bold-duotone"] = "rbxassetid://123700915310033",
	["safe-2-broken"] = "rbxassetid://137809241899679",
	["safe-2-line-duotone"] = "rbxassetid://81871847818760",
	["safe-2-linear"] = "rbxassetid://71354872644025",
	["safe-2-outline"] = "rbxassetid://105678819177795",
	["safe-circle-bold"] = "rbxassetid://107515643413820",
	["safe-circle-bold-duotone"] = "rbxassetid://104174967183081",
	["safe-circle-broken"] = "rbxassetid://126027267274846",
	["safe-circle-line-duotone"] = "rbxassetid://115882439417113",
	["safe-circle-linear"] = "rbxassetid://110314171271395",
	["safe-circle-outline"] = "rbxassetid://105199941132823",
	["safe-square-bold"] = "rbxassetid://131949849590358",
	["safe-square-bold-duotone"] = "rbxassetid://73198569509657",
	["safe-square-broken"] = "rbxassetid://125591208954703",
	["safe-square-line-duotone"] = "rbxassetid://99759420803622",
	["safe-square-linear"] = "rbxassetid://75740646292785",
	["safe-square-outline"] = "rbxassetid://131274590522493",
	["sale-bold"] = "rbxassetid://118095540025910",
	["sale-bold-duotone"] = "rbxassetid://105154333256469",
	["sale-broken"] = "rbxassetid://137877620856348",
	["sale-line-duotone"] = "rbxassetid://91582837688100",
	["sale-linear"] = "rbxassetid://122902604949653",
	["sale-outline"] = "rbxassetid://84900339717345",
	["sale-square-bold"] = "rbxassetid://115470965191356",
	["sale-square-bold-duotone"] = "rbxassetid://98186920782841",
	["sale-square-broken"] = "rbxassetid://88642388082267",
	["sale-square-line-duotone"] = "rbxassetid://125060448773520",
	["sale-square-linear"] = "rbxassetid://121595006492908",
	["sale-square-outline"] = "rbxassetid://123262848152138",
	["satellite-bold"] = "rbxassetid://127253775531051",
	["satellite-bold-duotone"] = "rbxassetid://116037120840719",
	["satellite-broken"] = "rbxassetid://79447745684777",
	["satellite-line-duotone"] = "rbxassetid://116843271021890",
	["satellite-linear"] = "rbxassetid://104390312676868",
	["satellite-outline"] = "rbxassetid://105472970899707",
	["scale-bold"] = "rbxassetid://103296279194255",
	["scale-bold-duotone"] = "rbxassetid://113267118161141",
	["scale-broken"] = "rbxassetid://81516656706729",
	["scale-line-duotone"] = "rbxassetid://140130902917939",
	["scale-linear"] = "rbxassetid://134237704239532",
	["scale-outline"] = "rbxassetid://97382397592789",
	["scanner-2-bold"] = "rbxassetid://110536896960142",
	["scanner-2-bold-duotone"] = "rbxassetid://71833791577693",
	["scanner-2-broken"] = "rbxassetid://130471616712203",
	["scanner-2-line-duotone"] = "rbxassetid://107659110369150",
	["scanner-2-linear"] = "rbxassetid://119237290600416",
	["scanner-2-outline"] = "rbxassetid://97740822119113",
	["scanner-bold"] = "rbxassetid://101998785706398",
	["scanner-bold-duotone"] = "rbxassetid://118227696330009",
	["scanner-broken"] = "rbxassetid://103198084939612",
	["scanner-line-duotone"] = "rbxassetid://77745862681489",
	["scanner-linear"] = "rbxassetid://112429980484158",
	["scanner-outline"] = "rbxassetid://79344662578547",
	["scissors-bold"] = "rbxassetid://77824226693775",
	["scissors-bold-duotone"] = "rbxassetid://139374777645025",
	["scissors-broken"] = "rbxassetid://112090539686462",
	["scissors-line-duotone"] = "rbxassetid://114337827456600",
	["scissors-linear"] = "rbxassetid://97868137143427",
	["scissors-outline"] = "rbxassetid://118010289492779",
	["scissors-square-bold"] = "rbxassetid://133632397509548",
	["scissors-square-bold-duotone"] = "rbxassetid://75873097460134",
	["scissors-square-broken"] = "rbxassetid://117418970916442",
	["scissors-square-line-duotone"] = "rbxassetid://110722870496907",
	["scissors-square-linear"] = "rbxassetid://79552582776344",
	["scissors-square-outline"] = "rbxassetid://93542608821236",
	["scooter-bold"] = "rbxassetid://82847832551713",
	["scooter-linear"] = "rbxassetid://82807953834431",
	["screen-share-bold"] = "rbxassetid://123147801930077",
	["screen-share-bold-duotone"] = "rbxassetid://100999343991480",
	["screen-share-broken"] = "rbxassetid://97009428207360",
	["screen-share-line-duotone"] = "rbxassetid://128470486693459",
	["screen-share-linear"] = "rbxassetid://82300014021902",
	["screen-share-outline"] = "rbxassetid://136199056467617",
	["screencast-2-bold"] = "rbxassetid://89656277813513",
	["screencast-2-bold-duotone"] = "rbxassetid://129311224693216",
	["screencast-2-broken"] = "rbxassetid://120625507354534",
	["screencast-2-line-duotone"] = "rbxassetid://138934505633466",
	["screencast-2-linear"] = "rbxassetid://120130261827561",
	["screencast-2-outline"] = "rbxassetid://74920979322661",
	["screencast-bold"] = "rbxassetid://88060745191178",
	["screencast-bold-duotone"] = "rbxassetid://97445107074675",
	["screencast-broken"] = "rbxassetid://91485913798736",
	["screencast-line-duotone"] = "rbxassetid://95628811801483",
	["screencast-linear"] = "rbxassetid://109717592303114",
	["screencast-outline"] = "rbxassetid://78270253073139",
	["sd-card-bold"] = "rbxassetid://121054027274584",
	["sd-card-bold-duotone"] = "rbxassetid://135451685434375",
	["sd-card-broken"] = "rbxassetid://113835041125063",
	["sd-card-line-duotone"] = "rbxassetid://136834397310027",
	["sd-card-linear"] = "rbxassetid://120469788966391",
	["sd-card-outline"] = "rbxassetid://93324095350800",
	["send-square-bold"] = "rbxassetid://105521306587375",
	["send-square-bold-duotone"] = "rbxassetid://114650986363045",
	["send-square-broken"] = "rbxassetid://93755442317872",
	["send-square-line-duotone"] = "rbxassetid://99435608961914",
	["send-square-linear"] = "rbxassetid://122109101624469",
	["send-square-outline"] = "rbxassetid://72435533300991",
	["send-twice-square-bold"] = "rbxassetid://135998365078660",
	["send-twice-square-bold-duotone"] = "rbxassetid://120644688150684",
	["send-twice-square-broken"] = "rbxassetid://119980495733995",
	["send-twice-square-line-duotone"] = "rbxassetid://104225734431392",
	["send-twice-square-linear"] = "rbxassetid://139390921884450",
	["send-twice-square-outline"] = "rbxassetid://136326299875052",
	["server-2-bold"] = "rbxassetid://89893828269204",
	["server-2-bold-duotone"] = "rbxassetid://87305953226267",
	["server-2-broken"] = "rbxassetid://136803109612536",
	["server-2-line-duotone"] = "rbxassetid://85081639335752",
	["server-2-linear"] = "rbxassetid://103645840544453",
	["server-2-outline"] = "rbxassetid://124458873158604",
	["server-bold"] = "rbxassetid://131822242188074",
	["server-bold-duotone"] = "rbxassetid://95414708303773",
	["server-broken"] = "rbxassetid://121032075838789",
	["server-line-duotone"] = "rbxassetid://77701529372272",
	["server-linear"] = "rbxassetid://131961222447531",
	["server-minimalistic-bold"] = "rbxassetid://116549199151156",
	["server-minimalistic-bold-duotone"] = "rbxassetid://91309249653991",
	["server-minimalistic-broken"] = "rbxassetid://87278840724100",
	["server-minimalistic-line-duotone"] = "rbxassetid://97024715420619",
	["server-minimalistic-linear"] = "rbxassetid://92457367666183",
	["server-minimalistic-outline"] = "rbxassetid://120587920437169",
	["server-outline"] = "rbxassetid://111149371843150",
	["server-path-bold"] = "rbxassetid://132732889918226",
	["server-path-bold-duotone"] = "rbxassetid://76193442428722",
	["server-path-broken"] = "rbxassetid://79673914874748",
	["server-path-line-duotone"] = "rbxassetid://71824761796130",
	["server-path-linear"] = "rbxassetid://133951813819504",
	["server-path-outline"] = "rbxassetid://135779660452172",
	["server-square-bold"] = "rbxassetid://89922620765551",
	["server-square-bold-duotone"] = "rbxassetid://108721086842654",
	["server-square-broken"] = "rbxassetid://139937033996360",
	["server-square-cloud-bold"] = "rbxassetid://81135490817323",
	["server-square-cloud-bold-duotone"] = "rbxassetid://94326221917988",
	["server-square-cloud-broken"] = "rbxassetid://83891387180866",
	["server-square-cloud-line-duotone"] = "rbxassetid://100490923660177",
	["server-square-cloud-linear"] = "rbxassetid://114142880518300",
	["server-square-cloud-outline"] = "rbxassetid://125751620248632",
	["server-square-line-duotone"] = "rbxassetid://78684795806019",
	["server-square-linear"] = "rbxassetid://79202629364914",
	["server-square-outline"] = "rbxassetid://97306694614424",
	["server-square-update-bold"] = "rbxassetid://77400928240062",
	["server-square-update-bold-duotone"] = "rbxassetid://90957947136370",
	["server-square-update-broken"] = "rbxassetid://119201244953038",
	["server-square-update-line-duotone"] = "rbxassetid://92167207443637",
	["server-square-update-linear"] = "rbxassetid://83686519345893",
	["server-square-update-outline"] = "rbxassetid://140020797673485",
	["settings-bold"] = "rbxassetid://140704441124047",
	["settings-bold-duotone"] = "rbxassetid://88356197807286",
	["settings-broken"] = "rbxassetid://115208610740334",
	["settings-line-duotone"] = "rbxassetid://120770320513095",
	["settings-linear"] = "rbxassetid://81515674479977",
	["settings-minimalistic-bold"] = "rbxassetid://72727338348045",
	["settings-minimalistic-bold-duotone"] = "rbxassetid://103571645691504",
	["settings-minimalistic-broken"] = "rbxassetid://96235550369102",
	["settings-minimalistic-line-duotone"] = "rbxassetid://118649509740408",
	["settings-minimalistic-linear"] = "rbxassetid://89643002560599",
	["settings-minimalistic-outline"] = "rbxassetid://86273609584449",
	["settings-outline"] = "rbxassetid://132548812899645",
	["share-bold"] = "rbxassetid://98205282026993",
	["share-bold-duotone"] = "rbxassetid://102678904109437",
	["share-broken"] = "rbxassetid://114648056707448",
	["share-circle-bold"] = "rbxassetid://131699812289817",
	["share-circle-bold-duotone"] = "rbxassetid://138769451801379",
	["share-circle-broken"] = "rbxassetid://96015689311851",
	["share-circle-line-duotone"] = "rbxassetid://74350395611549",
	["share-circle-linear"] = "rbxassetid://112520866101898",
	["share-circle-outline"] = "rbxassetid://115351171785033",
	["share-line-duotone"] = "rbxassetid://135277063148662",
	["share-linear"] = "rbxassetid://95177325426726",
	["share-outline"] = "rbxassetid://89553886430922",
	["shield-bold"] = "rbxassetid://105619007041452",
	["shield-bold-duotone"] = "rbxassetid://135593101608961",
	["shield-broken"] = "rbxassetid://112266464476486",
	["shield-check-bold"] = "rbxassetid://138813829483190",
	["shield-check-bold-duotone"] = "rbxassetid://109529390936473",
	["shield-check-broken"] = "rbxassetid://116678057970725",
	["shield-check-line-duotone"] = "rbxassetid://80386721208054",
	["shield-check-linear"] = "rbxassetid://129217869925825",
	["shield-check-outline"] = "rbxassetid://121946450815604",
	["shield-cross-bold"] = "rbxassetid://73501670141022",
	["shield-cross-bold-duotone"] = "rbxassetid://79390646979489",
	["shield-cross-broken"] = "rbxassetid://72408050997200",
	["shield-cross-line-duotone"] = "rbxassetid://102078525007987",
	["shield-cross-linear"] = "rbxassetid://85650342911371",
	["shield-cross-outline"] = "rbxassetid://81725399351497",
	["shield-keyhole-bold"] = "rbxassetid://126056849024542",
	["shield-keyhole-bold-duotone"] = "rbxassetid://82926529527503",
	["shield-keyhole-broken"] = "rbxassetid://88967720803557",
	["shield-keyhole-line-duotone"] = "rbxassetid://82303997386551",
	["shield-keyhole-linear"] = "rbxassetid://113090482542231",
	["shield-keyhole-minimalistic-bold"] = "rbxassetid://111757452305565",
	["shield-keyhole-minimalistic-bold-duotone"] = "rbxassetid://139758380554919",
	["shield-keyhole-minimalistic-broken"] = "rbxassetid://133916622945825",
	["shield-keyhole-minimalistic-line-duotone"] = "rbxassetid://75818702908227",
	["shield-keyhole-minimalistic-linear"] = "rbxassetid://126020271889973",
	["shield-keyhole-minimalistic-outline"] = "rbxassetid://85920994426572",
	["shield-keyhole-outline"] = "rbxassetid://134808345701811",
	["shield-line-duotone"] = "rbxassetid://87191262835125",
	["shield-linear"] = "rbxassetid://84211715226276",
	["shield-minimalistic-bold"] = "rbxassetid://80494162837154",
	["shield-minimalistic-bold-duotone"] = "rbxassetid://138661336634487",
	["shield-minimalistic-broken"] = "rbxassetid://86531648776759",
	["shield-minimalistic-line-duotone"] = "rbxassetid://128455601586649",
	["shield-minimalistic-linear"] = "rbxassetid://103208536431593",
	["shield-minimalistic-outline"] = "rbxassetid://137133186139703",
	["shield-minus-bold"] = "rbxassetid://134582499220374",
	["shield-minus-bold-duotone"] = "rbxassetid://123162356303726",
	["shield-minus-broken"] = "rbxassetid://102296398702191",
	["shield-minus-line-duotone"] = "rbxassetid://72553495783071",
	["shield-minus-linear"] = "rbxassetid://107250819666385",
	["shield-minus-outline"] = "rbxassetid://117234124456901",
	["shield-network-bold"] = "rbxassetid://86532242996762",
	["shield-network-bold-duotone"] = "rbxassetid://82849617481293",
	["shield-network-broken"] = "rbxassetid://95454355938515",
	["shield-network-line-duotone"] = "rbxassetid://110326225510981",
	["shield-network-linear"] = "rbxassetid://129513434460211",
	["shield-network-outline"] = "rbxassetid://137797041795450",
	["shield-outline"] = "rbxassetid://81921618377911",
	["shield-plus-bold"] = "rbxassetid://136784563828964",
	["shield-plus-bold-duotone"] = "rbxassetid://84643726153859",
	["shield-plus-broken"] = "rbxassetid://86978147201009",
	["shield-plus-line-duotone"] = "rbxassetid://108489115799292",
	["shield-plus-linear"] = "rbxassetid://91747222134515",
	["shield-plus-outline"] = "rbxassetid://119708256751935",
	["shield-star-bold"] = "rbxassetid://70874760305945",
	["shield-star-bold-duotone"] = "rbxassetid://99859482851083",
	["shield-star-broken"] = "rbxassetid://99837232135167",
	["shield-star-line-duotone"] = "rbxassetid://134318080544767",
	["shield-star-linear"] = "rbxassetid://86876829158103",
	["shield-star-outline"] = "rbxassetid://73157693239855",
	["shield-up-bold"] = "rbxassetid://109643147383429",
	["shield-up-bold-duotone"] = "rbxassetid://71225671460241",
	["shield-up-broken"] = "rbxassetid://130186839015163",
	["shield-up-line-duotone"] = "rbxassetid://126372738438753",
	["shield-up-linear"] = "rbxassetid://101089942625557",
	["shield-up-outline"] = "rbxassetid://96619113160075",
	["shield-user-bold"] = "rbxassetid://96854505285284",
	["shield-user-bold-duotone"] = "rbxassetid://128525427651075",
	["shield-user-broken"] = "rbxassetid://120172960446204",
	["shield-user-line-duotone"] = "rbxassetid://126263142119843",
	["shield-user-linear"] = "rbxassetid://100140984616456",
	["shield-user-outline"] = "rbxassetid://107847999995031",
	["shield-warning-bold"] = "rbxassetid://130226573962640",
	["shield-warning-bold-duotone"] = "rbxassetid://139796731150549",
	["shield-warning-broken"] = "rbxassetid://82262289027473",
	["shield-warning-line-duotone"] = "rbxassetid://93265490410096",
	["shield-warning-linear"] = "rbxassetid://100851445466101",
	["shield-warning-outline"] = "rbxassetid://113170163475623",
	["shock-absorber-bold"] = "rbxassetid://89555676609379",
	["shock-absorber-linear"] = "rbxassetid://89027228618660",
	["shop-2-bold"] = "rbxassetid://92246295435163",
	["shop-2-bold-duotone"] = "rbxassetid://83235396124561",
	["shop-2-broken"] = "rbxassetid://99542600109891",
	["shop-2-line-duotone"] = "rbxassetid://90787284106242",
	["shop-2-linear"] = "rbxassetid://90842724783116",
	["shop-2-outline"] = "rbxassetid://122499524239824",
	["shop-bold"] = "rbxassetid://87353934937155",
	["shop-bold-duotone"] = "rbxassetid://93261851774287",
	["shop-broken"] = "rbxassetid://139554869421720",
	["shop-line-duotone"] = "rbxassetid://84277284516819",
	["shop-linear"] = "rbxassetid://77436938169283",
	["shop-minimalistic-bold"] = "rbxassetid://105022135170615",
	["shop-minimalistic-bold-duotone"] = "rbxassetid://133339243980865",
	["shop-minimalistic-broken"] = "rbxassetid://104604691298592",
	["shop-minimalistic-line-duotone"] = "rbxassetid://109740037420669",
	["shop-minimalistic-linear"] = "rbxassetid://97623629648268",
	["shop-minimalistic-outline"] = "rbxassetid://81688785271319",
	["shop-outline"] = "rbxassetid://125206764907328",
	["shuffle-bold"] = "rbxassetid://98537688124004",
	["shuffle-bold-duotone"] = "rbxassetid://135266235212968",
	["shuffle-broken"] = "rbxassetid://108017018662197",
	["shuffle-line-duotone"] = "rbxassetid://118292033142156",
	["shuffle-linear"] = "rbxassetid://91408752099227",
	["shuffle-outline"] = "rbxassetid://96540773744358",
	["sidebar-code-bold"] = "rbxassetid://93412654258157",
	["sidebar-code-bold-duotone"] = "rbxassetid://113597152138557",
	["sidebar-code-broken"] = "rbxassetid://104124931038727",
	["sidebar-code-line-duotone"] = "rbxassetid://92442099183788",
	["sidebar-code-linear"] = "rbxassetid://127031700675539",
	["sidebar-code-outline"] = "rbxassetid://139195486380128",
	["sidebar-minimalistic-bold"] = "rbxassetid://92696737298939",
	["sidebar-minimalistic-bold-duotone"] = "rbxassetid://140590672210635",
	["sidebar-minimalistic-broken"] = "rbxassetid://126975196141547",
	["sidebar-minimalistic-line-duotone"] = "rbxassetid://123329717832505",
	["sidebar-minimalistic-linear"] = "rbxassetid://94073872227575",
	["sidebar-minimalistic-outline"] = "rbxassetid://98567839741249",
	["siderbar-bold"] = "rbxassetid://110749999898163",
	["siderbar-bold-duotone"] = "rbxassetid://137373856130115",
	["siderbar-broken"] = "rbxassetid://80309274498833",
	["siderbar-line-duotone"] = "rbxassetid://92482616909683",
	["siderbar-linear"] = "rbxassetid://93294315851986",
	["siderbar-outline"] = "rbxassetid://93596752702422",
	["signpost-2-bold"] = "rbxassetid://130799320325797",
	["signpost-2-bold-duotone"] = "rbxassetid://72347597865906",
	["signpost-2-broken"] = "rbxassetid://86126461545761",
	["signpost-2-line-duotone"] = "rbxassetid://91530025697349",
	["signpost-2-linear"] = "rbxassetid://137117596768909",
	["signpost-2-outline"] = "rbxassetid://131543544778121",
	["signpost-bold"] = "rbxassetid://76178537874048",
	["signpost-bold-duotone"] = "rbxassetid://108899797947842",
	["signpost-broken"] = "rbxassetid://73772323935621",
	["signpost-line-duotone"] = "rbxassetid://101505768164968",
	["signpost-linear"] = "rbxassetid://136874597734403",
	["signpost-outline"] = "rbxassetid://81238040975218",
	["sim-card-bold"] = "rbxassetid://131899681810623",
	["sim-card-bold-duotone"] = "rbxassetid://139526632849332",
	["sim-card-broken"] = "rbxassetid://73234166518262",
	["sim-card-line-duotone"] = "rbxassetid://138335605818289",
	["sim-card-linear"] = "rbxassetid://88906533450035",
	["sim-card-minimalistic-bold"] = "rbxassetid://77378751390989",
	["sim-card-minimalistic-bold-duotone"] = "rbxassetid://96986492541461",
	["sim-card-minimalistic-broken"] = "rbxassetid://97093158884414",
	["sim-card-minimalistic-line-duotone"] = "rbxassetid://75671532450114",
	["sim-card-minimalistic-linear"] = "rbxassetid://97353467878588",
	["sim-card-minimalistic-outline"] = "rbxassetid://126597665662978",
	["sim-card-outline"] = "rbxassetid://82356452874121",
	["sim-cards-bold"] = "rbxassetid://73788905695106",
	["sim-cards-bold-duotone"] = "rbxassetid://84623078042584",
	["sim-cards-broken"] = "rbxassetid://104593384485184",
	["sim-cards-line-duotone"] = "rbxassetid://117350999954060",
	["sim-cards-linear"] = "rbxassetid://88444504150964",
	["sim-cards-outline"] = "rbxassetid://117030353051532",
	["siren-bold"] = "rbxassetid://80264845612183",
	["siren-bold-duotone"] = "rbxassetid://134901852067284",
	["siren-broken"] = "rbxassetid://132330820371745",
	["siren-line-duotone"] = "rbxassetid://125303618968385",
	["siren-linear"] = "rbxassetid://96071855896554",
	["siren-outline"] = "rbxassetid://116744314024775",
	["siren-rounded-bold"] = "rbxassetid://95350629533255",
	["siren-rounded-bold-duotone"] = "rbxassetid://93803310503171",
	["siren-rounded-broken"] = "rbxassetid://103192241622623",
	["siren-rounded-line-duotone"] = "rbxassetid://107809178561676",
	["siren-rounded-linear"] = "rbxassetid://103586697784316",
	["siren-rounded-outline"] = "rbxassetid://90019654685477",
	["skateboard-bold"] = "rbxassetid://84369674199881",
	["skateboard-bold-duotone"] = "rbxassetid://92336166872441",
	["skateboard-broken"] = "rbxassetid://138916479789383",
	["skateboard-line-duotone"] = "rbxassetid://103704562530155",
	["skateboard-linear"] = "rbxassetid://124450680173226",
	["skateboard-outline"] = "rbxassetid://82542317642944",
	["skateboarding-bold"] = "rbxassetid://113729282739078",
	["skateboarding-bold-duotone"] = "rbxassetid://113616172794711",
	["skateboarding-broken"] = "rbxassetid://125403623039358",
	["skateboarding-line-duotone"] = "rbxassetid://104161446210439",
	["skateboarding-linear"] = "rbxassetid://138222951759512",
	["skateboarding-outline"] = "rbxassetid://71311963435244",
	["skateboarding-round-bold"] = "rbxassetid://137792094624164",
	["skateboarding-round-bold-duotone"] = "rbxassetid://107191647388940",
	["skateboarding-round-broken"] = "rbxassetid://87368044247593",
	["skateboarding-round-line-duotone"] = "rbxassetid://129641056413999",
	["skateboarding-round-linear"] = "rbxassetid://130901844653189",
	["skateboarding-round-outline"] = "rbxassetid://138075258761914",
	["skip-next-bold"] = "rbxassetid://127467521419903",
	["skip-next-bold-duotone"] = "rbxassetid://116177030441408",
	["skip-next-broken"] = "rbxassetid://98921128603336",
	["skip-next-line-duotone"] = "rbxassetid://127108994117967",
	["skip-next-linear"] = "rbxassetid://134290221832501",
	["skip-next-outline"] = "rbxassetid://87802495391645",
	["skip-previous-bold"] = "rbxassetid://92672240459844",
	["skip-previous-bold-duotone"] = "rbxassetid://92854456629379",
	["skip-previous-broken"] = "rbxassetid://125221791969613",
	["skip-previous-line-duotone"] = "rbxassetid://119600814784402",
	["skip-previous-linear"] = "rbxassetid://75129006804070",
	["skip-previous-outline"] = "rbxassetid://91425459541557",
	["skirt-bold"] = "rbxassetid://138888640200277",
	["skirt-bold-duotone"] = "rbxassetid://85910805110545",
	["skirt-broken"] = "rbxassetid://130092117913011",
	["skirt-line-duotone"] = "rbxassetid://130799683935778",
	["skirt-linear"] = "rbxassetid://74185684856107",
	["skirt-outline"] = "rbxassetid://117909699759559",
	["slash-circle-bold"] = "rbxassetid://95836958362585",
	["slash-circle-bold-duotone"] = "rbxassetid://98569210013343",
	["slash-circle-broken"] = "rbxassetid://127964468710139",
	["slash-circle-line-duotone"] = "rbxassetid://74014952972094",
	["slash-circle-linear"] = "rbxassetid://110217905721052",
	["slash-circle-outline"] = "rbxassetid://82149921250660",
	["slash-square-bold"] = "rbxassetid://110781777562548",
	["slash-square-bold-duotone"] = "rbxassetid://118032964013512",
	["slash-square-broken"] = "rbxassetid://117977905718393",
	["slash-square-line-duotone"] = "rbxassetid://122284522006338",
	["slash-square-linear"] = "rbxassetid://137185263165401",
	["slash-square-outline"] = "rbxassetid://84374060063511",
	["sledgehammer-bold"] = "rbxassetid://118270658402814",
	["sledgehammer-bold-duotone"] = "rbxassetid://77104247374701",
	["sledgehammer-broken"] = "rbxassetid://138133549880644",
	["sledgehammer-line-duotone"] = "rbxassetid://115337485636926",
	["sledgehammer-linear"] = "rbxassetid://89755410172356",
	["sledgehammer-outline"] = "rbxassetid://90916400239183",
	["sleeping-bold"] = "rbxassetid://74887623287217",
	["sleeping-bold-duotone"] = "rbxassetid://109761134655027",
	["sleeping-broken"] = "rbxassetid://92888175019158",
	["sleeping-circle-bold"] = "rbxassetid://87910637152184",
	["sleeping-circle-bold-duotone"] = "rbxassetid://77494488195539",
	["sleeping-circle-broken"] = "rbxassetid://113657330646380",
	["sleeping-circle-line-duotone"] = "rbxassetid://76945423083541",
	["sleeping-circle-linear"] = "rbxassetid://94075226950377",
	["sleeping-circle-outline"] = "rbxassetid://97323120794274",
	["sleeping-line-duotone"] = "rbxassetid://124223217925718",
	["sleeping-linear"] = "rbxassetid://96658683373923",
	["sleeping-outline"] = "rbxassetid://101195504435850",
	["sleeping-square-bold"] = "rbxassetid://79169508324127",
	["sleeping-square-bold-duotone"] = "rbxassetid://84043787695174",
	["sleeping-square-broken"] = "rbxassetid://96979420869189",
	["sleeping-square-line-duotone"] = "rbxassetid://98718226689948",
	["sleeping-square-linear"] = "rbxassetid://95940221350641",
	["sleeping-square-outline"] = "rbxassetid://89339839734072",
	["slider-horizontal-bold"] = "rbxassetid://96877645370923",
	["slider-horizontal-bold-duotone"] = "rbxassetid://78004077431541",
	["slider-horizontal-broken"] = "rbxassetid://131794260069356",
	["slider-horizontal-line-duotone"] = "rbxassetid://101002128012939",
	["slider-horizontal-linear"] = "rbxassetid://122490224057743",
	["slider-horizontal-outline"] = "rbxassetid://119700865538079",
	["slider-minimalistic-horizontal-bold"] = "rbxassetid://99190245549027",
	["slider-minimalistic-horizontal-bold-duotone"] = "rbxassetid://123781821774011",
	["slider-minimalistic-horizontal-broken"] = "rbxassetid://106057270080983",
	["slider-minimalistic-horizontal-line-duotone"] = "rbxassetid://137555293387441",
	["slider-minimalistic-horizontal-linear"] = "rbxassetid://136386875964731",
	["slider-minimalistic-horizontal-outline"] = "rbxassetid://89874160207163",
	["slider-vertical-bold"] = "rbxassetid://89315075407870",
	["slider-vertical-bold-duotone"] = "rbxassetid://131303367382375",
	["slider-vertical-broken"] = "rbxassetid://97982499931577",
	["slider-vertical-line-duotone"] = "rbxassetid://132290723746515",
	["slider-vertical-linear"] = "rbxassetid://76054510235210",
	["slider-vertical-minimalistic-bold"] = "rbxassetid://88646391149048",
	["slider-vertical-minimalistic-bold-duotone"] = "rbxassetid://117247834029043",
	["slider-vertical-minimalistic-broken"] = "rbxassetid://107963406151944",
	["slider-vertical-minimalistic-line-duotone"] = "rbxassetid://135744924333853",
	["slider-vertical-minimalistic-linear"] = "rbxassetid://87501366120561",
	["slider-vertical-minimalistic-outline"] = "rbxassetid://90473729396451",
	["slider-vertical-outline"] = "rbxassetid://82904314644664",
	["smart-home-angle-bold"] = "rbxassetid://94982212036559",
	["smart-home-angle-bold-duotone"] = "rbxassetid://100372489284070",
	["smart-home-angle-broken"] = "rbxassetid://118385287216850",
	["smart-home-angle-line-duotone"] = "rbxassetid://70460815040669",
	["smart-home-angle-linear"] = "rbxassetid://113699814964045",
	["smart-home-angle-outline"] = "rbxassetid://128857048209558",
	["smart-home-bold"] = "rbxassetid://79549201427230",
	["smart-home-bold-duotone"] = "rbxassetid://131195658079416",
	["smart-home-broken"] = "rbxassetid://119459497902858",
	["smart-home-line-duotone"] = "rbxassetid://123911406346359",
	["smart-home-linear"] = "rbxassetid://73200988578837",
	["smart-home-outline"] = "rbxassetid://88796968217367",
	["smart-speaker-2-bold"] = "rbxassetid://131985660895037",
	["smart-speaker-2-bold-duotone"] = "rbxassetid://114169540186382",
	["smart-speaker-2-broken"] = "rbxassetid://72192975424611",
	["smart-speaker-2-line-duotone"] = "rbxassetid://106544738750286",
	["smart-speaker-2-linear"] = "rbxassetid://112583621614560",
	["smart-speaker-2-outline"] = "rbxassetid://121766470949261",
	["smart-speaker-bold"] = "rbxassetid://93700022659723",
	["smart-speaker-bold-duotone"] = "rbxassetid://116205505075148",
	["smart-speaker-broken"] = "rbxassetid://90016626104401",
	["smart-speaker-line-duotone"] = "rbxassetid://138671976429356",
	["smart-speaker-linear"] = "rbxassetid://105329164386657",
	["smart-speaker-minimalistic-bold"] = "rbxassetid://115485996029646",
	["smart-speaker-minimalistic-bold-duotone"] = "rbxassetid://109814527109431",
	["smart-speaker-minimalistic-broken"] = "rbxassetid://119727633300322",
	["smart-speaker-minimalistic-line-duotone"] = "rbxassetid://111066662490120",
	["smart-speaker-minimalistic-linear"] = "rbxassetid://95781681943676",
	["smart-speaker-minimalistic-outline"] = "rbxassetid://126962747195288",
	["smart-speaker-outline"] = "rbxassetid://108514391407682",
	["smart-vacuum-cleaner-2-bold"] = "rbxassetid://85352847346941",
	["smart-vacuum-cleaner-2-bold-duotone"] = "rbxassetid://136532839215399",
	["smart-vacuum-cleaner-2-broken"] = "rbxassetid://73800357585404",
	["smart-vacuum-cleaner-2-line-duotone"] = "rbxassetid://124910203475852",
	["smart-vacuum-cleaner-2-linear"] = "rbxassetid://81484013689036",
	["smart-vacuum-cleaner-2-outline"] = "rbxassetid://136016955794569",
	["smart-vacuum-cleaner-bold"] = "rbxassetid://96756851737943",
	["smart-vacuum-cleaner-bold-duotone"] = "rbxassetid://94050376572583",
	["smart-vacuum-cleaner-broken"] = "rbxassetid://128659860101354",
	["smart-vacuum-cleaner-line-duotone"] = "rbxassetid://119639053744026",
	["smart-vacuum-cleaner-linear"] = "rbxassetid://70528948017385",
	["smart-vacuum-cleaner-outline"] = "rbxassetid://137614646480326",
	["smartphone-2-bold"] = "rbxassetid://122351971813170",
	["smartphone-2-bold-duotone"] = "rbxassetid://126088599554328",
	["smartphone-2-broken"] = "rbxassetid://124622620493603",
	["smartphone-2-line-duotone"] = "rbxassetid://113732163921426",
	["smartphone-2-linear"] = "rbxassetid://129297312512934",
	["smartphone-2-outline"] = "rbxassetid://101798211152960",
	["smartphone-bold"] = "rbxassetid://79789057878832",
	["smartphone-bold-duotone"] = "rbxassetid://136405946475492",
	["smartphone-broken"] = "rbxassetid://78444376954820",
	["smartphone-line-duotone"] = "rbxassetid://106731278457670",
	["smartphone-linear"] = "rbxassetid://99719671968910",
	["smartphone-outline"] = "rbxassetid://137199734248758",
	["smartphone-rotate-2-bold"] = "rbxassetid://134941817910385",
	["smartphone-rotate-2-bold-duotone"] = "rbxassetid://108123548440836",
	["smartphone-rotate-2-broken"] = "rbxassetid://81055040819313",
	["smartphone-rotate-2-line-duotone"] = "rbxassetid://100687645354543",
	["smartphone-rotate-2-linear"] = "rbxassetid://131682774399165",
	["smartphone-rotate-2-outline"] = "rbxassetid://109421086001817",
	["smartphone-rotate-angle-bold"] = "rbxassetid://108124568463208",
	["smartphone-rotate-angle-bold-duotone"] = "rbxassetid://84263724663018",
	["smartphone-rotate-angle-broken"] = "rbxassetid://114137459850343",
	["smartphone-rotate-angle-line-duotone"] = "rbxassetid://116200099337774",
	["smartphone-rotate-angle-linear"] = "rbxassetid://96558895130596",
	["smartphone-rotate-angle-outline"] = "rbxassetid://110700061304825",
	["smartphone-rotate-orientation-bold"] = "rbxassetid://77000218150348",
	["smartphone-rotate-orientation-bold-duotone"] = "rbxassetid://123918267213954",
	["smartphone-rotate-orientation-broken"] = "rbxassetid://74158571488055",
	["smartphone-rotate-orientation-line-duotone"] = "rbxassetid://100368920961763",
	["smartphone-rotate-orientation-linear"] = "rbxassetid://82352037944384",
	["smartphone-rotate-orientation-outline"] = "rbxassetid://102297114805027",
	["smartphone-update-bold"] = "rbxassetid://96587695327433",
	["smartphone-update-bold-duotone"] = "rbxassetid://98534421571061",
	["smartphone-update-broken"] = "rbxassetid://121735689543329",
	["smartphone-update-line-duotone"] = "rbxassetid://85030155606196",
	["smartphone-update-linear"] = "rbxassetid://134261128328624",
	["smartphone-update-outline"] = "rbxassetid://133437300819362",
	["smartphone-vibration-bold"] = "rbxassetid://132347852148602",
	["smartphone-vibration-bold-duotone"] = "rbxassetid://138482642321180",
	["smartphone-vibration-broken"] = "rbxassetid://121399237211654",
	["smartphone-vibration-line-duotone"] = "rbxassetid://133270221644863",
	["smartphone-vibration-linear"] = "rbxassetid://128029592793471",
	["smartphone-vibration-outline"] = "rbxassetid://139161266545005",
	["smile-circle-bold"] = "rbxassetid://138760841166710",
	["smile-circle-bold-duotone"] = "rbxassetid://125324892994382",
	["smile-circle-broken"] = "rbxassetid://132349001097711",
	["smile-circle-line-duotone"] = "rbxassetid://105174630897150",
	["smile-circle-linear"] = "rbxassetid://88029338148460",
	["smile-circle-outline"] = "rbxassetid://90500645912628",
	["smile-square-bold"] = "rbxassetid://137865571533918",
	["smile-square-bold-duotone"] = "rbxassetid://129815026838980",
	["smile-square-broken"] = "rbxassetid://111350452397210",
	["smile-square-line-duotone"] = "rbxassetid://71244170349500",
	["smile-square-linear"] = "rbxassetid://114296277629096",
	["smile-square-outline"] = "rbxassetid://79141302613288",
	["snowflake-bold"] = "rbxassetid://108962750323036",
	["snowflake-bold-duotone"] = "rbxassetid://116712508632374",
	["snowflake-broken"] = "rbxassetid://91995233359094",
	["snowflake-line-duotone"] = "rbxassetid://82596491678859",
	["snowflake-linear"] = "rbxassetid://73566351284636",
	["snowflake-outline"] = "rbxassetid://97678453829829",
	["socket-bold"] = "rbxassetid://91359635834056",
	["socket-bold-duotone"] = "rbxassetid://123229537764393",
	["socket-broken"] = "rbxassetid://97495475791920",
	["socket-line-duotone"] = "rbxassetid://91097645132198",
	["socket-linear"] = "rbxassetid://85433192337354",
	["socket-outline"] = "rbxassetid://129547413143282",
	["sofa-2-bold"] = "rbxassetid://93906279739092",
	["sofa-2-bold-duotone"] = "rbxassetid://99329427999568",
	["sofa-2-broken"] = "rbxassetid://81129039511821",
	["sofa-2-line-duotone"] = "rbxassetid://136213151673717",
	["sofa-2-linear"] = "rbxassetid://109178423493061",
	["sofa-2-outline"] = "rbxassetid://115386884900339",
	["sofa-3-bold"] = "rbxassetid://132196771477458",
	["sofa-3-bold-duotone"] = "rbxassetid://70542533851873",
	["sofa-3-broken"] = "rbxassetid://87127750557454",
	["sofa-3-line-duotone"] = "rbxassetid://89609649106665",
	["sofa-3-linear"] = "rbxassetid://75464727037106",
	["sofa-3-outline"] = "rbxassetid://123840718139495",
	["sofa-bold"] = "rbxassetid://140144996639548",
	["sofa-bold-duotone"] = "rbxassetid://137719009965215",
	["sofa-broken"] = "rbxassetid://77720030521534",
	["sofa-line-duotone"] = "rbxassetid://106295186162141",
	["sofa-linear"] = "rbxassetid://115038879496139",
	["sofa-outline"] = "rbxassetid://96255347088359",
	["sort-bold"] = "rbxassetid://98667743186414",
	["sort-bold-duotone"] = "rbxassetid://123827612212044",
	["sort-broken"] = "rbxassetid://111598708656710",
	["sort-by-alphabet-bold"] = "rbxassetid://70732409950355",
	["sort-by-alphabet-bold-duotone"] = "rbxassetid://90999991136137",
	["sort-by-alphabet-broken"] = "rbxassetid://111872561565724",
	["sort-by-alphabet-line-duotone"] = "rbxassetid://90939827029391",
	["sort-by-alphabet-linear"] = "rbxassetid://135793863788790",
	["sort-by-alphabet-outline"] = "rbxassetid://105983251793896",
	["sort-by-time-bold"] = "rbxassetid://124205311042948",
	["sort-by-time-bold-duotone"] = "rbxassetid://95198980404322",
	["sort-by-time-broken"] = "rbxassetid://89011363323399",
	["sort-by-time-line-duotone"] = "rbxassetid://82199317014201",
	["sort-by-time-linear"] = "rbxassetid://133283088305194",
	["sort-by-time-outline"] = "rbxassetid://124621004349683",
	["sort-from-bottom-to-top-bold"] = "rbxassetid://89111820626938",
	["sort-from-bottom-to-top-bold-duotone"] = "rbxassetid://120859962940977",
	["sort-from-bottom-to-top-broken"] = "rbxassetid://108370725961296",
	["sort-from-bottom-to-top-line-duotone"] = "rbxassetid://112289661962076",
	["sort-from-bottom-to-top-linear"] = "rbxassetid://114647372630127",
	["sort-from-bottom-to-top-outline"] = "rbxassetid://139233952643252",
	["sort-from-top-to-bottom-bold"] = "rbxassetid://95032665651269",
	["sort-from-top-to-bottom-bold-duotone"] = "rbxassetid://91230921397068",
	["sort-from-top-to-bottom-broken"] = "rbxassetid://108609312862461",
	["sort-from-top-to-bottom-line-duotone"] = "rbxassetid://89353697479771",
	["sort-from-top-to-bottom-linear"] = "rbxassetid://127245682240344",
	["sort-from-top-to-bottom-outline"] = "rbxassetid://72218972557970",
	["sort-horizontal-bold"] = "rbxassetid://82355230930420",
	["sort-horizontal-bold-duotone"] = "rbxassetid://92766789303077",
	["sort-horizontal-broken"] = "rbxassetid://103966167539848",
	["sort-horizontal-line-duotone"] = "rbxassetid://79758751316664",
	["sort-horizontal-linear"] = "rbxassetid://72298504240076",
	["sort-horizontal-outline"] = "rbxassetid://123576378061737",
	["sort-line-duotone"] = "rbxassetid://114860820496918",
	["sort-linear"] = "rbxassetid://94036484750317",
	["sort-outline"] = "rbxassetid://140068364527081",
	["sort-vertical-bold"] = "rbxassetid://121618478093853",
	["sort-vertical-bold-duotone"] = "rbxassetid://138487894034650",
	["sort-vertical-broken"] = "rbxassetid://78725593577263",
	["sort-vertical-line-duotone"] = "rbxassetid://94823956513959",
	["sort-vertical-linear"] = "rbxassetid://123859557004166",
	["sort-vertical-outline"] = "rbxassetid://97255823903401",
	["soundwave-bold"] = "rbxassetid://128596073923474",
	["soundwave-bold-duotone"] = "rbxassetid://125785567273022",
	["soundwave-broken"] = "rbxassetid://90685524272117",
	["soundwave-circle-bold"] = "rbxassetid://90732151124063",
	["soundwave-circle-bold-duotone"] = "rbxassetid://135966407228783",
	["soundwave-circle-broken"] = "rbxassetid://112697085931869",
	["soundwave-circle-line-duotone"] = "rbxassetid://106609840340541",
	["soundwave-circle-linear"] = "rbxassetid://82669179148131",
	["soundwave-circle-outline"] = "rbxassetid://85435918519141",
	["soundwave-line-duotone"] = "rbxassetid://106621656836689",
	["soundwave-linear"] = "rbxassetid://90682642088283",
	["soundwave-outline"] = "rbxassetid://135030467683976",
	["soundwave-square-bold"] = "rbxassetid://72531353857477",
	["soundwave-square-bold-duotone"] = "rbxassetid://114872127336988",
	["soundwave-square-broken"] = "rbxassetid://80260120095964",
	["soundwave-square-line-duotone"] = "rbxassetid://86898788728162",
	["soundwave-square-linear"] = "rbxassetid://100812113122066",
	["soundwave-square-outline"] = "rbxassetid://117138472922455",
	["speaker-bold"] = "rbxassetid://108547564852538",
	["speaker-bold-duotone"] = "rbxassetid://100932978353505",
	["speaker-broken"] = "rbxassetid://137297251865544",
	["speaker-line-duotone"] = "rbxassetid://106114358748259",
	["speaker-linear"] = "rbxassetid://139789304478997",
	["speaker-minimalistic-bold"] = "rbxassetid://80844466691420",
	["speaker-minimalistic-bold-duotone"] = "rbxassetid://88396077899275",
	["speaker-minimalistic-broken"] = "rbxassetid://127285588044266",
	["speaker-minimalistic-line-duotone"] = "rbxassetid://128221195103487",
	["speaker-minimalistic-linear"] = "rbxassetid://83105997922875",
	["speaker-minimalistic-outline"] = "rbxassetid://129030167840478",
	["speaker-outline"] = "rbxassetid://82482285945062",
	["special-effects-bold"] = "rbxassetid://119734418129837",
	["special-effects-bold-duotone"] = "rbxassetid://98597093661384",
	["special-effects-broken"] = "rbxassetid://129670874670110",
	["special-effects-line-duotone"] = "rbxassetid://118185498815455",
	["special-effects-linear"] = "rbxassetid://89634167389607",
	["special-effects-outline"] = "rbxassetid://117805158593225",
	["spedometer-low-bold"] = "rbxassetid://102193215915372",
	["spedometer-low-linear"] = "rbxassetid://118776643998694",
	["spedometer-max-bold"] = "rbxassetid://97368814260855",
	["spedometer-max-linear"] = "rbxassetid://91814839145243",
	["spedometer-middle-bold"] = "rbxassetid://71225968751991",
	["spedometer-middle-linear"] = "rbxassetid://70758110827729",
	["square-academic-cap-2-bold"] = "rbxassetid://126384010038084",
	["square-academic-cap-2-bold-duotone"] = "rbxassetid://117658375163831",
	["square-academic-cap-2-broken"] = "rbxassetid://95685947083532",
	["square-academic-cap-2-line-duotone"] = "rbxassetid://106300012288782",
	["square-academic-cap-2-linear"] = "rbxassetid://113455705631247",
	["square-academic-cap-2-outline"] = "rbxassetid://105860886146580",
	["square-academic-cap-bold"] = "rbxassetid://117787825404757",
	["square-academic-cap-bold-duotone"] = "rbxassetid://130317975963200",
	["square-academic-cap-broken"] = "rbxassetid://100552094337646",
	["square-academic-cap-line-duotone"] = "rbxassetid://75260701900583",
	["square-academic-cap-linear"] = "rbxassetid://118901094838169",
	["square-academic-cap-outline"] = "rbxassetid://132220023802807",
	["square-alt-arrow-down-bold"] = "rbxassetid://134099958781743",
	["square-alt-arrow-down-bold-duotone"] = "rbxassetid://118048911797652",
	["square-alt-arrow-down-broken"] = "rbxassetid://120372473599577",
	["square-alt-arrow-down-line-duotone"] = "rbxassetid://85122255946479",
	["square-alt-arrow-down-linear"] = "rbxassetid://81370578935511",
	["square-alt-arrow-down-outline"] = "rbxassetid://72221950079121",
	["square-alt-arrow-left-bold"] = "rbxassetid://79075944494583",
	["square-alt-arrow-left-bold-duotone"] = "rbxassetid://80037661519198",
	["square-alt-arrow-left-broken"] = "rbxassetid://116581462205501",
	["square-alt-arrow-left-line-duotone"] = "rbxassetid://105392797551987",
	["square-alt-arrow-left-linear"] = "rbxassetid://76127482756776",
	["square-alt-arrow-left-outline"] = "rbxassetid://134986828889192",
	["square-alt-arrow-right-bold"] = "rbxassetid://100823625938458",
	["square-alt-arrow-right-bold-duotone"] = "rbxassetid://107313795198377",
	["square-alt-arrow-right-broken"] = "rbxassetid://122079740241313",
	["square-alt-arrow-right-line-duotone"] = "rbxassetid://79968280026930",
	["square-alt-arrow-right-linear"] = "rbxassetid://85628002176987",
	["square-alt-arrow-right-outline"] = "rbxassetid://75244297049856",
	["square-alt-arrow-up-bold"] = "rbxassetid://79685754994513",
	["square-alt-arrow-up-bold-duotone"] = "rbxassetid://104446521502804",
	["square-alt-arrow-up-broken"] = "rbxassetid://117299509856332",
	["square-alt-arrow-up-line-duotone"] = "rbxassetid://138392336964280",
	["square-alt-arrow-up-linear"] = "rbxassetid://101339698337456",
	["square-alt-arrow-up-outline"] = "rbxassetid://73057262115129",
	["square-arrow-down-bold"] = "rbxassetid://97545824153313",
	["square-arrow-down-bold-duotone"] = "rbxassetid://118877621261859",
	["square-arrow-down-broken"] = "rbxassetid://139288674683137",
	["square-arrow-down-line-duotone"] = "rbxassetid://71418490770984",
	["square-arrow-down-linear"] = "rbxassetid://87251797261901",
	["square-arrow-down-outline"] = "rbxassetid://77426712044213",
	["square-arrow-left-bold"] = "rbxassetid://129305494230971",
	["square-arrow-left-bold-duotone"] = "rbxassetid://124275697552429",
	["square-arrow-left-broken"] = "rbxassetid://111559592754835",
	["square-arrow-left-down-bold"] = "rbxassetid://119608491906826",
	["square-arrow-left-down-bold-duotone"] = "rbxassetid://128619569907809",
	["square-arrow-left-down-broken"] = "rbxassetid://131876203975904",
	["square-arrow-left-down-line-duotone"] = "rbxassetid://139859412701249",
	["square-arrow-left-down-linear"] = "rbxassetid://122642599666264",
	["square-arrow-left-down-outline"] = "rbxassetid://138689942428333",
	["square-arrow-left-line-duotone"] = "rbxassetid://126785942840775",
	["square-arrow-left-linear"] = "rbxassetid://75825032630075",
	["square-arrow-left-outline"] = "rbxassetid://127542986993290",
	["square-arrow-left-up-bold"] = "rbxassetid://85225135130488",
	["square-arrow-left-up-bold-duotone"] = "rbxassetid://91784200630636",
	["square-arrow-left-up-broken"] = "rbxassetid://101004824365816",
	["square-arrow-left-up-line-duotone"] = "rbxassetid://114448543500276",
	["square-arrow-left-up-linear"] = "rbxassetid://126053830048764",
	["square-arrow-left-up-outline"] = "rbxassetid://107556180543637",
	["square-arrow-right-bold"] = "rbxassetid://131581955873172",
	["square-arrow-right-bold-duotone"] = "rbxassetid://94313504791463",
	["square-arrow-right-broken"] = "rbxassetid://88265938083306",
	["square-arrow-right-down-bold"] = "rbxassetid://118212170630211",
	["square-arrow-right-down-bold-duotone"] = "rbxassetid://107617426969000",
	["square-arrow-right-down-broken"] = "rbxassetid://77766036881421",
	["square-arrow-right-down-line-duotone"] = "rbxassetid://123662353179603",
	["square-arrow-right-down-linear"] = "rbxassetid://130300254020832",
	["square-arrow-right-down-outline"] = "rbxassetid://80324346357768",
	["square-arrow-right-line-duotone"] = "rbxassetid://125356972519377",
	["square-arrow-right-linear"] = "rbxassetid://132058280355574",
	["square-arrow-right-outline"] = "rbxassetid://81080956528975",
	["square-arrow-right-up-bold"] = "rbxassetid://108552252615996",
	["square-arrow-right-up-bold-duotone"] = "rbxassetid://135140151174674",
	["square-arrow-right-up-broken"] = "rbxassetid://87880822260629",
	["square-arrow-right-up-line-duotone"] = "rbxassetid://74339388858284",
	["square-arrow-right-up-linear"] = "rbxassetid://136525211546614",
	["square-arrow-right-up-outline"] = "rbxassetid://84100599138994",
	["square-arrow-up-bold"] = "rbxassetid://72749816689089",
	["square-arrow-up-bold-duotone"] = "rbxassetid://125020463161051",
	["square-arrow-up-broken"] = "rbxassetid://101256890445141",
	["square-arrow-up-line-duotone"] = "rbxassetid://79174270321792",
	["square-arrow-up-linear"] = "rbxassetid://77237794881604",
	["square-arrow-up-outline"] = "rbxassetid://83699594540977",
	["square-bottom-down-bold"] = "rbxassetid://114577436375936",
	["square-bottom-down-bold-duotone"] = "rbxassetid://113149763601329",
	["square-bottom-down-broken"] = "rbxassetid://111337308779800",
	["square-bottom-down-line-duotone"] = "rbxassetid://120072340635940",
	["square-bottom-down-linear"] = "rbxassetid://81941049405444",
	["square-bottom-down-outline"] = "rbxassetid://105309233142043",
	["square-bottom-up-bold"] = "rbxassetid://138137323744590",
	["square-bottom-up-bold-duotone"] = "rbxassetid://79074977525120",
	["square-bottom-up-broken"] = "rbxassetid://124511959168122",
	["square-bottom-up-line-duotone"] = "rbxassetid://88739358309462",
	["square-bottom-up-linear"] = "rbxassetid://93224842372547",
	["square-bottom-up-outline"] = "rbxassetid://105992878457092",
	["square-double-alt-arrow-down-bold"] = "rbxassetid://138017005754487",
	["square-double-alt-arrow-down-bold-duotone"] = "rbxassetid://90590032393059",
	["square-double-alt-arrow-down-broken"] = "rbxassetid://102135130177723",
	["square-double-alt-arrow-down-line-duotone"] = "rbxassetid://113151653928417",
	["square-double-alt-arrow-down-linear"] = "rbxassetid://135585791910016",
	["square-double-alt-arrow-down-outline"] = "rbxassetid://70821277732914",
	["square-double-alt-arrow-left-bold"] = "rbxassetid://94290333683906",
	["square-double-alt-arrow-left-bold-duotone"] = "rbxassetid://131397363398008",
	["square-double-alt-arrow-left-broken"] = "rbxassetid://93664819671396",
	["square-double-alt-arrow-left-line-duotone"] = "rbxassetid://109740930759857",
	["square-double-alt-arrow-left-linear"] = "rbxassetid://97495584638399",
	["square-double-alt-arrow-left-outline"] = "rbxassetid://77822117951384",
	["square-double-alt-arrow-right-bold"] = "rbxassetid://132384633231565",
	["square-double-alt-arrow-right-bold-duotone"] = "rbxassetid://80160699828893",
	["square-double-alt-arrow-right-broken"] = "rbxassetid://106092690380258",
	["square-double-alt-arrow-right-line-duotone"] = "rbxassetid://86056845132838",
	["square-double-alt-arrow-right-linear"] = "rbxassetid://84744193240664",
	["square-double-alt-arrow-right-outline"] = "rbxassetid://111335435206277",
	["square-double-alt-arrow-up-bold"] = "rbxassetid://138517487956716",
	["square-double-alt-arrow-up-bold-duotone"] = "rbxassetid://93461802980869",
	["square-double-alt-arrow-up-broken"] = "rbxassetid://135473764719870",
	["square-double-alt-arrow-up-line-duotone"] = "rbxassetid://119268324434181",
	["square-double-alt-arrow-up-linear"] = "rbxassetid://131965988437152",
	["square-double-alt-arrow-up-outline"] = "rbxassetid://111763942056266",
	["square-forward-bold"] = "rbxassetid://122359618460085",
	["square-forward-bold-duotone"] = "rbxassetid://130282449646650",
	["square-forward-broken"] = "rbxassetid://105885357546356",
	["square-forward-line-duotone"] = "rbxassetid://123205454904779",
	["square-forward-linear"] = "rbxassetid://81054015401445",
	["square-forward-outline"] = "rbxassetid://135880101706033",
	["square-share-line-bold"] = "rbxassetid://111128598280002",
	["square-share-line-bold-duotone"] = "rbxassetid://95159207504955",
	["square-share-line-broken"] = "rbxassetid://118769622126122",
	["square-share-line-line-duotone"] = "rbxassetid://84967830948740",
	["square-share-line-linear"] = "rbxassetid://131270864336880",
	["square-share-line-outline"] = "rbxassetid://126850835130540",
	["square-sort-horizontal-bold"] = "rbxassetid://78126092609858",
	["square-sort-horizontal-bold-duotone"] = "rbxassetid://86239906900408",
	["square-sort-horizontal-broken"] = "rbxassetid://101620265187055",
	["square-sort-horizontal-line-duotone"] = "rbxassetid://80178613943250",
	["square-sort-horizontal-linear"] = "rbxassetid://92922861737929",
	["square-sort-horizontal-outline"] = "rbxassetid://108268353649683",
	["square-sort-vertical-bold"] = "rbxassetid://138019096822861",
	["square-sort-vertical-bold-duotone"] = "rbxassetid://140410873048048",
	["square-sort-vertical-broken"] = "rbxassetid://100807406009800",
	["square-sort-vertical-line-duotone"] = "rbxassetid://121903619706017",
	["square-sort-vertical-linear"] = "rbxassetid://104566906815289",
	["square-sort-vertical-outline"] = "rbxassetid://139305040857241",
	["square-top-down-bold"] = "rbxassetid://105540501021737",
	["square-top-down-bold-duotone"] = "rbxassetid://108402521263998",
	["square-top-down-broken"] = "rbxassetid://105028597214261",
	["square-top-down-line-duotone"] = "rbxassetid://124399511355912",
	["square-top-down-linear"] = "rbxassetid://95025806979587",
	["square-top-down-outline"] = "rbxassetid://96773424785308",
	["square-top-up-bold"] = "rbxassetid://130144243002536",
	["square-top-up-bold-duotone"] = "rbxassetid://117941435241488",
	["square-top-up-broken"] = "rbxassetid://138771749124087",
	["square-top-up-line-duotone"] = "rbxassetid://128382142631625",
	["square-top-up-linear"] = "rbxassetid://135502498269405",
	["square-top-up-outline"] = "rbxassetid://128047893590653",
	["square-transfer-horizontal-bold"] = "rbxassetid://83149737584008",
	["square-transfer-horizontal-bold-duotone"] = "rbxassetid://115918599773492",
	["square-transfer-horizontal-broken"] = "rbxassetid://123498907792932",
	["square-transfer-horizontal-line-duotone"] = "rbxassetid://131494551119951",
	["square-transfer-horizontal-linear"] = "rbxassetid://72285841823959",
	["square-transfer-horizontal-outline"] = "rbxassetid://119446449426060",
	["square-transfer-vertical-bold"] = "rbxassetid://123809574427198",
	["square-transfer-vertical-bold-duotone"] = "rbxassetid://124275856735352",
	["square-transfer-vertical-broken"] = "rbxassetid://127176384407424",
	["square-transfer-vertical-line-duotone"] = "rbxassetid://135580981301342",
	["square-transfer-vertical-linear"] = "rbxassetid://116025454176915",
	["square-transfer-vertical-outline"] = "rbxassetid://100465020357326",
	["ssd-round-bold"] = "rbxassetid://90202092250236",
	["ssd-round-bold-duotone"] = "rbxassetid://81688570874305",
	["ssd-round-broken"] = "rbxassetid://119916823138130",
	["ssd-round-line-duotone"] = "rbxassetid://117867797739449",
	["ssd-round-linear"] = "rbxassetid://107774253907496",
	["ssd-round-outline"] = "rbxassetid://96528585690915",
	["ssd-square-bold"] = "rbxassetid://110794977715079",
	["ssd-square-bold-duotone"] = "rbxassetid://84807296465416",
	["ssd-square-broken"] = "rbxassetid://140634335255698",
	["ssd-square-line-duotone"] = "rbxassetid://113417222175094",
	["ssd-square-linear"] = "rbxassetid://105220365569872",
	["ssd-square-outline"] = "rbxassetid://95680587683606",
	["star-angle-bold"] = "rbxassetid://138967642353360",
	["star-angle-bold-duotone"] = "rbxassetid://112715541806580",
	["star-angle-broken"] = "rbxassetid://72436088852710",
	["star-angle-line-duotone"] = "rbxassetid://71204023476511",
	["star-angle-linear"] = "rbxassetid://96384309888547",
	["star-angle-outline"] = "rbxassetid://113253668347809",
	["star-bold"] = "rbxassetid://98157183283283",
	["star-bold-1"] = "rbxassetid://135772253309337",
	["star-bold-duotone"] = "rbxassetid://137790055478286",
	["star-bold-duotone-1"] = "rbxassetid://125460350964306",
	["star-broken"] = "rbxassetid://93791899073943",
	["star-broken-1"] = "rbxassetid://88956131437693",
	["star-circle-bold"] = "rbxassetid://134963294985291",
	["star-circle-bold-duotone"] = "rbxassetid://99050061164235",
	["star-circle-broken"] = "rbxassetid://108164924796460",
	["star-circle-line-duotone"] = "rbxassetid://85132602746623",
	["star-circle-linear"] = "rbxassetid://133400311514605",
	["star-circle-outline"] = "rbxassetid://130518516944262",
	["star-fall-2-bold"] = "rbxassetid://99860835278060",
	["star-fall-2-bold-duotone"] = "rbxassetid://128932382938120",
	["star-fall-2-broken"] = "rbxassetid://136148615681415",
	["star-fall-2-line-duotone"] = "rbxassetid://130393612294260",
	["star-fall-2-linear"] = "rbxassetid://101802668220447",
	["star-fall-2-outline"] = "rbxassetid://136240158677404",
	["star-fall-bold"] = "rbxassetid://88380485367823",
	["star-fall-bold-duotone"] = "rbxassetid://107721323064028",
	["star-fall-broken"] = "rbxassetid://90615681543043",
	["star-fall-line-duotone"] = "rbxassetid://77604616027494",
	["star-fall-linear"] = "rbxassetid://103909641376809",
	["star-fall-minimalistic-2-bold"] = "rbxassetid://114012243611304",
	["star-fall-minimalistic-2-bold-duotone"] = "rbxassetid://72844652846341",
	["star-fall-minimalistic-2-broken"] = "rbxassetid://110982698015307",
	["star-fall-minimalistic-2-line-duotone"] = "rbxassetid://134652916882473",
	["star-fall-minimalistic-2-linear"] = "rbxassetid://95600227025465",
	["star-fall-minimalistic-2-outline"] = "rbxassetid://133284925133958",
	["star-fall-minimalistic-bold"] = "rbxassetid://106537137820080",
	["star-fall-minimalistic-bold-duotone"] = "rbxassetid://96407263059190",
	["star-fall-minimalistic-broken"] = "rbxassetid://95008015463672",
	["star-fall-minimalistic-line-duotone"] = "rbxassetid://81107344951676",
	["star-fall-minimalistic-linear"] = "rbxassetid://85380399119331",
	["star-fall-minimalistic-outline"] = "rbxassetid://85073774587285",
	["star-fall-outline"] = "rbxassetid://137183897119907",
	["star-line-duotone"] = "rbxassetid://108217758469280",
	["star-line-duotone-1"] = "rbxassetid://132359225696558",
	["star-linear"] = "rbxassetid://118843799856401",
	["star-linear-1"] = "rbxassetid://86806122094499",
	["star-outline"] = "rbxassetid://106382553310002",
	["star-outline-1"] = "rbxassetid://80833925573726",
	["star-rainbow-bold"] = "rbxassetid://86471671471759",
	["star-rainbow-bold-duotone"] = "rbxassetid://100372006194362",
	["star-rainbow-broken"] = "rbxassetid://136125301360659",
	["star-rainbow-line-duotone"] = "rbxassetid://81264122984249",
	["star-rainbow-linear"] = "rbxassetid://103578090257696",
	["star-rainbow-outline"] = "rbxassetid://100050629517633",
	["star-ring-bold"] = "rbxassetid://110424632806655",
	["star-ring-bold-duotone"] = "rbxassetid://104078727470781",
	["star-ring-broken"] = "rbxassetid://111525831067312",
	["star-ring-line-duotone"] = "rbxassetid://81587142112076",
	["star-ring-linear"] = "rbxassetid://112940093909262",
	["star-ring-outline"] = "rbxassetid://122294694474850",
	["star-rings-bold"] = "rbxassetid://104928351789424",
	["star-rings-bold-duotone"] = "rbxassetid://88089495830209",
	["star-rings-broken"] = "rbxassetid://93971307884505",
	["star-rings-line-duotone"] = "rbxassetid://115945398710535",
	["star-rings-linear"] = "rbxassetid://79175458302095",
	["star-rings-outline"] = "rbxassetid://85230926709403",
	["star-shine-bold"] = "rbxassetid://114100614749526",
	["star-shine-bold-duotone"] = "rbxassetid://128765453231859",
	["star-shine-broken"] = "rbxassetid://120178579904722",
	["star-shine-line-duotone"] = "rbxassetid://114025068247131",
	["star-shine-linear"] = "rbxassetid://126428470636647",
	["star-shine-outline"] = "rbxassetid://86827401644024",
	["stars-bold"] = "rbxassetid://117722835180948",
	["stars-bold-1"] = "rbxassetid://114862301713008",
	["stars-bold-duotone"] = "rbxassetid://112225312664424",
	["stars-bold-duotone-1"] = "rbxassetid://84724930162109",
	["stars-broken"] = "rbxassetid://105453489598810",
	["stars-broken-1"] = "rbxassetid://93193158495123",
	["stars-line-bold"] = "rbxassetid://87693855497250",
	["stars-line-bold-duotone"] = "rbxassetid://133492349867550",
	["stars-line-broken"] = "rbxassetid://129823494076491",
	["stars-line-duotone"] = "rbxassetid://95965577498084",
	["stars-line-duotone-1"] = "rbxassetid://78136986923785",
	["stars-line-line-duotone"] = "rbxassetid://126983686258347",
	["stars-line-linear"] = "rbxassetid://126512452546363",
	["stars-line-outline"] = "rbxassetid://98552484845473",
	["stars-linear"] = "rbxassetid://121581563324484",
	["stars-linear-1"] = "rbxassetid://93133762646549",
	["stars-minimalistic-bold"] = "rbxassetid://73767297526258",
	["stars-minimalistic-bold-duotone"] = "rbxassetid://73362492704957",
	["stars-minimalistic-broken"] = "rbxassetid://75497327462119",
	["stars-minimalistic-line-duotone"] = "rbxassetid://75316542391219",
	["stars-minimalistic-linear"] = "rbxassetid://84856629330687",
	["stars-minimalistic-outline"] = "rbxassetid://74374909951346",
	["stars-outline"] = "rbxassetid://84744215825125",
	["stars-outline-1"] = "rbxassetid://105362176768370",
	["station-bold"] = "rbxassetid://93623212489133",
	["station-bold-duotone"] = "rbxassetid://103486945949300",
	["station-broken"] = "rbxassetid://84750920872958",
	["station-line-duotone"] = "rbxassetid://83564143991587",
	["station-linear"] = "rbxassetid://100480380494862",
	["station-minimalistic-bold"] = "rbxassetid://128716477787126",
	["station-minimalistic-bold-duotone"] = "rbxassetid://81265776282642",
	["station-minimalistic-broken"] = "rbxassetid://139193455867842",
	["station-minimalistic-line-duotone"] = "rbxassetid://124648777046035",
	["station-minimalistic-linear"] = "rbxassetid://100682898480506",
	["station-minimalistic-outline"] = "rbxassetid://117681979917286",
	["station-outline"] = "rbxassetid://116634562228825",
	["stethoscope-bold"] = "rbxassetid://76623615784640",
	["stethoscope-bold-duotone"] = "rbxassetid://76001173638627",
	["stethoscope-broken"] = "rbxassetid://83119520791972",
	["stethoscope-line-duotone"] = "rbxassetid://77694301371187",
	["stethoscope-linear"] = "rbxassetid://76871018378969",
	["stethoscope-outline"] = "rbxassetid://129493398343419",
	["sticker-circle-bold"] = "rbxassetid://102702766597629",
	["sticker-circle-bold-duotone"] = "rbxassetid://126451080768188",
	["sticker-circle-broken"] = "rbxassetid://138964870129745",
	["sticker-circle-line-duotone"] = "rbxassetid://138229686449280",
	["sticker-circle-linear"] = "rbxassetid://92836264233761",
	["sticker-circle-outline"] = "rbxassetid://105322380332538",
	["sticker-smile-circle-2-bold"] = "rbxassetid://137842219783384",
	["sticker-smile-circle-2-bold-duotone"] = "rbxassetid://136345055052018",
	["sticker-smile-circle-2-broken"] = "rbxassetid://72249395917981",
	["sticker-smile-circle-2-line-duotone"] = "rbxassetid://133716875028903",
	["sticker-smile-circle-2-linear"] = "rbxassetid://80176841777447",
	["sticker-smile-circle-2-outline"] = "rbxassetid://120155302875460",
	["sticker-smile-circle-bold"] = "rbxassetid://85204383335233",
	["sticker-smile-circle-bold-duotone"] = "rbxassetid://85506738934079",
	["sticker-smile-circle-broken"] = "rbxassetid://78107048863258",
	["sticker-smile-circle-line-duotone"] = "rbxassetid://82349269845287",
	["sticker-smile-circle-linear"] = "rbxassetid://90184239143770",
	["sticker-smile-circle-outline"] = "rbxassetid://89903398339693",
	["sticker-smile-square-bold"] = "rbxassetid://106650929786110",
	["sticker-smile-square-bold-duotone"] = "rbxassetid://110881981637049",
	["sticker-smile-square-broken"] = "rbxassetid://77052295078456",
	["sticker-smile-square-line-duotone"] = "rbxassetid://122652787196729",
	["sticker-smile-square-linear"] = "rbxassetid://124526913529670",
	["sticker-smile-square-outline"] = "rbxassetid://109158757623968",
	["sticker-square-bold"] = "rbxassetid://91592586854875",
	["sticker-square-bold-duotone"] = "rbxassetid://115636300659093",
	["sticker-square-broken"] = "rbxassetid://84067842972456",
	["sticker-square-line-duotone"] = "rbxassetid://86678478733357",
	["sticker-square-linear"] = "rbxassetid://131298092987741",
	["sticker-square-outline"] = "rbxassetid://109363569928080",
	["stop-bold"] = "rbxassetid://81987034482699",
	["stop-bold-duotone"] = "rbxassetid://78628664332723",
	["stop-broken"] = "rbxassetid://129749650481404",
	["stop-circle-bold"] = "rbxassetid://108380991475628",
	["stop-circle-bold-duotone"] = "rbxassetid://98741966043793",
	["stop-circle-broken"] = "rbxassetid://90108312955109",
	["stop-circle-line-duotone"] = "rbxassetid://89528208895889",
	["stop-circle-linear"] = "rbxassetid://85772714611863",
	["stop-circle-outline"] = "rbxassetid://128180813650388",
	["stop-line-duotone"] = "rbxassetid://112085869065843",
	["stop-linear"] = "rbxassetid://113510191996886",
	["stop-outline"] = "rbxassetid://107430139036424",
	["stopwatch-bold"] = "rbxassetid://118896472143182",
	["stopwatch-bold-duotone"] = "rbxassetid://93458278471389",
	["stopwatch-broken"] = "rbxassetid://83000565341571",
	["stopwatch-line-duotone"] = "rbxassetid://106660219264264",
	["stopwatch-linear"] = "rbxassetid://88516823931308",
	["stopwatch-outline"] = "rbxassetid://114860899646431",
	["stopwatch-pause-bold"] = "rbxassetid://87099558672298",
	["stopwatch-pause-bold-duotone"] = "rbxassetid://88602272505344",
	["stopwatch-pause-broken"] = "rbxassetid://90141432305963",
	["stopwatch-pause-line-duotone"] = "rbxassetid://119170702601920",
	["stopwatch-pause-linear"] = "rbxassetid://106769360652961",
	["stopwatch-pause-outline"] = "rbxassetid://128219488381444",
	["stopwatch-play-bold"] = "rbxassetid://97438410366861",
	["stopwatch-play-bold-duotone"] = "rbxassetid://70781958415618",
	["stopwatch-play-broken"] = "rbxassetid://120836602185039",
	["stopwatch-play-line-duotone"] = "rbxassetid://126380796368325",
	["stopwatch-play-linear"] = "rbxassetid://77985125442827",
	["stopwatch-play-outline"] = "rbxassetid://78287573520915",
	["stream-bold"] = "rbxassetid://137050375293417",
	["stream-bold-duotone"] = "rbxassetid://97490874598857",
	["stream-broken"] = "rbxassetid://108917185568183",
	["stream-line-duotone"] = "rbxassetid://93086147765746",
	["stream-linear"] = "rbxassetid://85724250046334",
	["stream-outline"] = "rbxassetid://93524762186385",
	["streets-bold"] = "rbxassetid://73004429749236",
	["streets-bold-duotone"] = "rbxassetid://128176784608344",
	["streets-broken"] = "rbxassetid://73577583832138",
	["streets-line-duotone"] = "rbxassetid://134703775543342",
	["streets-linear"] = "rbxassetid://118849385533978",
	["streets-map-point-bold"] = "rbxassetid://103312515400216",
	["streets-map-point-bold-duotone"] = "rbxassetid://123545216951396",
	["streets-map-point-broken"] = "rbxassetid://88607663369626",
	["streets-map-point-line-duotone"] = "rbxassetid://126966352127724",
	["streets-map-point-linear"] = "rbxassetid://113662086183371",
	["streets-map-point-outline"] = "rbxassetid://137399467943867",
	["streets-navigation-bold"] = "rbxassetid://106717116500472",
	["streets-navigation-bold-duotone"] = "rbxassetid://116437413378993",
	["streets-navigation-broken"] = "rbxassetid://91462780845333",
	["streets-navigation-line-duotone"] = "rbxassetid://88751518544072",
	["streets-navigation-linear"] = "rbxassetid://85187080230242",
	["streets-navigation-outline"] = "rbxassetid://127004073050665",
	["streets-outline"] = "rbxassetid://98791443680959",
	["stretching-bold"] = "rbxassetid://93675711491420",
	["stretching-bold-duotone"] = "rbxassetid://129400152010176",
	["stretching-broken"] = "rbxassetid://109774739404725",
	["stretching-line-duotone"] = "rbxassetid://116580068074021",
	["stretching-linear"] = "rbxassetid://102507730346334",
	["stretching-outline"] = "rbxassetid://127202435693863",
	["stretching-round-bold"] = "rbxassetid://78522785077975",
	["stretching-round-bold-duotone"] = "rbxassetid://134315332417995",
	["stretching-round-broken"] = "rbxassetid://134385312195723",
	["stretching-round-line-duotone"] = "rbxassetid://126836577085843",
	["stretching-round-linear"] = "rbxassetid://81320770457363",
	["stretching-round-outline"] = "rbxassetid://135021206118202",
	["structure-bold"] = "rbxassetid://82592687617983",
	["structure-bold-duotone"] = "rbxassetid://94322212988917",
	["structure-broken"] = "rbxassetid://133974405395198",
	["structure-line-duotone"] = "rbxassetid://77531182694311",
	["structure-linear"] = "rbxassetid://114723859617084",
	["structure-outline"] = "rbxassetid://74172634910979",
	["subtitles-bold"] = "rbxassetid://136386805103196",
	["subtitles-bold-duotone"] = "rbxassetid://97005570051412",
	["subtitles-broken"] = "rbxassetid://77518353701394",
	["subtitles-line-duotone"] = "rbxassetid://72172544373883",
	["subtitles-linear"] = "rbxassetid://94278275327829",
	["subtitles-outline"] = "rbxassetid://111289236710795",
	["suitcase-bold"] = "rbxassetid://104946983294612",
	["suitcase-bold-duotone"] = "rbxassetid://135911549304061",
	["suitcase-broken"] = "rbxassetid://86848812377375",
	["suitcase-line-duotone"] = "rbxassetid://85004201756609",
	["suitcase-linear"] = "rbxassetid://99953219374401",
	["suitcase-lines-bold"] = "rbxassetid://124611109739574",
	["suitcase-lines-bold-duotone"] = "rbxassetid://76194812876510",
	["suitcase-lines-broken"] = "rbxassetid://124255049556237",
	["suitcase-lines-line-duotone"] = "rbxassetid://73671730076657",
	["suitcase-lines-linear"] = "rbxassetid://126870312198829",
	["suitcase-lines-outline"] = "rbxassetid://115221338369492",
	["suitcase-outline"] = "rbxassetid://114409865131542",
	["suitcase-tag-bold"] = "rbxassetid://112174358534580",
	["suitcase-tag-bold-duotone"] = "rbxassetid://71512830906287",
	["suitcase-tag-broken"] = "rbxassetid://112613669131475",
	["suitcase-tag-line-duotone"] = "rbxassetid://116553098504431",
	["suitcase-tag-linear"] = "rbxassetid://80707388368668",
	["suitcase-tag-outline"] = "rbxassetid://71969367122461",
	["sun-2-bold"] = "rbxassetid://91474658549548",
	["sun-2-bold-duotone"] = "rbxassetid://82159746637355",
	["sun-2-broken"] = "rbxassetid://75499572914409",
	["sun-2-line-duotone"] = "rbxassetid://94942365961582",
	["sun-2-linear"] = "rbxassetid://108009441161605",
	["sun-2-outline"] = "rbxassetid://132995119468680",
	["sun-bold"] = "rbxassetid://117590500180033",
	["sun-bold-duotone"] = "rbxassetid://99623288485097",
	["sun-broken"] = "rbxassetid://131890327773974",
	["sun-fog-bold"] = "rbxassetid://87435280817694",
	["sun-fog-bold-duotone"] = "rbxassetid://89418803502962",
	["sun-fog-broken"] = "rbxassetid://110423055149828",
	["sun-fog-line-duotone"] = "rbxassetid://138743405812800",
	["sun-fog-linear"] = "rbxassetid://79515306266377",
	["sun-fog-outline"] = "rbxassetid://84472513352957",
	["sun-line-duotone"] = "rbxassetid://106061646117709",
	["sun-linear"] = "rbxassetid://126776232857992",
	["sun-outline"] = "rbxassetid://125870356521626",
	["sunrise-bold"] = "rbxassetid://75484973989494",
	["sunrise-bold-duotone"] = "rbxassetid://120437892553881",
	["sunrise-broken"] = "rbxassetid://107845194361506",
	["sunrise-line-duotone"] = "rbxassetid://77139369198147",
	["sunrise-linear"] = "rbxassetid://135696396857067",
	["sunrise-outline"] = "rbxassetid://95189214580187",
	["sunset-bold"] = "rbxassetid://71097081264800",
	["sunset-bold-duotone"] = "rbxassetid://74346923848130",
	["sunset-broken"] = "rbxassetid://102249777649628",
	["sunset-line-duotone"] = "rbxassetid://82152795527189",
	["sunset-linear"] = "rbxassetid://118723067445845",
	["sunset-outline"] = "rbxassetid://102748087669631",
	["suspension-bold"] = "rbxassetid://84119842548959",
	["suspension-bolt-bold"] = "rbxassetid://70970017461409",
	["suspension-bolt-linear"] = "rbxassetid://97397205750515",
	["suspension-cross-bold"] = "rbxassetid://116676205332516",
	["suspension-cross-linear"] = "rbxassetid://86060750505772",
	["suspension-linear"] = "rbxassetid://81028753196479",
	["swimming-bold"] = "rbxassetid://86794234647329",
	["swimming-bold-duotone"] = "rbxassetid://77734256551175",
	["swimming-broken"] = "rbxassetid://90816248786967",
	["swimming-line-duotone"] = "rbxassetid://112302144097163",
	["swimming-linear"] = "rbxassetid://109637248313430",
	["swimming-outline"] = "rbxassetid://120991017507469",
	["syringe-bold"] = "rbxassetid://74944836618938",
	["syringe-bold-duotone"] = "rbxassetid://111842894297254",
	["syringe-broken"] = "rbxassetid://138939865890634",
	["syringe-line-duotone"] = "rbxassetid://85229280030273",
	["syringe-linear"] = "rbxassetid://119853632221567",
	["syringe-outline"] = "rbxassetid://109834661925207",
	["t-shirt-bold"] = "rbxassetid://89083139578707",
	["t-shirt-bold-duotone"] = "rbxassetid://87795200482465",
	["t-shirt-broken"] = "rbxassetid://105256351290313",
	["t-shirt-line-duotone"] = "rbxassetid://101393660537532",
	["t-shirt-linear"] = "rbxassetid://87664087333883",
	["t-shirt-outline"] = "rbxassetid://89133943445531",
	["tablet-bold"] = "rbxassetid://72450303882114",
	["tablet-bold-duotone"] = "rbxassetid://131048044750974",
	["tablet-broken"] = "rbxassetid://114240524144157",
	["tablet-line-duotone"] = "rbxassetid://125357596287207",
	["tablet-linear"] = "rbxassetid://129382684975012",
	["tablet-outline"] = "rbxassetid://107603480249480",
	["tag-bold"] = "rbxassetid://106092784438331",
	["tag-bold-duotone"] = "rbxassetid://85763900232550",
	["tag-broken"] = "rbxassetid://109077854936165",
	["tag-horizontal-bold"] = "rbxassetid://137208495811844",
	["tag-horizontal-bold-duotone"] = "rbxassetid://102196443967195",
	["tag-horizontal-broken"] = "rbxassetid://74239619140358",
	["tag-horizontal-line-duotone"] = "rbxassetid://134306672616491",
	["tag-horizontal-linear"] = "rbxassetid://137763449386330",
	["tag-horizontal-outline"] = "rbxassetid://124749236219678",
	["tag-line-duotone"] = "rbxassetid://97858379175219",
	["tag-linear"] = "rbxassetid://89975969223393",
	["tag-outline"] = "rbxassetid://96476821964729",
	["tag-price-bold"] = "rbxassetid://139330352014349",
	["tag-price-bold-duotone"] = "rbxassetid://91404435675580",
	["tag-price-broken"] = "rbxassetid://101275933052590",
	["tag-price-line-duotone"] = "rbxassetid://132191007124131",
	["tag-price-linear"] = "rbxassetid://89254772232273",
	["tag-price-outline"] = "rbxassetid://86254374450651",
	["target-bold"] = "rbxassetid://71083101429210",
	["target-bold-duotone"] = "rbxassetid://87839091594999",
	["target-broken"] = "rbxassetid://77644973887563",
	["target-line-duotone"] = "rbxassetid://120879117377907",
	["target-linear"] = "rbxassetid://71617062045171",
	["target-outline"] = "rbxassetid://125724633471934",
	["tea-cup-bold"] = "rbxassetid://81269020320152",
	["tea-cup-bold-duotone"] = "rbxassetid://107814645965631",
	["tea-cup-broken"] = "rbxassetid://92502688056865",
	["tea-cup-line-duotone"] = "rbxassetid://105039821259927",
	["tea-cup-linear"] = "rbxassetid://91623566235256",
	["tea-cup-outline"] = "rbxassetid://104568328201529",
	["telescope-bold"] = "rbxassetid://112666909064777",
	["telescope-bold-duotone"] = "rbxassetid://102787067971625",
	["telescope-broken"] = "rbxassetid://81751432637721",
	["telescope-line-duotone"] = "rbxassetid://118368031296916",
	["telescope-linear"] = "rbxassetid://132762925496815",
	["telescope-outline"] = "rbxassetid://90213142476256",
	["temperature-bold"] = "rbxassetid://112175927992686",
	["temperature-bold-duotone"] = "rbxassetid://73845100070255",
	["temperature-broken"] = "rbxassetid://137442038687123",
	["temperature-line-duotone"] = "rbxassetid://125692060126028",
	["temperature-linear"] = "rbxassetid://106218554127779",
	["temperature-outline"] = "rbxassetid://110755048451110",
	["tennis-2-bold"] = "rbxassetid://132685927629405",
	["tennis-2-bold-duotone"] = "rbxassetid://128138381692456",
	["tennis-2-broken"] = "rbxassetid://137891995950532",
	["tennis-2-line-duotone"] = "rbxassetid://84614072915112",
	["tennis-2-linear"] = "rbxassetid://113479214651867",
	["tennis-2-outline"] = "rbxassetid://140045075885709",
	["tennis-bold"] = "rbxassetid://100807633923595",
	["tennis-bold-duotone"] = "rbxassetid://97675190996472",
	["tennis-broken"] = "rbxassetid://83893175424881",
	["tennis-line-duotone"] = "rbxassetid://73132065239330",
	["tennis-linear"] = "rbxassetid://90584049987086",
	["tennis-outline"] = "rbxassetid://126144764839464",
	["test-tube-bold"] = "rbxassetid://111440711942875",
	["test-tube-bold-duotone"] = "rbxassetid://93442476414465",
	["test-tube-broken"] = "rbxassetid://106970760547052",
	["test-tube-line-duotone"] = "rbxassetid://87089961405547",
	["test-tube-linear"] = "rbxassetid://102941800275901",
	["test-tube-minimalistic-bold"] = "rbxassetid://70855878185407",
	["test-tube-minimalistic-bold-duotone"] = "rbxassetid://98684868072859",
	["test-tube-minimalistic-broken"] = "rbxassetid://83223358149459",
	["test-tube-minimalistic-line-duotone"] = "rbxassetid://135471686166371",
	["test-tube-minimalistic-linear"] = "rbxassetid://103441261473541",
	["test-tube-minimalistic-outline"] = "rbxassetid://85312401867548",
	["test-tube-outline"] = "rbxassetid://74800359411552",
	["text-bold"] = "rbxassetid://134628365459549",
	["text-bold-bold"] = "rbxassetid://139882292900892",
	["text-bold-bold-duotone"] = "rbxassetid://89661772897417",
	["text-bold-broken"] = "rbxassetid://126639074682915",
	["text-bold-circle-bold"] = "rbxassetid://79290285574949",
	["text-bold-circle-bold-duotone"] = "rbxassetid://107877928064762",
	["text-bold-circle-broken"] = "rbxassetid://119018692033332",
	["text-bold-circle-line-duotone"] = "rbxassetid://95925805816945",
	["text-bold-circle-linear"] = "rbxassetid://108592205231281",
	["text-bold-circle-outline"] = "rbxassetid://119380503974917",
	["text-bold-duotone"] = "rbxassetid://73031791047534",
	["text-bold-line-duotone"] = "rbxassetid://108952652179752",
	["text-bold-linear"] = "rbxassetid://138942904970587",
	["text-bold-outline"] = "rbxassetid://135838935202429",
	["text-bold-square-bold"] = "rbxassetid://79006047376007",
	["text-bold-square-bold-duotone"] = "rbxassetid://93961623548967",
	["text-bold-square-broken"] = "rbxassetid://126849746620972",
	["text-bold-square-line-duotone"] = "rbxassetid://108525056839360",
	["text-bold-square-linear"] = "rbxassetid://99628385916276",
	["text-bold-square-outline"] = "rbxassetid://137021817806237",
	["text-broken"] = "rbxassetid://101368450366554",
	["text-circle-bold"] = "rbxassetid://132900019115915",
	["text-circle-bold-duotone"] = "rbxassetid://130489531613911",
	["text-circle-broken"] = "rbxassetid://98962335775475",
	["text-circle-line-duotone"] = "rbxassetid://80617421566958",
	["text-circle-linear"] = "rbxassetid://87799537173465",
	["text-circle-outline"] = "rbxassetid://79562500970164",
	["text-cross-bold"] = "rbxassetid://75438637380021",
	["text-cross-bold-duotone"] = "rbxassetid://120890206666154",
	["text-cross-broken"] = "rbxassetid://126712963087725",
	["text-cross-circle-bold"] = "rbxassetid://75541869223727",
	["text-cross-circle-bold-duotone"] = "rbxassetid://88891818331561",
	["text-cross-circle-broken"] = "rbxassetid://75701072146140",
	["text-cross-circle-line-duotone"] = "rbxassetid://122368195546989",
	["text-cross-circle-linear"] = "rbxassetid://133709579836882",
	["text-cross-circle-outline"] = "rbxassetid://106835351115639",
	["text-cross-line-duotone"] = "rbxassetid://136802116656473",
	["text-cross-linear"] = "rbxassetid://72113584606609",
	["text-cross-outline"] = "rbxassetid://123948414421524",
	["text-cross-square-bold"] = "rbxassetid://82573645024003",
	["text-cross-square-bold-duotone"] = "rbxassetid://75665722733017",
	["text-cross-square-broken"] = "rbxassetid://93748928036546",
	["text-cross-square-line-duotone"] = "rbxassetid://136088490170781",
	["text-cross-square-linear"] = "rbxassetid://109084823983980",
	["text-cross-square-outline"] = "rbxassetid://94239680254850",
	["text-field-bold"] = "rbxassetid://98911237764660",
	["text-field-bold-duotone"] = "rbxassetid://121780944098054",
	["text-field-broken"] = "rbxassetid://128413903630654",
	["text-field-focus-bold"] = "rbxassetid://124774821883834",
	["text-field-focus-bold-duotone"] = "rbxassetid://134628991310051",
	["text-field-focus-broken"] = "rbxassetid://92265251059462",
	["text-field-focus-line-duotone"] = "rbxassetid://116030246803070",
	["text-field-focus-linear"] = "rbxassetid://81170078896971",
	["text-field-focus-outline"] = "rbxassetid://110843039594073",
	["text-field-line-duotone"] = "rbxassetid://72308483463592",
	["text-field-linear"] = "rbxassetid://98892211716992",
	["text-field-outline"] = "rbxassetid://92560874627951",
	["text-italic-bold"] = "rbxassetid://99711208999506",
	["text-italic-bold-duotone"] = "rbxassetid://102604142813605",
	["text-italic-broken"] = "rbxassetid://110838865731573",
	["text-italic-circle-bold"] = "rbxassetid://105822776188761",
	["text-italic-circle-bold-duotone"] = "rbxassetid://131974179622093",
	["text-italic-circle-broken"] = "rbxassetid://135756791073129",
	["text-italic-circle-line-duotone"] = "rbxassetid://74073393580930",
	["text-italic-circle-linear"] = "rbxassetid://136364207204334",
	["text-italic-circle-outline"] = "rbxassetid://89565456747805",
	["text-italic-line-duotone"] = "rbxassetid://124395047506005",
	["text-italic-linear"] = "rbxassetid://72393154345107",
	["text-italic-outline"] = "rbxassetid://133872810157107",
	["text-italic-square-bold"] = "rbxassetid://106379754206823",
	["text-italic-square-bold-duotone"] = "rbxassetid://90311451824205",
	["text-italic-square-broken"] = "rbxassetid://118052426143112",
	["text-italic-square-line-duotone"] = "rbxassetid://132419126151271",
	["text-italic-square-linear"] = "rbxassetid://103519263924602",
	["text-italic-square-outline"] = "rbxassetid://139652275272532",
	["text-line-duotone"] = "rbxassetid://124249590035385",
	["text-linear"] = "rbxassetid://115548216632230",
	["text-outline"] = "rbxassetid://105902060978013",
	["text-selection-bold"] = "rbxassetid://137557112875450",
	["text-selection-bold-duotone"] = "rbxassetid://99932950652339",
	["text-selection-broken"] = "rbxassetid://109184640211287",
	["text-selection-line-duotone"] = "rbxassetid://79927739358402",
	["text-selection-linear"] = "rbxassetid://72626359600977",
	["text-selection-outline"] = "rbxassetid://132746570968562",
	["text-square-2-bold"] = "rbxassetid://136952444331070",
	["text-square-2-bold-duotone"] = "rbxassetid://74024438523678",
	["text-square-2-broken"] = "rbxassetid://96330744461886",
	["text-square-2-line-duotone"] = "rbxassetid://95224769825393",
	["text-square-2-linear"] = "rbxassetid://87395055313699",
	["text-square-2-outline"] = "rbxassetid://111744752639148",
	["text-square-bold"] = "rbxassetid://135137239265675",
	["text-square-bold-duotone"] = "rbxassetid://92338516051572",
	["text-square-broken"] = "rbxassetid://100508048737021",
	["text-square-line-duotone"] = "rbxassetid://113071402309633",
	["text-square-linear"] = "rbxassetid://95932649983379",
	["text-square-outline"] = "rbxassetid://99178825303859",
	["text-underline-bold"] = "rbxassetid://101539591432747",
	["text-underline-bold-duotone"] = "rbxassetid://117085969234508",
	["text-underline-broken"] = "rbxassetid://102759581075345",
	["text-underline-circle-bold"] = "rbxassetid://112775181426135",
	["text-underline-circle-bold-duotone"] = "rbxassetid://89648264307941",
	["text-underline-circle-broken"] = "rbxassetid://100532683329730",
	["text-underline-circle-line-duotone"] = "rbxassetid://81075850675727",
	["text-underline-circle-linear"] = "rbxassetid://84653086156774",
	["text-underline-circle-outline"] = "rbxassetid://88782914310299",
	["text-underline-cross-bold"] = "rbxassetid://71846695076450",
	["text-underline-cross-bold-duotone"] = "rbxassetid://125892008445274",
	["text-underline-cross-broken"] = "rbxassetid://135404473883891",
	["text-underline-cross-line-duotone"] = "rbxassetid://114937568582626",
	["text-underline-cross-linear"] = "rbxassetid://99770726888988",
	["text-underline-cross-outline"] = "rbxassetid://115483375141216",
	["text-underline-line-duotone"] = "rbxassetid://82511664518076",
	["text-underline-linear"] = "rbxassetid://86532721689765",
	["text-underline-outline"] = "rbxassetid://102133816562214",
	["thermometer-bold"] = "rbxassetid://118971215433255",
	["thermometer-bold-duotone"] = "rbxassetid://78562701476702",
	["thermometer-broken"] = "rbxassetid://88411180421103",
	["thermometer-line-duotone"] = "rbxassetid://87424362766355",
	["thermometer-linear"] = "rbxassetid://79533278859305",
	["thermometer-outline"] = "rbxassetid://106888135856529",
	["three-squares-bold"] = "rbxassetid://110449044402886",
	["three-squares-bold-duotone"] = "rbxassetid://108974520300655",
	["three-squares-broken"] = "rbxassetid://88609808291820",
	["three-squares-line-duotone"] = "rbxassetid://132896700634305",
	["three-squares-linear"] = "rbxassetid://73081964211406",
	["three-squares-outline"] = "rbxassetid://77916058143137",
	["ticker-star-bold"] = "rbxassetid://121997263518617",
	["ticker-star-bold-duotone"] = "rbxassetid://101007798605710",
	["ticker-star-broken"] = "rbxassetid://99708665128270",
	["ticker-star-line-duotone"] = "rbxassetid://100311857535657",
	["ticker-star-linear"] = "rbxassetid://114844630327149",
	["ticker-star-outline"] = "rbxassetid://123039778906599",
	["ticket-bold"] = "rbxassetid://128755105546658",
	["ticket-bold-duotone"] = "rbxassetid://90644759057415",
	["ticket-broken"] = "rbxassetid://128371129777857",
	["ticket-line-duotone"] = "rbxassetid://76523237547871",
	["ticket-linear"] = "rbxassetid://132836498208825",
	["ticket-outline"] = "rbxassetid://102299165544258",
	["ticket-sale-bold"] = "rbxassetid://117816353388914",
	["ticket-sale-bold-duotone"] = "rbxassetid://73196336805426",
	["ticket-sale-broken"] = "rbxassetid://70610716918659",
	["ticket-sale-line-duotone"] = "rbxassetid://80982639994006",
	["ticket-sale-linear"] = "rbxassetid://122570638190726",
	["ticket-sale-outline"] = "rbxassetid://97526758634285",
	["to-pip-bold"] = "rbxassetid://122574042264102",
	["to-pip-bold-duotone"] = "rbxassetid://80653764760324",
	["to-pip-broken"] = "rbxassetid://122674281795460",
	["to-pip-line-duotone"] = "rbxassetid://106266639597250",
	["to-pip-linear"] = "rbxassetid://114249033596686",
	["to-pip-outline"] = "rbxassetid://105694356224341",
	["tornado-bold"] = "rbxassetid://135923045449439",
	["tornado-bold-duotone"] = "rbxassetid://81771264865130",
	["tornado-broken"] = "rbxassetid://80317935556454",
	["tornado-line-duotone"] = "rbxassetid://77698891941150",
	["tornado-linear"] = "rbxassetid://80870294286844",
	["tornado-outline"] = "rbxassetid://78549922226771",
	["tornado-small-bold"] = "rbxassetid://99669240821087",
	["tornado-small-bold-duotone"] = "rbxassetid://116616085179924",
	["tornado-small-broken"] = "rbxassetid://89776861098552",
	["tornado-small-line-duotone"] = "rbxassetid://115250406453882",
	["tornado-small-linear"] = "rbxassetid://88710956588114",
	["tornado-small-outline"] = "rbxassetid://110682079900042",
	["traffic-bold"] = "rbxassetid://123402546058727",
	["traffic-bold-duotone"] = "rbxassetid://136430413957807",
	["traffic-broken"] = "rbxassetid://115149570312264",
	["traffic-economy-bold"] = "rbxassetid://77900625152722",
	["traffic-economy-bold-duotone"] = "rbxassetid://99252536965629",
	["traffic-economy-broken"] = "rbxassetid://86228556535868",
	["traffic-economy-line-duotone"] = "rbxassetid://82896158335685",
	["traffic-economy-linear"] = "rbxassetid://86322945801490",
	["traffic-economy-outline"] = "rbxassetid://88224997448969",
	["traffic-line-duotone"] = "rbxassetid://104344423397432",
	["traffic-linear"] = "rbxassetid://114672918469769",
	["traffic-outline"] = "rbxassetid://107009685151697",
	["tram-bold"] = "rbxassetid://116303568356677",
	["tram-linear"] = "rbxassetid://130776119988431",
	["transfer-horizontal-bold"] = "rbxassetid://102105242487044",
	["transfer-horizontal-bold-duotone"] = "rbxassetid://138435351963934",
	["transfer-horizontal-broken"] = "rbxassetid://103063243181584",
	["transfer-horizontal-line-duotone"] = "rbxassetid://107259356729794",
	["transfer-horizontal-linear"] = "rbxassetid://100776547582370",
	["transfer-horizontal-outline"] = "rbxassetid://94110965846892",
	["transfer-vertical-bold"] = "rbxassetid://120766061002835",
	["transfer-vertical-bold-duotone"] = "rbxassetid://73205943273390",
	["transfer-vertical-broken"] = "rbxassetid://132867632369492",
	["transfer-vertical-line-duotone"] = "rbxassetid://104165522290494",
	["transfer-vertical-linear"] = "rbxassetid://92891045404610",
	["transfer-vertical-outline"] = "rbxassetid://131910671871148",
	["translation-2-bold"] = "rbxassetid://78889094751104",
	["translation-2-bold-duotone"] = "rbxassetid://81724373463804",
	["translation-2-broken"] = "rbxassetid://83769837644220",
	["translation-2-line-duotone"] = "rbxassetid://132315373371645",
	["translation-2-linear"] = "rbxassetid://105420741233246",
	["translation-2-outline"] = "rbxassetid://97162755554328",
	["translation-bold"] = "rbxassetid://122179759560828",
	["translation-bold-duotone"] = "rbxassetid://134069991720417",
	["translation-broken"] = "rbxassetid://120684989056571",
	["translation-line-duotone"] = "rbxassetid://129534267417822",
	["translation-linear"] = "rbxassetid://73197957341533",
	["translation-outline"] = "rbxassetid://116554166461592",
	["transmission-bold"] = "rbxassetid://126322047226804",
	["transmission-circle-bold"] = "rbxassetid://109248720581180",
	["transmission-circle-linear"] = "rbxassetid://79738400567951",
	["transmission-linear"] = "rbxassetid://105742290491408",
	["transmission-square-bold"] = "rbxassetid://101980323704791",
	["transmission-square-linear"] = "rbxassetid://89573572485505",
	["trash-bin-2-bold"] = "rbxassetid://124950181079965",
	["trash-bin-2-bold-duotone"] = "rbxassetid://82270197541321",
	["trash-bin-2-broken"] = "rbxassetid://107100820811392",
	["trash-bin-2-line-duotone"] = "rbxassetid://100523382287343",
	["trash-bin-2-linear"] = "rbxassetid://101560152408539",
	["trash-bin-2-outline"] = "rbxassetid://95438632039834",
	["trash-bin-minimalistic-2-bold"] = "rbxassetid://137172537537016",
	["trash-bin-minimalistic-2-bold-duotone"] = "rbxassetid://92674223291310",
	["trash-bin-minimalistic-2-broken"] = "rbxassetid://71895750207385",
	["trash-bin-minimalistic-2-line-duotone"] = "rbxassetid://84487060938720",
	["trash-bin-minimalistic-2-linear"] = "rbxassetid://108715787539678",
	["trash-bin-minimalistic-2-outline"] = "rbxassetid://123581649706678",
	["trash-bin-minimalistic-bold"] = "rbxassetid://70865927459256",
	["trash-bin-minimalistic-bold-duotone"] = "rbxassetid://98841046645755",
	["trash-bin-minimalistic-broken"] = "rbxassetid://97151694883674",
	["trash-bin-minimalistic-line-duotone"] = "rbxassetid://125398786469559",
	["trash-bin-minimalistic-linear"] = "rbxassetid://102640526976018",
	["trash-bin-minimalistic-outline"] = "rbxassetid://85273537502188",
	["trash-bin-trash-bold"] = "rbxassetid://76323366897784",
	["trash-bin-trash-bold-duotone"] = "rbxassetid://70511923959326",
	["trash-bin-trash-broken"] = "rbxassetid://130544880535785",
	["trash-bin-trash-line-duotone"] = "rbxassetid://110490359373882",
	["trash-bin-trash-linear"] = "rbxassetid://94282845846270",
	["trash-bin-trash-outline"] = "rbxassetid://88683594435305",
	["treadmill-bold"] = "rbxassetid://129648402750616",
	["treadmill-bold-duotone"] = "rbxassetid://105946488144977",
	["treadmill-broken"] = "rbxassetid://114890739408878",
	["treadmill-line-duotone"] = "rbxassetid://72899535975727",
	["treadmill-linear"] = "rbxassetid://114042262975047",
	["treadmill-outline"] = "rbxassetid://76311909279147",
	["treadmill-round-bold"] = "rbxassetid://94884397103011",
	["treadmill-round-bold-duotone"] = "rbxassetid://97806041874770",
	["treadmill-round-broken"] = "rbxassetid://123218408162460",
	["treadmill-round-line-duotone"] = "rbxassetid://134661992479987",
	["treadmill-round-linear"] = "rbxassetid://109921116006406",
	["treadmill-round-outline"] = "rbxassetid://87334307653452",
	["trellis-bold"] = "rbxassetid://137017874479837",
	["trellis-bold-duotone"] = "rbxassetid://117585356898830",
	["trellis-broken"] = "rbxassetid://75661248272715",
	["trellis-line-duotone"] = "rbxassetid://83631596892734",
	["trellis-linear"] = "rbxassetid://79275752500481",
	["trellis-outline"] = "rbxassetid://120319533478538",
	["tuning-2-bold"] = "rbxassetid://82333306930313",
	["tuning-2-bold-duotone"] = "rbxassetid://121701902799716",
	["tuning-2-broken"] = "rbxassetid://77062573895378",
	["tuning-2-line-duotone"] = "rbxassetid://95022941185443",
	["tuning-2-linear"] = "rbxassetid://74348229684369",
	["tuning-2-outline"] = "rbxassetid://140005399201666",
	["tuning-3-bold"] = "rbxassetid://75757152277151",
	["tuning-3-bold-duotone"] = "rbxassetid://106012522045706",
	["tuning-3-broken"] = "rbxassetid://122074078862163",
	["tuning-3-line-duotone"] = "rbxassetid://119598166100177",
	["tuning-3-linear"] = "rbxassetid://83641009692687",
	["tuning-3-outline"] = "rbxassetid://113066664223461",
	["tuning-4-bold"] = "rbxassetid://135916377999987",
	["tuning-4-bold-duotone"] = "rbxassetid://135926348150251",
	["tuning-4-broken"] = "rbxassetid://94420848129291",
	["tuning-4-line-duotone"] = "rbxassetid://113832961543228",
	["tuning-4-linear"] = "rbxassetid://81333558331087",
	["tuning-4-outline"] = "rbxassetid://96302453795842",
	["tuning-bold"] = "rbxassetid://106185406308820",
	["tuning-bold-duotone"] = "rbxassetid://95115502353989",
	["tuning-broken"] = "rbxassetid://139684279271661",
	["tuning-line-duotone"] = "rbxassetid://112961817412105",
	["tuning-linear"] = "rbxassetid://80251857186766",
	["tuning-outline"] = "rbxassetid://78032104492942",
	["tuning-square-2-bold"] = "rbxassetid://93994359568129",
	["tuning-square-2-bold-duotone"] = "rbxassetid://115957828334655",
	["tuning-square-2-broken"] = "rbxassetid://91987629189269",
	["tuning-square-2-line-duotone"] = "rbxassetid://70681252174150",
	["tuning-square-2-linear"] = "rbxassetid://100233628078159",
	["tuning-square-2-outline"] = "rbxassetid://75604184247454",
	["tuning-square-bold"] = "rbxassetid://138100521939866",
	["tuning-square-bold-duotone"] = "rbxassetid://115502987142359",
	["tuning-square-broken"] = "rbxassetid://87384766718777",
	["tuning-square-line-duotone"] = "rbxassetid://132139650115855",
	["tuning-square-linear"] = "rbxassetid://126596314997401",
	["tuning-square-outline"] = "rbxassetid://85777270305541",
	["turntable-bold"] = "rbxassetid://89367537824987",
	["turntable-bold-duotone"] = "rbxassetid://93093543702787",
	["turntable-broken"] = "rbxassetid://76959179973710",
	["turntable-line-duotone"] = "rbxassetid://116842000532836",
	["turntable-linear"] = "rbxassetid://139839088323279",
	["turntable-minimalistic-bold"] = "rbxassetid://115978033833640",
	["turntable-minimalistic-bold-duotone"] = "rbxassetid://78222712345377",
	["turntable-minimalistic-broken"] = "rbxassetid://124987978993564",
	["turntable-minimalistic-line-duotone"] = "rbxassetid://130088407792448",
	["turntable-minimalistic-linear"] = "rbxassetid://112360115412931",
	["turntable-minimalistic-outline"] = "rbxassetid://99216183576626",
	["turntable-music-note-bold"] = "rbxassetid://73335854917174",
	["turntable-music-note-bold-duotone"] = "rbxassetid://106243495741203",
	["turntable-music-note-broken"] = "rbxassetid://109233956005020",
	["turntable-music-note-line-duotone"] = "rbxassetid://114797749173728",
	["turntable-music-note-linear"] = "rbxassetid://133088866128492",
	["turntable-music-note-outline"] = "rbxassetid://98462349822737",
	["turntable-outline"] = "rbxassetid://72013489369415",
	["tv-bold"] = "rbxassetid://81328242137501",
	["tv-bold-duotone"] = "rbxassetid://110810684988125",
	["tv-broken"] = "rbxassetid://125394003926606",
	["tv-line-duotone"] = "rbxassetid://113068754856126",
	["tv-linear"] = "rbxassetid://79695544027437",
	["tv-outline"] = "rbxassetid://73016417185857",
	["ufo-2-bold"] = "rbxassetid://108307092452400",
	["ufo-2-bold-duotone"] = "rbxassetid://76274564359079",
	["ufo-2-broken"] = "rbxassetid://84812893242011",
	["ufo-2-line-duotone"] = "rbxassetid://95325123231241",
	["ufo-2-linear"] = "rbxassetid://124826443703365",
	["ufo-2-outline"] = "rbxassetid://139289154547913",
	["ufo-3-bold"] = "rbxassetid://140510327756200",
	["ufo-3-bold-duotone"] = "rbxassetid://109304482376357",
	["ufo-3-broken"] = "rbxassetid://121744921669791",
	["ufo-3-line-duotone"] = "rbxassetid://105803434386577",
	["ufo-3-linear"] = "rbxassetid://105696310637416",
	["ufo-3-outline"] = "rbxassetid://123056108320997",
	["ufo-bold"] = "rbxassetid://74519584196021",
	["ufo-bold-duotone"] = "rbxassetid://139416948057737",
	["ufo-broken"] = "rbxassetid://131968716098329",
	["ufo-line-duotone"] = "rbxassetid://120517932527693",
	["ufo-linear"] = "rbxassetid://109548691163799",
	["ufo-outline"] = "rbxassetid://129138757970457",
	["umbrella-bold"] = "rbxassetid://91254497875369",
	["umbrella-bold-duotone"] = "rbxassetid://98443348073195",
	["umbrella-broken"] = "rbxassetid://79301769930582",
	["umbrella-line-duotone"] = "rbxassetid://97165620938195",
	["umbrella-linear"] = "rbxassetid://116344110361872",
	["umbrella-outline"] = "rbxassetid://91838471327677",
	["undo-left-bold"] = "rbxassetid://101535300462497",
	["undo-left-bold-duotone"] = "rbxassetid://135654741595460",
	["undo-left-broken"] = "rbxassetid://110999528998234",
	["undo-left-line-duotone"] = "rbxassetid://87572549100503",
	["undo-left-linear"] = "rbxassetid://113999189063409",
	["undo-left-outline"] = "rbxassetid://84135030998003",
	["undo-left-round-bold"] = "rbxassetid://93326283820468",
	["undo-left-round-bold-duotone"] = "rbxassetid://105592356513210",
	["undo-left-round-broken"] = "rbxassetid://118798007416426",
	["undo-left-round-line-duotone"] = "rbxassetid://108469929480045",
	["undo-left-round-linear"] = "rbxassetid://97656309761883",
	["undo-left-round-outline"] = "rbxassetid://88982568304642",
	["undo-left-round-square-bold"] = "rbxassetid://121916928029783",
	["undo-left-round-square-bold-duotone"] = "rbxassetid://81464675514038",
	["undo-left-round-square-broken"] = "rbxassetid://99375348710456",
	["undo-left-round-square-line-duotone"] = "rbxassetid://72071486547562",
	["undo-left-round-square-linear"] = "rbxassetid://98278603601780",
	["undo-left-round-square-outline"] = "rbxassetid://124231671212257",
	["undo-left-square-bold"] = "rbxassetid://72621879478446",
	["undo-left-square-bold-duotone"] = "rbxassetid://73061759474176",
	["undo-left-square-broken"] = "rbxassetid://77573977431566",
	["undo-left-square-line-duotone"] = "rbxassetid://127223102881746",
	["undo-left-square-linear"] = "rbxassetid://95604508203312",
	["undo-left-square-outline"] = "rbxassetid://100303919063413",
	["undo-right-bold"] = "rbxassetid://130557105074315",
	["undo-right-bold-duotone"] = "rbxassetid://82900958359510",
	["undo-right-broken"] = "rbxassetid://131498427805370",
	["undo-right-line-duotone"] = "rbxassetid://110199648398589",
	["undo-right-linear"] = "rbxassetid://133925184913840",
	["undo-right-outline"] = "rbxassetid://136687706046642",
	["undo-right-round-bold"] = "rbxassetid://130521277062566",
	["undo-right-round-bold-duotone"] = "rbxassetid://104348371546155",
	["undo-right-round-broken"] = "rbxassetid://93169144732905",
	["undo-right-round-line-duotone"] = "rbxassetid://105773498851693",
	["undo-right-round-linear"] = "rbxassetid://91276930838402",
	["undo-right-round-outline"] = "rbxassetid://83260280126500",
	["undo-right-round-square-bold"] = "rbxassetid://88065835584182",
	["undo-right-round-square-bold-duotone"] = "rbxassetid://91533856849801",
	["undo-right-round-square-broken"] = "rbxassetid://120022708884516",
	["undo-right-round-square-line-duotone"] = "rbxassetid://136164473500559",
	["undo-right-round-square-linear"] = "rbxassetid://75521767637776",
	["undo-right-round-square-outline"] = "rbxassetid://71264967320005",
	["undo-right-square-bold"] = "rbxassetid://80269849465980",
	["undo-right-square-bold-duotone"] = "rbxassetid://122234640758594",
	["undo-right-square-broken"] = "rbxassetid://128358458602407",
	["undo-right-square-line-duotone"] = "rbxassetid://124765459162030",
	["undo-right-square-linear"] = "rbxassetid://114012799490748",
	["undo-right-square-outline"] = "rbxassetid://120834420018983",
	["unread-bold"] = "rbxassetid://110416886370701",
	["unread-bold-duotone"] = "rbxassetid://125407821239352",
	["unread-broken"] = "rbxassetid://127985164485155",
	["unread-line-duotone"] = "rbxassetid://114436029333598",
	["unread-linear"] = "rbxassetid://124363665396833",
	["unread-outline"] = "rbxassetid://99877753269040",
	["upload-bold"] = "rbxassetid://82181626860091",
	["upload-bold-duotone"] = "rbxassetid://121430409936172",
	["upload-broken"] = "rbxassetid://89972612921418",
	["upload-line-duotone"] = "rbxassetid://88096182495970",
	["upload-linear"] = "rbxassetid://140356881321804",
	["upload-minimalistic-bold"] = "rbxassetid://107646669869079",
	["upload-minimalistic-bold-duotone"] = "rbxassetid://137846734646927",
	["upload-minimalistic-broken"] = "rbxassetid://123131131200522",
	["upload-minimalistic-line-duotone"] = "rbxassetid://103230874428330",
	["upload-minimalistic-linear"] = "rbxassetid://79657522820532",
	["upload-minimalistic-outline"] = "rbxassetid://82770168930983",
	["upload-outline"] = "rbxassetid://120486408734216",
	["upload-square-bold"] = "rbxassetid://119275582449778",
	["upload-square-bold-duotone"] = "rbxassetid://96775459058262",
	["upload-square-broken"] = "rbxassetid://133958417977159",
	["upload-square-line-duotone"] = "rbxassetid://108767027281515",
	["upload-square-linear"] = "rbxassetid://108667083248957",
	["upload-square-outline"] = "rbxassetid://140609070053729",
	["upload-track-2-bold"] = "rbxassetid://96082765006306",
	["upload-track-2-bold-duotone"] = "rbxassetid://136507213589807",
	["upload-track-2-broken"] = "rbxassetid://83965821740960",
	["upload-track-2-line-duotone"] = "rbxassetid://105973847939743",
	["upload-track-2-linear"] = "rbxassetid://77944001461841",
	["upload-track-2-outline"] = "rbxassetid://106382235493074",
	["upload-track-bold"] = "rbxassetid://123038174128910",
	["upload-track-bold-duotone"] = "rbxassetid://96901883032627",
	["upload-track-broken"] = "rbxassetid://102734950644677",
	["upload-track-line-duotone"] = "rbxassetid://103444802839141",
	["upload-track-linear"] = "rbxassetid://113334658674994",
	["upload-track-outline"] = "rbxassetid://71234725525875",
	["upload-twice-square-bold"] = "rbxassetid://81193322760208",
	["upload-twice-square-bold-duotone"] = "rbxassetid://94838490486901",
	["upload-twice-square-broken"] = "rbxassetid://82749610852919",
	["upload-twice-square-line-duotone"] = "rbxassetid://114015467628571",
	["upload-twice-square-linear"] = "rbxassetid://81889731096091",
	["upload-twice-square-outline"] = "rbxassetid://72124439102825",
	["usb-bold"] = "rbxassetid://106112000914766",
	["usb-bold-duotone"] = "rbxassetid://85450538765037",
	["usb-broken"] = "rbxassetid://73607397424075",
	["usb-circle-bold"] = "rbxassetid://94849067026483",
	["usb-circle-bold-duotone"] = "rbxassetid://72145859587488",
	["usb-circle-broken"] = "rbxassetid://128913395643600",
	["usb-circle-line-duotone"] = "rbxassetid://137023485368933",
	["usb-circle-linear"] = "rbxassetid://83111987537102",
	["usb-circle-outline"] = "rbxassetid://124596470927393",
	["usb-line-duotone"] = "rbxassetid://124043927323962",
	["usb-linear"] = "rbxassetid://84449360358241",
	["usb-outline"] = "rbxassetid://112370245945327",
	["usb-square-bold"] = "rbxassetid://86965694736385",
	["usb-square-bold-duotone"] = "rbxassetid://100139244725226",
	["usb-square-broken"] = "rbxassetid://86465109747940",
	["usb-square-line-duotone"] = "rbxassetid://93291890841441",
	["usb-square-linear"] = "rbxassetid://116314173495519",
	["usb-square-outline"] = "rbxassetid://105397576290667",
	["user-block-bold"] = "rbxassetid://114355063515473",
	["user-block-bold-duotone"] = "rbxassetid://115407047250716",
	["user-block-line-duotone"] = "rbxassetid://135941019400411",
	["user-block-linear"] = "rbxassetid://117305008411302",
	["user-block-outline"] = "rbxassetid://137584558706180",
	["user-block-rounded-bold"] = "rbxassetid://104794369369754",
	["user-block-rounded-bold-duotone"] = "rbxassetid://126549938336400",
	["user-block-rounded-line-duotone"] = "rbxassetid://119877063640261",
	["user-block-rounded-linear"] = "rbxassetid://112898341160392",
	["user-block-rounded-outline"] = "rbxassetid://133222600865558",
	["user-bold"] = "rbxassetid://125161627986415",
	["user-bold-duotone"] = "rbxassetid://75452383201285",
	["user-check-bold"] = "rbxassetid://93659367975786",
	["user-check-bold-duotone"] = "rbxassetid://70768217279173",
	["user-check-line-duotone"] = "rbxassetid://86972564106883",
	["user-check-linear"] = "rbxassetid://138899826175081",
	["user-check-outline"] = "rbxassetid://121982186782260",
	["user-check-rounded-bold"] = "rbxassetid://119674379642330",
	["user-check-rounded-bold-duotone"] = "rbxassetid://123557895545453",
	["user-check-rounded-line-duotone"] = "rbxassetid://118978684460509",
	["user-check-rounded-linear"] = "rbxassetid://95900278405528",
	["user-check-rounded-outline"] = "rbxassetid://82028276489372",
	["user-circle-bold"] = "rbxassetid://86288701652149",
	["user-circle-bold-duotone"] = "rbxassetid://79181750204216",
	["user-circle-line-duotone"] = "rbxassetid://89795742613626",
	["user-circle-linear"] = "rbxassetid://107841956079901",
	["user-circle-outline"] = "rbxassetid://74768587278630",
	["user-cross-bold"] = "rbxassetid://132471506730881",
	["user-cross-bold-duotone"] = "rbxassetid://137768986857488",
	["user-cross-line-duotone"] = "rbxassetid://131136938626734",
	["user-cross-linear"] = "rbxassetid://84641490079719",
	["user-cross-outline"] = "rbxassetid://134074075605011",
	["user-cross-rounded-bold"] = "rbxassetid://125371741244205",
	["user-cross-rounded-bold-duotone"] = "rbxassetid://80984484781157",
	["user-cross-rounded-line-duotone"] = "rbxassetid://113723633021621",
	["user-cross-rounded-linear"] = "rbxassetid://111960280006810",
	["user-cross-rounded-outline"] = "rbxassetid://109158168836588",
	["user-hand-up-bold"] = "rbxassetid://77880631966096",
	["user-hand-up-bold-duotone"] = "rbxassetid://73008171861185",
	["user-hand-up-line-duotone"] = "rbxassetid://129647137492007",
	["user-hand-up-linear"] = "rbxassetid://80915664104077",
	["user-hand-up-outline"] = "rbxassetid://117768374987900",
	["user-hands-bold"] = "rbxassetid://127075603959605",
	["user-hands-bold-duotone"] = "rbxassetid://123642426200423",
	["user-hands-line-duotone"] = "rbxassetid://133096621869489",
	["user-hands-linear"] = "rbxassetid://79855323131391",
	["user-hands-outline"] = "rbxassetid://104812929379967",
	["user-heart-bold"] = "rbxassetid://138862194107927",
	["user-heart-bold-duotone"] = "rbxassetid://86561668129991",
	["user-heart-line-duotone"] = "rbxassetid://110058308034101",
	["user-heart-linear"] = "rbxassetid://73850001246232",
	["user-heart-outline"] = "rbxassetid://128604831869333",
	["user-heart-rounded-bold"] = "rbxassetid://71668079240282",
	["user-heart-rounded-bold-duotone"] = "rbxassetid://131562598302056",
	["user-heart-rounded-line-duotone"] = "rbxassetid://124294430374725",
	["user-heart-rounded-linear"] = "rbxassetid://117166604795971",
	["user-heart-rounded-outline"] = "rbxassetid://109538843814703",
	["user-id-bold"] = "rbxassetid://98773947934088",
	["user-id-bold-duotone"] = "rbxassetid://81045831959090",
	["user-id-line-duotone"] = "rbxassetid://92110064513694",
	["user-id-linear"] = "rbxassetid://125869750781830",
	["user-id-outline"] = "rbxassetid://111684883491541",
	["user-line-duotone"] = "rbxassetid://73482102998132",
	["user-linear"] = "rbxassetid://77763836046064",
	["user-minus-bold"] = "rbxassetid://72399636270324",
	["user-minus-bold-duotone"] = "rbxassetid://106565089503131",
	["user-minus-line-duotone"] = "rbxassetid://103080750579515",
	["user-minus-linear"] = "rbxassetid://91505523809243",
	["user-minus-outline"] = "rbxassetid://107130304241254",
	["user-minus-rounded-bold"] = "rbxassetid://135268670474984",
	["user-minus-rounded-bold-duotone"] = "rbxassetid://96543034758892",
	["user-minus-rounded-line-duotone"] = "rbxassetid://86543488194634",
	["user-minus-rounded-linear"] = "rbxassetid://90587040735398",
	["user-minus-rounded-outline"] = "rbxassetid://129035415207400",
	["user-outline"] = "rbxassetid://105812567783581",
	["user-plus-bold"] = "rbxassetid://94753090743326",
	["user-plus-bold-duotone"] = "rbxassetid://128011495020001",
	["user-plus-line-duotone"] = "rbxassetid://75795075502185",
	["user-plus-linear"] = "rbxassetid://140205010654580",
	["user-plus-outline"] = "rbxassetid://110887152751672",
	["user-plus-rounded-bold"] = "rbxassetid://96300834054336",
	["user-plus-rounded-bold-duotone"] = "rbxassetid://89161248656782",
	["user-plus-rounded-line-duotone"] = "rbxassetid://115614852712356",
	["user-plus-rounded-linear"] = "rbxassetid://74837218166429",
	["user-plus-rounded-outline"] = "rbxassetid://93577131493977",
	["user-rounded-bold"] = "rbxassetid://94273456177524",
	["user-rounded-bold-duotone"] = "rbxassetid://99528388270207",
	["user-rounded-line-duotone"] = "rbxassetid://110156880004944",
	["user-rounded-linear"] = "rbxassetid://131456424364681",
	["user-rounded-outline"] = "rbxassetid://108754718272811",
	["user-speak-bold"] = "rbxassetid://110385470358124",
	["user-speak-bold-duotone"] = "rbxassetid://77757132328056",
	["user-speak-line-duotone"] = "rbxassetid://90555839587260",
	["user-speak-linear"] = "rbxassetid://98751290517541",
	["user-speak-outline"] = "rbxassetid://74238958305855",
	["user-speak-rounded-bold"] = "rbxassetid://107485687385793",
	["user-speak-rounded-bold-duotone"] = "rbxassetid://132073310984084",
	["user-speak-rounded-line-duotone"] = "rbxassetid://140269899900966",
	["user-speak-rounded-linear"] = "rbxassetid://77497680364766",
	["user-speak-rounded-outline"] = "rbxassetid://103354162278898",
	["users-group-rounded-bold"] = "rbxassetid://126742251911152",
	["users-group-rounded-bold-duotone"] = "rbxassetid://125795433470799",
	["users-group-rounded-line-duotone"] = "rbxassetid://106734511415211",
	["users-group-rounded-linear"] = "rbxassetid://82690154076779",
	["users-group-rounded-outline"] = "rbxassetid://87786327655941",
	["users-group-two-rounded-bold"] = "rbxassetid://127970090727557",
	["users-group-two-rounded-bold-duotone"] = "rbxassetid://137540150239513",
	["users-group-two-rounded-line-duotone"] = "rbxassetid://71424124222759",
	["users-group-two-rounded-linear"] = "rbxassetid://134615520644461",
	["users-group-two-rounded-outline"] = "rbxassetid://103719209030086",
	["verified-check-bold"] = "rbxassetid://119783053916823",
	["verified-check-bold-duotone"] = "rbxassetid://128256039484019",
	["verified-check-broken"] = "rbxassetid://117444916788890",
	["verified-check-line-duotone"] = "rbxassetid://133045085134543",
	["verified-check-linear"] = "rbxassetid://103360997878426",
	["verified-check-outline"] = "rbxassetid://108731840056774",
	["video-frame-2-bold"] = "rbxassetid://82337478304413",
	["video-frame-2-bold-duotone"] = "rbxassetid://82136362442442",
	["video-frame-2-broken"] = "rbxassetid://102016841381375",
	["video-frame-2-line-duotone"] = "rbxassetid://128715766879907",
	["video-frame-2-linear"] = "rbxassetid://77705532111538",
	["video-frame-2-outline"] = "rbxassetid://119829525878202",
	["video-frame-bold"] = "rbxassetid://73128756981234",
	["video-frame-bold-duotone"] = "rbxassetid://127600974453038",
	["video-frame-broken"] = "rbxassetid://106914501519787",
	["video-frame-cut-2-bold"] = "rbxassetid://119780853690159",
	["video-frame-cut-2-bold-duotone"] = "rbxassetid://126402882063560",
	["video-frame-cut-2-broken"] = "rbxassetid://107010380381390",
	["video-frame-cut-2-line-duotone"] = "rbxassetid://135260793267360",
	["video-frame-cut-2-linear"] = "rbxassetid://106887714332100",
	["video-frame-cut-2-outline"] = "rbxassetid://88716834957036",
	["video-frame-cut-bold"] = "rbxassetid://123929691789983",
	["video-frame-cut-bold-duotone"] = "rbxassetid://106294060080434",
	["video-frame-cut-broken"] = "rbxassetid://140325288574454",
	["video-frame-cut-line-duotone"] = "rbxassetid://88491923553936",
	["video-frame-cut-linear"] = "rbxassetid://125080381919512",
	["video-frame-cut-outline"] = "rbxassetid://102761817992324",
	["video-frame-line-duotone"] = "rbxassetid://118906171366397",
	["video-frame-linear"] = "rbxassetid://90163448551713",
	["video-frame-outline"] = "rbxassetid://140483082257004",
	["video-frame-play-horizontal-bold"] = "rbxassetid://122648668294196",
	["video-frame-play-horizontal-bold-duotone"] = "rbxassetid://72556353337105",
	["video-frame-play-horizontal-broken"] = "rbxassetid://117616761695826",
	["video-frame-play-horizontal-line-duotone"] = "rbxassetid://117281933557693",
	["video-frame-play-horizontal-linear"] = "rbxassetid://130889361972900",
	["video-frame-play-horizontal-outline"] = "rbxassetid://86536286728804",
	["video-frame-play-vertical-bold"] = "rbxassetid://85138471863840",
	["video-frame-play-vertical-bold-duotone"] = "rbxassetid://122348860286784",
	["video-frame-play-vertical-broken"] = "rbxassetid://73650774665902",
	["video-frame-play-vertical-line-duotone"] = "rbxassetid://133434113580224",
	["video-frame-play-vertical-linear"] = "rbxassetid://90560363236286",
	["video-frame-play-vertical-outline"] = "rbxassetid://126603988491875",
	["video-frame-replace-bold"] = "rbxassetid://138891570992053",
	["video-frame-replace-bold-duotone"] = "rbxassetid://125435562887944",
	["video-frame-replace-broken"] = "rbxassetid://80508368590231",
	["video-frame-replace-line-duotone"] = "rbxassetid://135222626630230",
	["video-frame-replace-linear"] = "rbxassetid://70760512179071",
	["video-frame-replace-outline"] = "rbxassetid://140603610999384",
	["video-library-bold"] = "rbxassetid://79214944944624",
	["video-library-bold-duotone"] = "rbxassetid://138014550241485",
	["video-library-broken"] = "rbxassetid://118976996223715",
	["video-library-line-duotone"] = "rbxassetid://131180165898580",
	["video-library-linear"] = "rbxassetid://71138407919793",
	["video-library-outline"] = "rbxassetid://130770520856793",
	["videocamera-add-bold"] = "rbxassetid://89427892975850",
	["videocamera-add-bold-duotone"] = "rbxassetid://108080864019910",
	["videocamera-add-broken"] = "rbxassetid://110162361297626",
	["videocamera-add-line-duotone"] = "rbxassetid://91810854086585",
	["videocamera-add-linear"] = "rbxassetid://105771392160278",
	["videocamera-add-outline"] = "rbxassetid://114182211101745",
	["videocamera-bold"] = "rbxassetid://95818845453265",
	["videocamera-bold-duotone"] = "rbxassetid://131379977272597",
	["videocamera-broken"] = "rbxassetid://71720214961394",
	["videocamera-line-duotone"] = "rbxassetid://77625969042782",
	["videocamera-linear"] = "rbxassetid://105041626369848",
	["videocamera-outline"] = "rbxassetid://77697173136825",
	["videocamera-record-bold"] = "rbxassetid://88046262841338",
	["videocamera-record-bold-duotone"] = "rbxassetid://84278843732767",
	["videocamera-record-broken"] = "rbxassetid://106436447089211",
	["videocamera-record-line-duotone"] = "rbxassetid://136544441303595",
	["videocamera-record-linear"] = "rbxassetid://135395570953884",
	["videocamera-record-outline"] = "rbxassetid://85714954140403",
	["vinyl-bold"] = "rbxassetid://110848145855714",
	["vinyl-bold-duotone"] = "rbxassetid://95966448994218",
	["vinyl-broken"] = "rbxassetid://71555141791694",
	["vinyl-line-duotone"] = "rbxassetid://82082736358603",
	["vinyl-linear"] = "rbxassetid://126719436318967",
	["vinyl-outline"] = "rbxassetid://114341683339946",
	["vinyl-record-bold"] = "rbxassetid://88847483181728",
	["vinyl-record-bold-duotone"] = "rbxassetid://135921261627822",
	["vinyl-record-broken"] = "rbxassetid://106099725053639",
	["vinyl-record-line-duotone"] = "rbxassetid://119794011261944",
	["vinyl-record-linear"] = "rbxassetid://81967523588498",
	["vinyl-record-outline"] = "rbxassetid://93857401486100",
	["virus-bold"] = "rbxassetid://79496716882276",
	["virus-bold-duotone"] = "rbxassetid://106563236658975",
	["virus-broken"] = "rbxassetid://76659257543173",
	["virus-line-duotone"] = "rbxassetid://134547520097050",
	["virus-linear"] = "rbxassetid://111049945911177",
	["virus-outline"] = "rbxassetid://107409584189937",
	["volleyball-2-bold"] = "rbxassetid://88021776097939",
	["volleyball-2-bold-duotone"] = "rbxassetid://70461574068997",
	["volleyball-2-broken"] = "rbxassetid://108676329553417",
	["volleyball-2-line-duotone"] = "rbxassetid://114772155305971",
	["volleyball-2-linear"] = "rbxassetid://85440603894739",
	["volleyball-2-outline"] = "rbxassetid://84673653844497",
	["volleyball-bold"] = "rbxassetid://130485373566106",
	["volleyball-bold-duotone"] = "rbxassetid://85910157173762",
	["volleyball-broken"] = "rbxassetid://108307034071124",
	["volleyball-line-duotone"] = "rbxassetid://115922774324747",
	["volleyball-linear"] = "rbxassetid://104429720839816",
	["volleyball-outline"] = "rbxassetid://75418470992532",
	["volume-bold"] = "rbxassetid://102626706004883",
	["volume-bold-duotone"] = "rbxassetid://129623450910218",
	["volume-broken"] = "rbxassetid://137513820506771",
	["volume-cross-bold"] = "rbxassetid://109348232574607",
	["volume-cross-bold-duotone"] = "rbxassetid://117207356329740",
	["volume-cross-broken"] = "rbxassetid://127521440666858",
	["volume-cross-line-duotone"] = "rbxassetid://103861694868994",
	["volume-cross-linear"] = "rbxassetid://108864858544993",
	["volume-cross-outline"] = "rbxassetid://81751744229850",
	["volume-knob-bold"] = "rbxassetid://97370286327773",
	["volume-knob-bold-duotone"] = "rbxassetid://97476034944383",
	["volume-knob-broken"] = "rbxassetid://75178257123970",
	["volume-knob-line-duotone"] = "rbxassetid://85098417373376",
	["volume-knob-linear"] = "rbxassetid://127060005162682",
	["volume-knob-outline"] = "rbxassetid://76438194735219",
	["volume-line-duotone"] = "rbxassetid://95646979315220",
	["volume-linear"] = "rbxassetid://103581931632748",
	["volume-loud-bold"] = "rbxassetid://133324163109944",
	["volume-loud-bold-duotone"] = "rbxassetid://95765475520663",
	["volume-loud-broken"] = "rbxassetid://94758347474431",
	["volume-loud-line-duotone"] = "rbxassetid://78098968869403",
	["volume-loud-linear"] = "rbxassetid://116945756793938",
	["volume-loud-outline"] = "rbxassetid://80627826821563",
	["volume-outline"] = "rbxassetid://105201866812719",
	["volume-small-bold"] = "rbxassetid://116725011263323",
	["volume-small-bold-duotone"] = "rbxassetid://70760631940142",
	["volume-small-broken"] = "rbxassetid://73290657780996",
	["volume-small-line-duotone"] = "rbxassetid://99297074056226",
	["volume-small-linear"] = "rbxassetid://78826003629078",
	["volume-small-outline"] = "rbxassetid://132843759145993",
	["wad-of-money-bold"] = "rbxassetid://105559865289319",
	["wad-of-money-bold-duotone"] = "rbxassetid://103341416246866",
	["wad-of-money-broken"] = "rbxassetid://131741967036192",
	["wad-of-money-line-duotone"] = "rbxassetid://133590950314303",
	["wad-of-money-linear"] = "rbxassetid://100428216171182",
	["wad-of-money-outline"] = "rbxassetid://87581738561354",
	["walking-bold"] = "rbxassetid://133190246297220",
	["walking-bold-duotone"] = "rbxassetid://128025772110845",
	["walking-broken"] = "rbxassetid://81378116242660",
	["walking-line-duotone"] = "rbxassetid://109018597989403",
	["walking-linear"] = "rbxassetid://136818032350519",
	["walking-outline"] = "rbxassetid://111234207673897",
	["walking-round-bold"] = "rbxassetid://105069478354242",
	["walking-round-bold-duotone"] = "rbxassetid://129710848336911",
	["walking-round-broken"] = "rbxassetid://77720115758088",
	["walking-round-line-duotone"] = "rbxassetid://129365075586501",
	["walking-round-linear"] = "rbxassetid://133599659988663",
	["walking-round-outline"] = "rbxassetid://120981628121451",
	["wallet-2-bold"] = "rbxassetid://103092721640216",
	["wallet-2-bold-duotone"] = "rbxassetid://100184622833903",
	["wallet-2-broken"] = "rbxassetid://79379277243913",
	["wallet-2-line-duotone"] = "rbxassetid://76035809519697",
	["wallet-2-linear"] = "rbxassetid://101132758420598",
	["wallet-2-outline"] = "rbxassetid://79750062251584",
	["wallet-bold"] = "rbxassetid://115541316499580",
	["wallet-bold-duotone"] = "rbxassetid://130482175443504",
	["wallet-broken"] = "rbxassetid://129014750527119",
	["wallet-line-duotone"] = "rbxassetid://107138371096070",
	["wallet-linear"] = "rbxassetid://100720768847463",
	["wallet-money-bold"] = "rbxassetid://91080748679499",
	["wallet-money-bold-duotone"] = "rbxassetid://95799248107169",
	["wallet-money-broken"] = "rbxassetid://103333126275923",
	["wallet-money-line-duotone"] = "rbxassetid://100296778408009",
	["wallet-money-linear"] = "rbxassetid://135940229756368",
	["wallet-money-outline"] = "rbxassetid://95627602537958",
	["wallet-outline"] = "rbxassetid://85189327428563",
	["wallpaper-bold"] = "rbxassetid://107668850940426",
	["wallpaper-bold-duotone"] = "rbxassetid://82896099970112",
	["wallpaper-broken"] = "rbxassetid://103536197792760",
	["wallpaper-line-duotone"] = "rbxassetid://135815777360985",
	["wallpaper-linear"] = "rbxassetid://109930774528000",
	["wallpaper-outline"] = "rbxassetid://118392290138574",
	["washing-machine-bold"] = "rbxassetid://115544099026586",
	["washing-machine-bold-duotone"] = "rbxassetid://130809900567108",
	["washing-machine-broken"] = "rbxassetid://73543997968653",
	["washing-machine-line-duotone"] = "rbxassetid://117206046707042",
	["washing-machine-linear"] = "rbxassetid://78150115412188",
	["washing-machine-minimalistic-bold"] = "rbxassetid://90822848541801",
	["washing-machine-minimalistic-bold-duotone"] = "rbxassetid://97177178122829",
	["washing-machine-minimalistic-broken"] = "rbxassetid://139094209479393",
	["washing-machine-minimalistic-line-duotone"] = "rbxassetid://88188240387195",
	["washing-machine-minimalistic-linear"] = "rbxassetid://119046501018741",
	["washing-machine-minimalistic-outline"] = "rbxassetid://76249028590851",
	["washing-machine-outline"] = "rbxassetid://81327088181287",
	["watch-round-bold"] = "rbxassetid://131590076446195",
	["watch-round-bold-duotone"] = "rbxassetid://131448958590420",
	["watch-round-broken"] = "rbxassetid://101570606060405",
	["watch-round-line-duotone"] = "rbxassetid://122504908283022",
	["watch-round-linear"] = "rbxassetid://105276191569459",
	["watch-round-outline"] = "rbxassetid://79582033508778",
	["watch-square-bold"] = "rbxassetid://126156237544815",
	["watch-square-bold-duotone"] = "rbxassetid://99562777511121",
	["watch-square-broken"] = "rbxassetid://137340175911465",
	["watch-square-line-duotone"] = "rbxassetid://104368894133060",
	["watch-square-linear"] = "rbxassetid://139996376814440",
	["watch-square-minimalistic-bold"] = "rbxassetid://79171579158341",
	["watch-square-minimalistic-bold-duotone"] = "rbxassetid://97544775690926",
	["watch-square-minimalistic-broken"] = "rbxassetid://94013220542989",
	["watch-square-minimalistic-charge-bold"] = "rbxassetid://71144410008870",
	["watch-square-minimalistic-charge-bold-duotone"] = "rbxassetid://95452548739506",
	["watch-square-minimalistic-charge-broken"] = "rbxassetid://99982630771593",
	["watch-square-minimalistic-charge-line-duotone"] = "rbxassetid://136719054806470",
	["watch-square-minimalistic-charge-linear"] = "rbxassetid://107920757128103",
	["watch-square-minimalistic-charge-outline"] = "rbxassetid://127643415225680",
	["watch-square-minimalistic-line-duotone"] = "rbxassetid://136273950489429",
	["watch-square-minimalistic-linear"] = "rbxassetid://109425291934865",
	["watch-square-minimalistic-outline"] = "rbxassetid://91154034313802",
	["watch-square-outline"] = "rbxassetid://72872074597412",
	["water-bold"] = "rbxassetid://73765249018538",
	["water-bold-duotone"] = "rbxassetid://100278754310756",
	["water-broken"] = "rbxassetid://88153082122673",
	["water-line-duotone"] = "rbxassetid://137477258501986",
	["water-linear"] = "rbxassetid://86780670302331",
	["water-outline"] = "rbxassetid://128425206745627",
	["water-sun-bold"] = "rbxassetid://137004236197451",
	["water-sun-bold-duotone"] = "rbxassetid://83938528363943",
	["water-sun-broken"] = "rbxassetid://70398785201185",
	["water-sun-line-duotone"] = "rbxassetid://85534146019511",
	["water-sun-linear"] = "rbxassetid://89449584765437",
	["water-sun-outline"] = "rbxassetid://140247398803451",
	["waterdrop-bold"] = "rbxassetid://120397138191166",
	["waterdrop-bold-duotone"] = "rbxassetid://110370559472118",
	["waterdrop-broken"] = "rbxassetid://121737330075702",
	["waterdrop-line-duotone"] = "rbxassetid://79600705095982",
	["waterdrop-linear"] = "rbxassetid://129423854795584",
	["waterdrop-outline"] = "rbxassetid://129870051714432",
	["waterdrops-bold"] = "rbxassetid://111309368016355",
	["waterdrops-bold-duotone"] = "rbxassetid://122046639761021",
	["waterdrops-broken"] = "rbxassetid://84571304737012",
	["waterdrops-line-duotone"] = "rbxassetid://109963629220116",
	["waterdrops-linear"] = "rbxassetid://136908540877871",
	["waterdrops-outline"] = "rbxassetid://106909732485711",
	["weigher-bold"] = "rbxassetid://86709006687497",
	["weigher-bold-duotone"] = "rbxassetid://119681202166152",
	["weigher-broken"] = "rbxassetid://93263663025984",
	["weigher-line-duotone"] = "rbxassetid://111255964741263",
	["weigher-linear"] = "rbxassetid://92371104574941",
	["weigher-outline"] = "rbxassetid://140231085650991",
	["wheel-angle-bold"] = "rbxassetid://79409056509386",
	["wheel-angle-linear"] = "rbxassetid://75490543515618",
	["wheel-bold"] = "rbxassetid://82520002278171",
	["wheel-linear"] = "rbxassetid://91063586222698",
	["whisk-bold"] = "rbxassetid://127929087299925",
	["whisk-bold-duotone"] = "rbxassetid://99460566460311",
	["whisk-broken"] = "rbxassetid://120466034005461",
	["whisk-line-duotone"] = "rbxassetid://84073472972588",
	["whisk-linear"] = "rbxassetid://122370751029796",
	["whisk-outline"] = "rbxassetid://131399130704207",
	["wi-fi-router-bold"] = "rbxassetid://71817970702020",
	["wi-fi-router-bold-duotone"] = "rbxassetid://103521899336661",
	["wi-fi-router-broken"] = "rbxassetid://101196414616406",
	["wi-fi-router-line-duotone"] = "rbxassetid://117148369145528",
	["wi-fi-router-linear"] = "rbxassetid://78786944930000",
	["wi-fi-router-minimalistic-bold"] = "rbxassetid://140564253402469",
	["wi-fi-router-minimalistic-bold-duotone"] = "rbxassetid://136648600778594",
	["wi-fi-router-minimalistic-broken"] = "rbxassetid://91077467264153",
	["wi-fi-router-minimalistic-line-duotone"] = "rbxassetid://72399442191300",
	["wi-fi-router-minimalistic-linear"] = "rbxassetid://90538940055131",
	["wi-fi-router-minimalistic-outline"] = "rbxassetid://107849276247985",
	["wi-fi-router-outline"] = "rbxassetid://86333264884584",
	["wi-fi-router-round-bold"] = "rbxassetid://115295340179143",
	["wi-fi-router-round-bold-duotone"] = "rbxassetid://132276822613820",
	["wi-fi-router-round-broken"] = "rbxassetid://130863259391780",
	["wi-fi-router-round-line-duotone"] = "rbxassetid://99034268077164",
	["wi-fi-router-round-linear"] = "rbxassetid://72852413170944",
	["wi-fi-router-round-outline"] = "rbxassetid://104291556074611",
	["widget-2-bold"] = "rbxassetid://89625301483410",
	["widget-2-bold-duotone"] = "rbxassetid://108894827515056",
	["widget-2-broken"] = "rbxassetid://92112932142766",
	["widget-2-line-duotone"] = "rbxassetid://75508971203857",
	["widget-2-linear"] = "rbxassetid://78455934668293",
	["widget-2-outline"] = "rbxassetid://126918335144929",
	["widget-3-bold"] = "rbxassetid://82229378234667",
	["widget-3-bold-duotone"] = "rbxassetid://71883883334500",
	["widget-3-broken"] = "rbxassetid://108342700181302",
	["widget-3-line-duotone"] = "rbxassetid://113551445207324",
	["widget-3-linear"] = "rbxassetid://98236315646125",
	["widget-3-outline"] = "rbxassetid://123740444392075",
	["widget-4-bold"] = "rbxassetid://88900781944791",
	["widget-4-bold-duotone"] = "rbxassetid://75627422856809",
	["widget-4-broken"] = "rbxassetid://127462032165674",
	["widget-4-line-duotone"] = "rbxassetid://100254533828912",
	["widget-4-linear"] = "rbxassetid://118702908660610",
	["widget-4-outline"] = "rbxassetid://84287595051384",
	["widget-5-bold"] = "rbxassetid://136051733282290",
	["widget-5-bold-duotone"] = "rbxassetid://102594598461859",
	["widget-5-broken"] = "rbxassetid://117940898811065",
	["widget-5-line-duotone"] = "rbxassetid://106361967518185",
	["widget-5-linear"] = "rbxassetid://103737688891265",
	["widget-5-outline"] = "rbxassetid://84610193092659",
	["widget-6-bold"] = "rbxassetid://118797841936173",
	["widget-6-bold-duotone"] = "rbxassetid://82395140422258",
	["widget-6-broken"] = "rbxassetid://121210629871914",
	["widget-6-line-duotone"] = "rbxassetid://102587206488038",
	["widget-6-linear"] = "rbxassetid://101137762802528",
	["widget-6-outline"] = "rbxassetid://125818162558098",
	["widget-add-bold"] = "rbxassetid://91034149066074",
	["widget-add-bold-duotone"] = "rbxassetid://132674517283884",
	["widget-add-broken"] = "rbxassetid://79266297312712",
	["widget-add-line-duotone"] = "rbxassetid://81878804183723",
	["widget-add-linear"] = "rbxassetid://90109580358012",
	["widget-add-outline"] = "rbxassetid://96931304201786",
	["widget-bold"] = "rbxassetid://124133264580702",
	["widget-bold-duotone"] = "rbxassetid://113313863011353",
	["widget-broken"] = "rbxassetid://111687579139296",
	["widget-line-duotone"] = "rbxassetid://78407622892607",
	["widget-linear"] = "rbxassetid://120306885837046",
	["widget-outline"] = "rbxassetid://128713196305729",
	["win-rar-bold"] = "rbxassetid://72764770869567",
	["win-rar-bold-duotone"] = "rbxassetid://81898149028230",
	["win-rar-broken"] = "rbxassetid://81602672801690",
	["win-rar-line-duotone"] = "rbxassetid://95562921004604",
	["win-rar-linear"] = "rbxassetid://119534197171795",
	["win-rar-outline"] = "rbxassetid://135460600962838",
	["wind-bold"] = "rbxassetid://126825186378963",
	["wind-bold-duotone"] = "rbxassetid://123124595712218",
	["wind-broken"] = "rbxassetid://105192385007483",
	["wind-line-duotone"] = "rbxassetid://95832327687016",
	["wind-linear"] = "rbxassetid://140723089514831",
	["wind-outline"] = "rbxassetid://73826871108702",
	["window-frame-bold"] = "rbxassetid://87953247223226",
	["window-frame-bold-duotone"] = "rbxassetid://136656182583503",
	["window-frame-broken"] = "rbxassetid://132371969485027",
	["window-frame-line-duotone"] = "rbxassetid://116684756413333",
	["window-frame-linear"] = "rbxassetid://109735166346538",
	["window-frame-outline"] = "rbxassetid://136409134084718",
	["wineglass-bold"] = "rbxassetid://100205828816519",
	["wineglass-bold-duotone"] = "rbxassetid://111106417656015",
	["wineglass-broken"] = "rbxassetid://131411402458272",
	["wineglass-line-duotone"] = "rbxassetid://79296850463469",
	["wineglass-linear"] = "rbxassetid://75320883866546",
	["wineglass-outline"] = "rbxassetid://83956416894234",
	["wineglass-triangle-bold"] = "rbxassetid://128665733855452",
	["wineglass-triangle-bold-duotone"] = "rbxassetid://107633780840209",
	["wineglass-triangle-broken"] = "rbxassetid://121111578192602",
	["wineglass-triangle-line-duotone"] = "rbxassetid://93791699407529",
	["wineglass-triangle-linear"] = "rbxassetid://111101262329261",
	["wineglass-triangle-outline"] = "rbxassetid://97306205416954",
	["wireless-charge-bold"] = "rbxassetid://75123495054514",
	["wireless-charge-bold-duotone"] = "rbxassetid://76365820491839",
	["wireless-charge-broken"] = "rbxassetid://88111743452879",
	["wireless-charge-line-duotone"] = "rbxassetid://130738036143727",
	["wireless-charge-linear"] = "rbxassetid://121399981264689",
	["wireless-charge-outline"] = "rbxassetid://126352549007419",
	["women-bold"] = "rbxassetid://88280644952325",
	["women-bold-duotone"] = "rbxassetid://91012014748221",
	["women-broken"] = "rbxassetid://96290888112202",
	["women-line-duotone"] = "rbxassetid://86273512645042",
	["women-linear"] = "rbxassetid://122710671576038",
	["women-outline"] = "rbxassetid://125358279731572",
	["xxx-bold"] = "rbxassetid://123101921891699",
	["xxx-bold-duotone"] = "rbxassetid://119177527019966",
	["xxx-broken"] = "rbxassetid://136362261118048",
	["xxx-line-duotone"] = "rbxassetid://87600524186909",
	["xxx-linear"] = "rbxassetid://109899540005724",
	["xxx-outline"] = "rbxassetid://75110190902317",
	["zip-file-bold"] = "rbxassetid://99550940262109",
	["zip-file-bold-duotone"] = "rbxassetid://113057201956711",
	["zip-file-broken"] = "rbxassetid://99066569879211",
	["zip-file-line-duotone"] = "rbxassetid://130242676531637",
	["zip-file-linear"] = "rbxassetid://102428358345128",
	["zip-file-outline"] = "rbxassetid://134842241804608",
	activity = "rbxassetid://94212016861936",
	bell = "rbxassetid://97392696311902",
	cat = "rbxassetid://124252153404931",
	check = "rbxassetid://93898873302694",
	["check-check"] = "rbxassetid://95183312173858",
	command = "rbxassetid://93648221906330",
	crown = "rbxassetid://127843403295538",
	eye = "rbxassetid://93071139016241",
	flame = "rbxassetid://98218034436456",
	["flower-2"] = "rbxassetid://72934574245145",
	gem = "rbxassetid://112904952151156",
	ghost = "rbxassetid://113822048130017",
	gift = "rbxassetid://109855212076373",
	gravity_ghost = "rbxassetid://106544313918701",
	["gravity_heart-fill"] = "rbxassetid://113631886629502",
	gravity_moon = "rbxassetid://133378404835359",
	gravity_skull = "rbxassetid://83420758450923",
	["gravity_sparkles-fill"] = "rbxassetid://78549168418570",
	["gravity_star-fill"] = "rbxassetid://112908772848069",
	heart = "rbxassetid://116559368303288",
	house = "rbxassetid://98755624629571",
	info = "rbxassetid://124560466474914",
	key = "rbxassetid://96510194465420",
	lock = "rbxassetid://134724289526879",
	minus = "rbxassetid://118026365011536",
	moon = "rbxassetid://83380517901735",
	["moon-star"] = "rbxassetid://82782200506348",
	["paw-print"] = "rbxassetid://112218825427601",
	plus = "rbxassetid://111774323017047",
	rocket = "rbxassetid://87412317685854",
	search = "rbxassetid://121018724060431",
	settings = "rbxassetid://81515674479977",
	shield = "rbxassetid://84211715226276",
	skull = "rbxassetid://137726256442333",
	["solar_cat-bold-duotone"] = "rbxassetid://128970018868376",
	["solar_heart-bold-duotone"] = "rbxassetid://104108932969149",
	["solar_moon-bold-duotone"] = "rbxassetid://76156653465845",
	["solar_paw-bold-duotone"] = "rbxassetid://117621402193977",
	["solar_star-bold-duotone"] = "rbxassetid://137790055478286",
	sparkles = "rbxassetid://138635884129147",
	sun = "rbxassetid://110150589884127",
	sword = "rbxassetid://124448418211665",
	trophy = "rbxassetid://131545003268773",
	user = "rbxassetid://77763836046064",
	users = "rbxassetid://115398113982385",
	x = "rbxassetid://110786993356448",
	zap = "rbxassetid://130551565616516",
	home = "rbxassetid://113192541185690",
	pin = "rbxassetid://114557087159852",
	dog = "rbxassetid://115795977829142",
	bone = "rbxassetid://135319165893364",
	server = "rbxassetid://131961222447531",
	palette = "rbxassetid://77900128560816",
	list = "rbxassetid://131244263198330",
	gamepad = "rbxassetid://129263101178298",
}
luv86.IconAliases = {
	home = "home-2-linear",
	pin = "map-point-linear",
	dog = "paw-linear",
	shield = "shield-linear",
	bone = "bone-linear",
	eye = "eye-linear",
	user = "user-linear",
	server = "server-linear",
	palette = "palette-linear",
	settings = "settings-linear",
	list = "map-linear",
	gamepad = "bolt-linear",
}
function luv86:GetIcon(name)
	if type(name) ~= "string" then return nil end
	local direct = self.Icons[name]
	if direct then return direct end
	local alias = self.IconAliases[name]
	if alias then return self.Icons[alias] end
	return nil
end

function luv86:ListIcons(filter)
	local out = {}
	for key in pairs(self.Icons) do
		if not filter or string.find(string.lower(key), string.lower(filter), 1, true) then
			table.insert(out, key)
		end
	end
	table.sort(out)
	return out
end

-- 让原有 IconLibrary 查表也覆盖全部新增图标；显式键优先于别名
setmetatable(luv86.IconLibrary, {
	__index = function(_, key)
		return luv86:GetIcon(key)
	end,
})
-- ===== 扩展图标库结束 =====

-- ===== 示例桥接 API（替代原文件头部全局段） =====
luv86.SetAccent = luvcatttSetAccent
luv86.GetAccent = function() return luvcatttAccent end
luv86.Pair = luvcatttPair
luv86.SetLang = luvcatttSetLang
luv86.GetLang = function() return luvcatttLang end
-- ===== 桥接 API 结束 =====
return luv86
