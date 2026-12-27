--[[
	LuvUI — luvcattt UI Library v0.6.2 (standalone module)

	用法（执行器里）:
		local LuvUI = loadstring(readfile("luvcattt-ui.luau"))()

		local Win = LuvUI:CreateWindow({
			Title = "我的面板",
			Size = Vector2.new(1180, 720),
			Scale = 0.9,
			ToggleKey = Enum.KeyCode.RightShift,
		})
		local Tab = Win:AddTab({ Name = "主页", Icon = LuvUI.IconLibrary.house })
		local Sec = Tab:AddSection("常规")

		Sec:AddToggle({ Text = "开关", Flag = "myToggle", Default = true, Callback = function(v) end })
		Sec:AddElements({
			{ Type = "Button", Text = "点我", Callback = function() end },
			{ Type = "Slider", Text = "数值", Min = 0, Max = 100, Default = 50 },
		})
]]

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
	if luv24 and typeof(luv25) == "EnumItem" then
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
	if luv28 and typeof(luv29) == "Vector2" then
		return luv29.Y, (typeof(luv30) == "Vector2" and luv30.Y or 0)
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
		if typeof(syn) == "table" and typeof(syn.request) == "function" then
			local luv118 = syn.request({ Url = luv115, Method = "GET" })
			if luv118 and type(luv118.Body) == "string" and #luv118.Body > 0 then
				return luv118.Body
			end
		end
		if typeof(request) == "function" then
			local luv119 = request({ Url = luv115, Method = "GET" })
			if luv119 and type(luv119.Body) == "string" and #luv119.Body > 0 then
				return luv119.Body
			end
		end
		if typeof(http_request) == "function" then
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
	local luv197: UDim = if typeof(luv194) == "UDim" then luv194 else UDim.new(0, luv194 :: number)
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
	return luv223 and typeof(luv224) == "Vector2" and luv224.Magnitude > 0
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
	if typeof(luv271) ~= "Font" then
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
local luv313 = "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"
local luv314 = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAACh0lEQVR42u1bSZKFIAw1lkfA+x9Q7pBetHZRdIAMDA5k6xdeHpnxL8uUKVOmfFhg1MaIiH8gAIbhWDspe9zVAtZeynNJ6E1WcwIAYOcqJyXrUTGAUMqFMSB8HpL2uiAYEeGWZfEpi3ltFqBMvLfiXbNASdlRyg89cfyVI6wHHmEBJ+hDqnziHWdNg1I8Mw1aCdD4a0xCwiXUadASQ1aGiSHHr0umCAB7BPRKf56jPLV+bj9ubNkkjUuNpgUA9gC4r50JpEF1lS6e2kCigDYN5n6Xw2YiAE4pRW9FFHeltThrnhaFDMw2C6AWrRCtncHUD2quIHXTVbGpD31Xa3q1/Vwbn8BSsycU9xyflkyEEPGgTD1upDTBdLMEngt4DOwCXHmggqUTp1JlCcdWo8CI+/kLcItZX27NGC8nRkGtE0pF5MxpIfd5y5kBWJVOASoRkSKA8V7VyZGaAO7mlgyRM3eprw+fCEmIkMYOS9DtOhLjkND7kmTISOxOMgmokQVqxoDeZXWzNNg6C9wmCKbycqs64LZpsHT1ZawEyZK7eSEkNa0AtJe4RqHgwZal8FbD31sGrujUnaTR4hwgGM3831TnAlzaWPqFyLm34/YJXGvRZgGMujQXzAYOzsZKAuKOs/1ApOU4ypoeY9fQ4FglilOnZgxI3kjEnsNYhQBqUWoCpDBDLyGhsKbXErFKTU/So3N/p7ltlmIzEaBdnAJPfCKj7i9qYAWLMsIiKTc7NBU6ll6gSzdYKl/jm2Nlt3l0I0AbrYtFiZGER0nuG6FXfigpdYtXj8QsafDRFpCYGfiRlgCjTL7X1dctCKD8neorRsSFmQYHp0H8chq8xX+GpkyZMmXKl+UH1N+hw724KKsAAAAASUVORK5CYII="
local luv315: {[string]: string?} = {}
local function luv316(luv317: string, luv318: string): string?
	if luv315[luv317] then
		return luv315[luv317]
	end
	if typeof(writefile) ~= "function" or typeof(getcustomasset) ~= "function" then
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
		if typeof(gethui) == "function" then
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
		if typeof(writefile) ~= "function" or typeof(getcustomasset) ~= "function" then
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
		if typeof(writefile) ~= "function" or typeof(getcustomasset) ~= "function" then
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
		if typeof(gethui) == "function" then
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
		if typeof(luv1089) == "Color3" then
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
				if luv1371 ~= "" and typeof(setclipboard) == "function" then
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
			if typeof(setclipboard) == "function" then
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

-- ===== 对外接口 =====
	luv86.Pair = luvcatttPair
	luv86.SetLang = luvcatttSetLang
	luv86.GetLang = function(): string
		return luvcatttLang
	end

	local luv86ElementMethods = {
		Label = "AddLabel",
		Button = "AddButton",
		Toggle = "AddToggle",
		Slider = "AddSlider",
		Dropdown = "AddDropdown",
		Colorpicker = "AddColorpicker",
		ColorPicker = "AddColorpicker",
		Textbox = "AddTextbox",
		TextBox = "AddTextbox",
		Keybind = "AddKeybind",
		KeyBind = "AddKeybind",
		PlayerList = "AddPlayerList",
	}

	function luv434:AddElements(luvElementList: {any}?)
		local luvMade = {}
		for luvIdx, luvSpec in ipairs(luvElementList or {}) do
			local luvKind = type(luvSpec) == "table" and (luvSpec.Type or luvSpec.type) or nil
			local luvMethod = luvKind and luv86ElementMethods[luvKind] or nil
			if not luvMethod then
				warn("[LuvUI] AddElements: unknown element type at #" .. tostring(luvIdx) .. " (" .. tostring(luvKind) .. ")")
			else
				local luvOpts = {}
				for luvK, luvV in pairs(luvSpec) do
					if luvK ~= "Type" and luvK ~= "type" then
						luvOpts[luvK] = luvV
					end
				end
				luvMade[#luvMade + 1] = self[luvMethod](self, luvOpts)
			end
		end
		return luvMade
	end

	function luv434:Add(luvElementList: {any}?)
		return self:AddElements(luvElementList)
	end

return luv86

end)()
return luv2
