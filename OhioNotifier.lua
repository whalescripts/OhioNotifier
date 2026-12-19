local function GetByIndex(tbl, idx, fallback)
    for i, v in ipairs(tbl) do
        if i == idx then return v end
    end
    return fallback
end

local DefaultConfig = {
    Title = "Ohio Notifier",
    Version = "v3.1 Winter",
    Discord = "dsc.gg/ohionotifier",
    DeveloperList = { "PeakLightNG", "DanioS555555fan" },
    FirebaseUrl = "https://firebaseio.com",
    FilterFile = "ohionotifierfilters.json",
    SettingsFile = "ohionotifiersettings.json",
    JoinSignalFile = "ohiojointarget.txt",
    CustomSoundFiles = { "ohioalert.mp3", "ohioalert.ogg", "ohioalert.wav" },
    FallbackSoundId = "rbxassetid://4590657391",
    MaxRows = 50,
    PollRate = 0.4,
    MaxEntryAge = 120,
    ToggleKey = Enum.KeyCode.RightShift
}

local PackedSecrets = "Los 25|Conetto Morsetto|La Grande Combinasion|Noobini Bros|Futbolini Skatini|Tacorillo Crocodillo|Pogo Pogo Penguin|Mariachi Corazoni|Swag Soda|Noo my Heart|Spooky Kart|Noo my Gold|Los 67|Bacuru and Egguru|Chimnino|Gattino Hydrantino|Money Money Cat|Chicleteira Noelteira|Nuclearo Dinossauro|Los Combinasionas|Bananito|Coco and Mallo|Chicleteira Surfeiteira|Baskito|Los Sweethearts|Tacorita Bicicleta|Motorino Bumbino|Camera Ramena|Spinny Hammy|Las Sis|Chicleteira Cupideira|DJ Panda|Girafini Raftini|Deputy Leopard|Los Planitos|Snailo Clovero|Chicleteira Champeona|Peschito Machito|Los Hotspotsitos|Los Spooky Combinasionas|Los Jolly Combinasionas|Frullato Framingo|Cigno Fulgoro|Churrito Bunnito|Money Money Puggy|Qamar Camelamp|Capitano Gullini|Celularcini Viciosini|Bat-in-the-Box|Los Fruits|Los Candies|La Extinct Grande|Balloon Baboon|Los Bros|La Spooky Grande|Fang Fang Draculang|Chillin Chili|Chipso and Queso|Money Money Reindeer|Mieteteira Bicicleteira|Tuff Toucan|Tacoturbo Tacorito|Oni Oni Panda|Ranito Pepito|Tralaledon|Globa Steppa|Gobblino Uniciclino|Noodle Noodle Poodle|Los Puggies|W or L|Los Cupids|La Jolly Grande|Los Mariachis|Sand Sand Sand|Esok Sekolah|Los Primos|Puffino Builderino|Pum Pum Pum|Eviledon|Tang Tang Krampulang|Honey Honey Bear|Bufalino Boomberino|Los Tacoritas|Lovin Rose|Fragola La La La|Esok Goala|Noo my Examen|Noo my Resume|Abyssaloco|Coco and Mango|Tang Tang Keletang|La Taco Combinasion|Dug dug dug|Ketupat Kepat|Tictac Sahur|Boo Boo Rocket|La Romantic Grande|La Lucky Grande|Orcaledon|Swaggy Bros|Jacko Jakat|Tosto Dino|Los Tangcitos|Gym Bros|Ketchuru and Musturu|Rico Dinero|Jolly Jolly Sahur|Gold Gold Gold|Lavadorito Spinito|Orbi Mochi|Money Money Bros|Scorpino Coasterino|Nachorilla|Chicli Chicla|Nacho Spyder|La Anniversary Grande|Rosetti Tualetti|Garama and Madundung|Pretzo Robo|La Easter Grande|Steakini Fattini|Caylusaurus|Hopilikalika Hopilikalako|Los Tictacs|Cloverat Clapat|La Summer Grande|Spaghetti Tualetti|Spinny Bros|Grabatron|Pop Pop Petalini|Spooky Spooky Sahur|Tang Bros|Quackini Snackini|Queen Bee|Ventoliero Pavonero|Guest 666|Festive 67|Panda Popanda|Gorillo Subwoofero|Examen Bros|Rubrikiko|Los Spaghettis|Sammyni Fattini|Capitano Americano|Rubiko and Kubiko|Candini Fluffini|La Ginger Sekolah|Los Chillis|Los Hackers|Ginger Gerat|La Craft Machine|X-Mas Spirit|Bird Bros|Cangurato Gelato|Cobra Gelato|Spooky and Pumpky|Boppin Bunny|Tirilikalika Tirilikalako|Nacho Bros|Lavamanta|S'more Serat|Gold and Diamond|Scorpi Inferni|Yetimatic|Sammyni Truckini|Duggy Bros|La Food Combinasion|Flying Dutchman|Tic Bros|Los Admins|La Fuse Machine|La Secret Combinasion|Sammyni Spookyni|La Casa Boo|Fragrama and Chocrama|Cash or Card|Bearito Cabinito|Papafrito|Spooketti Tualetti|Los Sekolahs|Scorpi Bros|Sammyni Cakini|Foxini Lanternini|Popcuru and Fizzuru|Fishino Clownino|Lionello Casarello|Pancake and Syrup|Ball Bros|Reinito Sleighito|Fortunu and Cashuru|Los Amigos|Pizza and Ranch|Burguro and Fryuro|Scarino Crowino|Cooki and Milki|Ketupat Bros|Machine Bros|Los Secret Combinasionas|Antonio|Capitano Moby|La Breakfast Combinasion|Rosey and Teddy|Bunny and Eggy|Bumbatron|Venuspino|Jelly Moby|Cerberus|Celestial Pegasus|Puppetmaster|Sammyni Bros|Medusini and Demonini|Hydra Bunny|Elefanto Frigo|Cola Cat|Kalika Bros|Jolly Moby|La Supreme Combinasion|Digi Narwhal|Kraken|Cabin Bros|Arcadragon|Orchidox|Hydra Serpent|Love Love Bear|Moby Bros|Scary Bros|Kitsune|Dragon Cannelloni|Arca Bros|Draculino|Signore Carapace|Hydra Dragon Cannelloni|Polaroidini|Dragon Skeletonini|Dragon Gingerini|Plant Bros|Dragon Aquanini|Griffin|Los Dragons|Phoenix|Krampus"

local AllowedSecretsList = {}
local AllowedLookup = {}
for item in string.gmatch(PackedSecrets, "([^|]+)") do
    table.insert(AllowedSecretsList, item)
    AllowedLookup[string.lower(item)] = item
end

local MutationStyles = {
    { key = "rainbow", tag = "RAINBOW", color = Color3.fromRGB(244, 114, 182), isRainbow = true },
    { key = "diamond", tag = "DIAMOND", color = Color3.fromRGB(56, 189, 248) },
    { key = "gold", tag = "GOLD", color = Color3.fromRGB(250, 204, 21) },
    { key = "bloodrot", tag = "BLOOD", color = Color3.fromRGB(248, 113, 113) },
    { key = "lava", tag = "LAVA", color = Color3.fromRGB(251, 146, 60) },
    { key = "galaxy", tag = "GALAXY", color = Color3.fromRGB(168, 85, 247) },
    { key = "yin yang", tag = "YIN YANG", color = Color3.fromRGB(226, 232, 240) },
    { key = "radioactive", tag = "RAD", color = Color3.fromRGB(74, 222, 128) },
    { key = "spooky", tag = "SPOOKY", color = Color3.fromRGB(192, 132, 252) },
    { key = "extinct", tag = "EXTINCT", color = Color3.fromRGB(248, 113, 113) },
    { key = "festive", tag = "FESTIVE", color = Color3.fromRGB(52, 211, 153) },
    { key = "jolly", tag = "JOLLY", color = Color3.fromRGB(251, 113, 133) },
    { key = "candy", tag = "CANDY", color = Color3.fromRGB(244, 114, 182) }
}

local DevLookup = {}
for idx, devName in ipairs(DefaultConfig.DeveloperList) do
    DevLookup[string.lower(devName)] = true
end

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

local function GetGuiParent()
    local ok, parent = pcall(function()
        return (gethui and gethui()) or CoreGui
    end)
    return (ok and parent) or LocalPlayer:WaitForChild("PlayerGui")
end

local OldGui = GetGuiParent():FindFirstChild("OhioNotifierUI")
if OldGui then OldGui:Destroy() end

local function TweenObj(obj, timeSec, props)
    local tw = TweenService:Create(obj, TweenInfo.new(timeSec, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

-- 3D ТИТУЛ DEVELOPER + АУРА + СНЕГ ПОД НОГАМИ
local function AttachDeveloperEffects(player)
    if not DevLookup[string.lower(player.Name)] then return end

    local function OnCharacter(char)
        local head = char:WaitForChild("Head", 5)
        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        if not head or not hrp then return end

        if head:FindFirstChild("OhioDevTag") then head.OhioDevTag:Destroy() end
        if char:FindFirstChild("OhioDevAura") then char.OhioDevAura:Destroy() end
        if hrp:FindFirstChild("OhioDevSnow") then hrp.OhioDevSnow:Destroy() end

        local bb = Instance.new("BillboardGui")
        bb.Name = "OhioDevTag"
        bb.Size = UDim2.new(0, 185, 0, 38)
        bb.StudsOffset = Vector3.new(0, 2.7, 0)
        bb.AlwaysOnTop = true
        bb.Adornee = head
        bb.Parent = head

        local pill = Instance.new("Frame")
        pill.Size = UDim2.new(1, -16, 0, 26)
        pill.Position = UDim2.new(0, 8, 0.5, -13)
        pill.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
        pill.BackgroundTransparency = 0.12
        pill.BorderSizePixel = 0
        pill.Parent = bb
        Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(250, 204, 21)
        stroke.Thickness = 1.6
        stroke.Parent = pill

        local txt = Instance.new("TextLabel")
        txt.Size = UDim2.new(1, 0, 1, 0)
        txt.BackgroundTransparency = 1
        txt.Text = "DEVELOPER"
        txt.Font = Enum.Font.GothamBlack
        txt.TextSize = 13
        txt.TextColor3 = Color3.fromRGB(250, 204, 21)
        txt.Parent = pill

        local grad = Instance.new("UIGradient")
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(250, 204, 21)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(56, 189, 248))
        })
        grad.Parent = txt

        local hl = Instance.new("Highlight")
        hl.Name = "OhioDevAura"
        hl.FillColor = Color3.fromRGB(56, 189, 248)
        hl.FillTransparency = 0.85
        hl.OutlineColor = Color3.fromRGB(250, 204, 21)
        hl.OutlineTransparency = 0.25
        hl.Parent = char

        local emitter = Instance.new("ParticleEmitter")
        emitter.Name = "OhioDevSnow"
        emitter.Texture = "rbxassetid://243098098"
        emitter.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(125, 211, 252))
        emitter.Size = NumberSequence.new(0.28, 0.05)
        emitter.Transparency = NumberSequence.new(0.1, 1)
        emitter.Lifetime = NumberRange.new(1.1, 1.8)
        emitter.Rate = 24
        emitter.Speed = NumberRange.new(1.5, 3.5)
        emitter.SpreadAngle = Vector2.new(180, 180)
        emitter.Acceleration = Vector3.new(0, -4, 0)
        emitter.Parent = hrp

        task.spawn(function()
            local rot = 0
            while bb and bb.Parent do
                rot = (rot + 4) % 360
                grad.Rotation = rot
                task.wait(0.03)
            end
        end)
    end

    if player.Character then task.spawn(OnCharacter, player.Character) end
    player.CharacterAdded:Connect(OnCharacter)
end
for idx, plr in ipairs(Players:GetPlayers()) do AttachDeveloperEffects(plr) end
Players.PlayerAdded:Connect(AttachDeveloperEffects)
local DefaultSnowDensity = { label = "Snow Density: Medium", delay = 0.14, batch = 2 }
local SnowDensitySteps = {
{ label = "Snow Density: Light", delay = 0.25, batch = 1 },
DefaultSnowDensity,
{ label = "Snow Density: Blizzard", delay = 0.07, batch = 4 }
}
local UserSettings = {
FirebaseUrl = DefaultConfig.FirebaseUrl,
SoundEnabled = true,
HideFullServers = false,
AutoJoinEnabled = false,
SnowEnabled = true,
GarlandEnabled = true,
ToastEnabled = true,
SnowDensityIndex = 2,
MinFarmIndex = 1,
ThemeIndex = 1,
MusicFile = "music.mp3",
MusicVolume = 50
}
local DefaultTheme = { name = "Winter Frost", bg = Color3.fromRGB(11, 13, 18), header = Color3.fromRGB(16, 20, 28), row = Color3.fromRGB(19, 23, 32), accent = Color3.fromRGB(56, 189, 248), accentDark = Color3.fromRGB(20, 44, 62), stroke = Color3.fromRGB(42, 54, 74) }
local Themes = {
DefaultTheme,
{ name = "Obsidian Emerald", bg = Color3.fromRGB(12, 13, 16), header = Color3.fromRGB(18, 20, 25), row = Color3.fromRGB(21, 23, 29), accent = Color3.fromRGB(74, 222, 128), accentDark = Color3.fromRGB(24, 48, 36), stroke = Color3.fromRGB(44, 48, 58) },
{ name = "New Year Gold", bg = Color3.fromRGB(15, 14, 13), header = Color3.fromRGB(23, 21, 18), row = Color3.fromRGB(28, 25, 21), accent = Color3.fromRGB(250, 204, 21), accentDark = Color3.fromRGB(54, 45, 18), stroke = Color3.fromRGB(62, 54, 38) }
}
if isfile and isfile(DefaultConfig.SettingsFile) then
local ok, dec = pcall(function() return HttpService:JSONDecode(readfile(DefaultConfig.SettingsFile)) end)
if ok and type(dec) == "table" then
for k, v in pairs(dec) do
if UserSettings[k] ~= nil then UserSettings[k] = v end
end
end
end
local function SaveUserSettings()
if writefile then
pcall(function() writefile(DefaultConfig.SettingsFile, HttpService:JSONEncode(UserSettings)) end)
end
end
local ActiveTheme = GetByIndex(Themes, UserSettings.ThemeIndex, DefaultTheme)
local AlertSound = Instance.new("Sound")
AlertSound.Name = "OhioAlertSound"
AlertSound.Volume = 1.0
AlertSound.Parent = SoundService
local MusicPlayerSound = Instance.new("Sound")
MusicPlayerSound.Name = "OhioCustomMusic"
MusicPlayerSound.Looped = true
MusicPlayerSound.Volume = (UserSettings.MusicVolume or 50) / 100
MusicPlayerSound.Parent = SoundService
local function PlayAlertSound()
if not UserSettings.SoundEnabled then return end
local loader = getcustomasset or getsynasset
local found = false
if loader and isfile then
for idx, fn in ipairs(DefaultConfig.CustomSoundFiles) do
if isfile(fn) then
local ok, uri = pcall(function() return loader(fn) end)
if ok and uri and uri ~= "" then
AlertSound.SoundId = uri
found = true
break
end
end
end
end
if not found then AlertSound.SoundId = DefaultConfig.FallbackSoundId end
pcall(function() AlertSound:Stop() AlertSound:Play() end)
end
local function PlayCustomTrack(fileName)
local cleanName = string.match(tostring(fileName or ""), "^%s*(.-)%s*$")
if cleanName == "" then return false, "Empty name" end
if string.find(cleanName, "^rbxassetid://") or tonumber(cleanName) then
local idStr = string.find(cleanName, "^rbxassetid://") and cleanName or ("rbxassetid://" .. cleanName)
MusicPlayerSound.SoundId = idStr
MusicPlayerSound.Volume = UserSettings.MusicVolume / 100
MusicPlayerSound:Play()
return true, "Playing ID"
end
local loader = getcustomasset or getsynasset
if not (loader and isfile) then return false, "No getcustomasset" end
local candidates = { cleanName, cleanName .. ".mp3", cleanName .. ".ogg", cleanName .. ".wav" }
for idx, path in ipairs(candidates) do
if isfile(path) then
local ok, uri = pcall(function() return loader(path) end)
if ok and uri and uri ~= "" then
MusicPlayerSound.SoundId = uri
MusicPlayerSound.Volume = UserSettings.MusicVolume / 100
MusicPlayerSound:Play()
return true, "Playing: " .. path
end
end
end
return false, "File not in workspace"
end
local function ParseFarmNumeric(farmStr)
local clean = string.gsub(tostring(farmStr or ""), ",", "")
local numStr, suffix = string.match(clean, "%$?%s*([%d%.]+)%s*([KMBTkmbt]?)")
local num = tonumber(numStr) or 0
local s = string.upper(suffix or "")
if s == "K" then return num * 1e3
elseif s == "M" then return num * 1e6
elseif s == "B" then return num * 1e9
elseif s == "T" then return num * 1e12 end
return num
end
local function MatchAllowedSecret(rawName)
local cleaned = string.match(tostring(rawName or ""), "^%s*(.-)%s*$")
local lower = string.lower(cleaned)
local detectedMutation = nil
if AllowedLookup[lower] then return AllowedLookup[lower], nil end
for pass = 1, 2 do
local stripped = false
for idx, mut in ipairs(MutationStyles) do
local p = mut.key
if string.sub(lower, 1, #p + 1) == (p .. " ") then
if not detectedMutation then detectedMutation = mut end
cleaned = string.match(string.sub(cleaned, #p + 2), "^%s*(.-)%s*$")
lower = string.lower(cleaned)
stripped = true
if AllowedLookup[lower] then return AllowedLookup[lower], detectedMutation end
break
end
end
if not stripped then break end
end
return nil, nil
end
local IsJoiningNow = false
local function TriggerBridgeJoin(targetPlaceId, targetJobId)
if IsJoiningNow then return end
IsJoiningNow = true
local deepLink = "roblox://placeId=" .. tostring(targetPlaceId) .. "&gameInstanceId=" .. tostring(targetJobId)
if setclipboard then pcall(function() setclipboard(deepLink) end) end
if writefile then pcall(function() writefile(DefaultConfig.JoinSignalFile, deepLink) end) end
task.delay(0.35, function() pcall(function() game:Shutdown() end) end)
end
local EnabledFilters = {}
for idx, name in ipairs(AllowedSecretsList) do EnabledFilters[name] = true end
if isfile and isfile(DefaultConfig.FilterFile) then
local ok, dec = pcall(function() return HttpService:JSONDecode(readfile(DefaultConfig.FilterFile)) end)
if ok and type(dec) == "table" then
for idx, name in ipairs(AllowedSecretsList) do
if dec[name] ~= nil then EnabledFilters[name] = dec[name] end
end
end
end
local function SaveFilters()
if writefile then pcall(function() writefile(DefaultConfig.FilterFile, HttpService:JSONEncode(EnabledFilters)) end) end
end
local DefaultMinStep = { label = "Min: All", val = 0 }
local MinFarmSteps = {
DefaultMinStep,
{ label = "Min: $25M+", val = 25e6 },
{ label = "Min: $50M+", val = 50e6 },
{ label = "Min: $100M+", val = 100e6 },
{ label = "Min: $200M+", val = 200e6 }
}
local SeenIds, ActiveRows, RecentTimestamps, ActiveScouts = {}, {}, {}, {}
local TotalFound = 0
local IsMinimized = false
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OhioNotifierUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GetGuiParent()
-- ВСПЛЫВАЮЩИЙ TOAST В УГЛУ ЭКРАНА
local ToastContainer = Instance.new("Frame")
ToastContainer.Size = UDim2.new(0, 310, 0, 74)
ToastContainer.Position = UDim2.new(1, 20, 1, -94)
ToastContainer.BackgroundColor3 = Color3.fromRGB(16, 20, 28)
ToastContainer.BorderSizePixel = 0
ToastContainer.ZIndex = 40
ToastContainer.Visible = false
ToastContainer.Parent = ScreenGui
Instance.new("UICorner", ToastContainer).CornerRadius = UDim.new(0, 10)
local ToastStroke = Instance.new("UIStroke")
ToastStroke.Color = ActiveTheme.accent
ToastStroke.Thickness = 1.4
ToastStroke.Parent = ToastContainer
local ToastTitle = Instance.new("TextLabel")
ToastTitle.Size = UDim2.new(1, -110, 0, 22)
ToastTitle.Position = UDim2.new(0, 14, 0, 10)
ToastTitle.BackgroundTransparency = 1
ToastTitle.Text = "Secret Found!"
ToastTitle.Font = Enum.Font.GothamBold
ToastTitle.TextSize = 13
ToastTitle.TextColor3 = Color3.fromRGB(244, 246, 250)
ToastTitle.TextTruncate = Enum.TextTruncate.AtEnd
ToastTitle.TextXAlignment = Enum.TextXAlignment.Left
ToastTitle.ZIndex = 41
ToastTitle.Parent = ToastContainer
local ToastSub = Instance.new("TextLabel")
ToastSub.Size = UDim2.new(1, -110, 0, 20)
ToastSub.Position = UDim2.new(0, 14, 0, 36)
ToastSub.BackgroundTransparency = 1
ToastSub.Text = "$0/s | @Unknown"
ToastSub.Font = Enum.Font.GothamMedium
ToastSub.TextSize = 12
ToastSub.TextColor3 = Color3.fromRGB(74, 222, 128)
ToastSub.TextTruncate = Enum.TextTruncate.AtEnd
ToastSub.TextXAlignment = Enum.TextXAlignment.Left
ToastSub.ZIndex = 41
ToastSub.Parent = ToastContainer
local ToastJoinBtn = Instance.new("TextButton")
ToastJoinBtn.Size = UDim2.new(0, 82, 0, 36)
ToastJoinBtn.Position = UDim2.new(1, -94, 0.5, -18)
ToastJoinBtn.BackgroundColor3 = ActiveTheme.accent
ToastJoinBtn.Text = "Join"
ToastJoinBtn.Font = Enum.Font.GothamBold
ToastJoinBtn.TextSize = 13
ToastJoinBtn.TextColor3 = Color3.fromRGB(10, 16, 24)
ToastJoinBtn.ZIndex = 41
ToastJoinBtn.Parent = ToastContainer
Instance.new("UICorner", ToastJoinBtn).CornerRadius = UDim.new(0, 8)
local ToastTargetPlace, ToastTargetJob = game.PlaceId, ""
ToastJoinBtn.MouseButton1Click:Connect(function()
if ToastTargetJob ~= "" then TriggerBridgeJoin(ToastTargetPlace, ToastTargetJob) end
end)
local function ShowToastNotification(nameText, farmText, ownerText, pId, jId)
if not UserSettings.ToastEnabled then return end
ToastTitle.Text = nameText
ToastSub.Text = string.format("%s | @%s", farmText, ownerText)
ToastTargetPlace, ToastTargetJob = pId, jId
ToastContainer.Visible = true
ToastContainer.Position = UDim2.new(1, 20, 1, -94)
TweenObj(ToastContainer, 0.3, { Position = UDim2.new(1, -326, 1, -94) })
task.delay(5.5, function()
if ToastContainer and ToastContainer.Visible then
local tw = TweenObj(ToastContainer, 0.3, { Position = UDim2.new(1, 20, 1, -94) })
tw.Completed:Connect(function() ToastContainer.Visible = false end)
end
end)
end
-- ГЛАВНОЕ ОКНО + НОВОГОДНЯЯ ШАПКА + СУГРОБЫ ИНЕЯ
local RootWrapper = Instance.new("Frame")
RootWrapper.Size = UDim2.new(0, 880, 0, 480)
RootWrapper.Position = UDim2.new(0.5, -440, 0.5, -240)
RootWrapper.BackgroundTransparency = 1
RootWrapper.Parent = ScreenGui
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(1, 0, 1, 0)
MainFrame.BackgroundColor3 = ActiveTheme.bg
MainFrame.BackgroundTransparency = 0.04
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.ZIndex = 2
MainFrame.Parent = RootWrapper
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)
local MainStroke = Instance.new("UIStroke")
MainStroke.Color = ActiveTheme.stroke
MainStroke.Thickness = 1.4
MainStroke.Parent = MainFrame
local FrostBottom = Instance.new("Frame")
FrostBottom.Size = UDim2.new(1, 0, 0, 16)
FrostBottom.Position = UDim2.new(0, 0, 1, -44)
FrostBottom.BackgroundColor3 = Color3.fromRGB(220, 240, 255)
FrostBottom.BackgroundTransparency = 0.86
FrostBottom.BorderSizePixel = 0
FrostBottom.ZIndex = 3
FrostBottom.Parent = MainFrame
local FrostGrad = Instance.new("UIGradient")
FrostGrad.Rotation = 90
FrostGrad.Transparency = NumberSequence.new(1, 0.25)
FrostGrad.Parent = FrostBottom
local HatHolder = Instance.new("Frame")
HatHolder.Size = UDim2.new(0, 56, 0, 48)
HatHolder.Position = UDim2.new(0, -18, 0, -22)
HatHolder.Rotation = -22
HatHolder.BackgroundTransparency = 1
HatHolder.ZIndex = 30
HatHolder.Parent = RootWrapper
local HatCone = Instance.new("Frame")
HatCone.Size = UDim2.new(0, 36, 0, 28)
HatCone.Position = UDim2.new(0, 8, 0, 6)
HatCone.BackgroundColor3 = Color3.fromRGB(225, 38, 56)
HatCone.BorderSizePixel = 0
HatCone.ZIndex = 31
HatCone.Parent = HatHolder
Instance.new("UICorner", HatCone).CornerRadius = UDim.new(0, 14)
local HatPompom = Instance.new("Frame")
HatPompom.Size = UDim2.new(0, 14, 0, 14)
HatPompom.Position = UDim2.new(0, -4, 0, 14)
HatPompom.BackgroundColor3 = Color3.fromRGB(248, 250, 255)
HatPompom.BorderSizePixel = 0
HatPompom.ZIndex = 33
HatPompom.Parent = HatHolder
Instance.new("UICorner", HatPompom).CornerRadius = UDim.new(1, 0)
local HatTrim = Instance.new("Frame")
HatTrim.Size = UDim2.new(0, 46, 0, 13)
HatTrim.Position = UDim2.new(0, 5, 0, 28)
HatTrim.BackgroundColor3 = Color3.fromRGB(245, 248, 255)
HatTrim.BorderSizePixel = 0
HatTrim.ZIndex = 32
HatTrim.Parent = HatHolder
Instance.new("UICorner", HatTrim).CornerRadius = UDim.new(1, 0)
local SnowLayer = Instance.new("Frame")
SnowLayer.Size = UDim2.new(1, 0, 1, 0)
SnowLayer.BackgroundTransparency = 1
SnowLayer.ClipsDescendants = true
SnowLayer.ZIndex = 2
SnowLayer.Visible = UserSettings.SnowEnabled
SnowLayer.Parent = MainFrame
local function TriggerSnowSalute()
if IsMinimized then return end
for i = 1, 18 do
local spark = Instance.new("Frame")
local sz = math.random(4, 7)
spark.Size = UDim2.new(0, sz, 0, sz)
spark.Position = UDim2.new(0.5, math.random(-80, 80), 0.25, 0)
spark.BackgroundColor3 = (i % 2 == 0) and Color3.fromRGB(250, 204, 21) or Color3.fromRGB(125, 211, 252)
spark.BorderSizePixel = 0
spark.ZIndex = 25
spark.Parent = MainFrame
Instance.new("UICorner", spark).CornerRadius = UDim.new(1, 0)
local endX = 0.5 + (math.random(-40, 40) / 100)
local endY = 0.25 + (math.random(-20, 35) / 100)
local tw = TweenService:Create(spark, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
Position = UDim2.new(endX, 0, endY, 0),
BackgroundTransparency = 1
})
tw:Play()
tw.Completed:Connect(function() if spark then spark:Destroy() end end)
end
end
task.spawn(function()
while ScreenGui and ScreenGui.Parent do
local density = GetByIndex(SnowDensitySteps, UserSettings.SnowDensityIndex, DefaultSnowDensity)
if UserSettings.SnowEnabled and SnowLayer.Visible and not IsMinimized then
for b = 1, density.batch do
local flake = Instance.new("Frame")
local sz = math.random(2, 5)
local startX = math.random(2, 98) / 100
flake.Size = UDim2.new(0, sz, 0, sz)
flake.Position = UDim2.new(startX, 0, 0, -8)
flake.BackgroundColor3 = Color3.fromRGB(235, 244, 255)
flake.BackgroundTransparency = math.random(30, 65) / 100
flake.BorderSizePixel = 0
flake.ZIndex = 2
flake.Parent = SnowLayer
Instance.new("UICorner", flake).CornerRadius = UDim.new(1, 0)
local tw = TweenService:Create(flake, TweenInfo.new(math.random(40, 80) / 10, Enum.EasingStyle.Linear), {
Position = UDim2.new(startX + (math.random(-7, 7) / 100), 0, 1, 10),
BackgroundTransparency = 0.95
})
tw:Play()
tw.Completed:Connect(function() if flake then flake:Destroy() end end)
end
end
task.wait(density.delay)
end
end)
-- HEADER + ГИРЛЯНДА
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = ActiveTheme.header
Header.BackgroundTransparency = 0.15
Header.BorderSizePixel = 0
Header.ZIndex = 4
Header.Parent = MainFrame
local GarlandBar = Instance.new("Frame")
GarlandBar.Size = UDim2.new(1, -24, 0, 8)
GarlandBar.Position = UDim2.new(0, 12, 0, 47)
GarlandBar.BackgroundTransparency = 1
GarlandBar.ZIndex = 6
GarlandBar.Visible = UserSettings.GarlandEnabled
GarlandBar.Parent = MainFrame
local GarlandColors = { Color3.fromRGB(248, 113, 113), Color3.fromRGB(74, 222, 128), Color3.fromRGB(56, 189, 248), Color3.fromRGB(250, 204, 21), Color3.fromRGB(192, 132, 252) }
local GarlandBulbs = {}
for i = 1, 20 do
local bulb = Instance.new("Frame")
bulb.Size = UDim2.new(0, 6, 0, 6)
bulb.Position = UDim2.new((i - 0.5) / 20, -3, 0, 0)
bulb.BackgroundColor3 = GetByIndex(GarlandColors, (i % #GarlandColors) + 1, Color3.fromRGB(56, 189, 248))
bulb.BorderSizePixel = 0
bulb.ZIndex = 6
bulb.Parent = GarlandBar
Instance.new("UICorner", bulb).CornerRadius = UDim.new(1, 0)
table.insert(GarlandBulbs, bulb)
end
task.spawn(function()
local phase = 0
while ScreenGui and ScreenGui.Parent do
if UserSettings.GarlandEnabled and GarlandBar.Visible and not IsMinimized then
phase = phase + 1
for idx, bulb in ipairs(GarlandBulbs) do
bulb.BackgroundTransparency = ((idx + phase) % 2 == 0) and 0.05 or 0.65
end
end
task.wait(0.55)
end
end)
local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.new(0, 8, 0, 8)
StatusDot.Position = UDim2.new(0, 26, 0.5, -4)
StatusDot.BackgroundColor3 = ActiveTheme.accent
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 5
StatusDot.Parent = Header
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 325, 1, 0)
TitleLabel.Position = UDim2.new(0, 42, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = string.format("%s  %s  |  %s", DefaultConfig.Title, DefaultConfig.Version, DefaultConfig.Discord)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextColor3 = Color3.fromRGB(244, 246, 250)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.ZIndex = 5
TitleLabel.Parent = Header
do
local dragging, dragInput, dragStart, startPos
Header.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = RootWrapper.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
Header.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
if input == dragInput and dragging then
local delta = input.Position - dragStart
RootWrapper.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
end)
end
local function CreateHeaderButton(text, offsetX, width)
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, width, 0, 28)
btn.Position = UDim2.new(1, offsetX, 0.5, -14)
btn.BackgroundColor3 = Color3.fromRGB(28, 32, 42)
btn.Text = text
btn.Font = Enum.Font.GothamMedium
btn.TextSize = 11
btn.TextColor3 = Color3.fromRGB(232, 236, 245)
btn.AutoButtonColor = false
btn.ZIndex = 5
btn.Parent = Header
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
local st = Instance.new("UIStroke")
st.Color = Color3.fromRGB(52, 60, 76)
st.Parent = btn
return btn
end
local MinBtn = CreateHeaderButton("-", -38, 26)
local SettingsBtn = CreateHeaderButton("Settings", -104, 60)
local FilterBtn = CreateHeaderButton("Filter", -162, 52)
local ClearBtn = CreateHeaderButton("Clear", -216, 48)
local SoundBtn = CreateHeaderButton(UserSettings.SoundEnabled and "Sound: ON" or "Sound: OFF", -296, 74)
local MinFarmBtn = CreateHeaderButton(GetByIndex(MinFarmSteps, UserSettings.MinFarmIndex, DefaultMinStep).label, -384, 82)
local AutoJoinBtn = CreateHeaderButton(UserSettings.AutoJoinEnabled and "Auto-Join: ON" or "Auto-Join: OFF", -486, 96)
local function RefreshHeaderToggles()
SoundBtn.Text = UserSettings.SoundEnabled and "Sound: ON" or "Sound: OFF"
SoundBtn.BackgroundColor3 = UserSettings.SoundEnabled and ActiveTheme.accentDark or Color3.fromRGB(28, 32, 42)
SoundBtn.TextColor3 = UserSettings.SoundEnabled and ActiveTheme.accent or Color3.fromRGB(160, 166, 180)
AutoJoinBtn.Text = UserSettings.AutoJoinEnabled and "Auto-Join: ON" or "Auto-Join: OFF"
AutoJoinBtn.BackgroundColor3 = UserSettings.AutoJoinEnabled and ActiveTheme.accent or Color3.fromRGB(28, 32, 42)
AutoJoinBtn.TextColor3 = UserSettings.AutoJoinEnabled and Color3.fromRGB(10, 18, 24) or Color3.fromRGB(232, 236, 245)
MinFarmBtn.Text = GetByIndex(MinFarmSteps, UserSettings.MinFarmIndex, DefaultMinStep).label
end
RefreshHeaderToggles()
SoundBtn.MouseButton1Click:Connect(function()
UserSettings.SoundEnabled = not UserSettings.SoundEnabled
SaveUserSettings()
RefreshHeaderToggles()
end)
MinFarmBtn.MouseButton1Click:Connect(function()
UserSettings.MinFarmIndex = (UserSettings.MinFarmIndex % #MinFarmSteps) + 1
SaveUserSettings()
RefreshHeaderToggles()
end)
AutoJoinBtn.MouseButton1Click:Connect(function()
UserSettings.AutoJoinEnabled = not UserSettings.AutoJoinEnabled
SaveUserSettings()
RefreshHeaderToggles()
end)
UserInputService.InputBegan:Connect(function(input, gp)
if not gp and input.KeyCode == DefaultConfig.ToggleKey then RootWrapper.Visible = not RootWrapper.Visible end
end)
-- COLUMN BAR & FEED SCROLL
local ColumnBar = Instance.new("Frame")
ColumnBar.Size = UDim2.new(1, 0, 0, 34)
ColumnBar.Position = UDim2.new(0, 0, 0, 54)
ColumnBar.BackgroundColor3 = ActiveTheme.bg
ColumnBar.BackgroundTransparency = 0.25
ColumnBar.BorderSizePixel = 0
ColumnBar.ZIndex = 4
ColumnBar.Parent = MainFrame
local function CreateColHeader(text, posX, width, align)
local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(0, width, 1, 0)
lbl.Position = UDim2.new(0, posX, 0, 0)
lbl.BackgroundTransparency = 1
lbl.Text = text
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = 12
lbl.TextColor3 = Color3.fromRGB(165, 175, 195)
lbl.TextXAlignment = align or Enum.TextXAlignment.Left
lbl.ZIndex = 4
lbl.Parent = ColumnBar
end
CreateColHeader("Name", 22, 235)
CreateColHeader("Owner", 262, 150)
CreateColHeader("Farm", 418, 95)
CreateColHeader("Plrs", 518, 65, Enum.TextXAlignment.Center)
CreateColHeader("Added", 588, 75, Enum.TextXAlignment.Center)
local RateLabel = Instance.new("TextLabel")
RateLabel.Size = UDim2.new(0, 175, 1, 0)
RateLabel.Position = UDim2.new(1, -186, 0, 0)
RateLabel.BackgroundTransparency = 1
RateLabel.Text = "(0 · 0/m)"
RateLabel.Font = Enum.Font.GothamBold
RateLabel.TextSize = 12
RateLabel.TextColor3 = ActiveTheme.accent
RateLabel.ZIndex = 4
RateLabel.Parent = ColumnBar
local FeedScroll = Instance.new("ScrollingFrame")
FeedScroll.Size = UDim2.new(1, -8, 1, -122)
FeedScroll.Position = UDim2.new(0, 4, 0, 90)
FeedScroll.BackgroundTransparency = 1
FeedScroll.BorderSizePixel = 0
FeedScroll.ScrollBarThickness = 4
FeedScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
FeedScroll.ZIndex = 4
FeedScroll.Parent = MainFrame
local FeedLayout = Instance.new("UIListLayout")
FeedLayout.SortOrder = Enum.SortOrder.LayoutOrder
FeedLayout.Padding = UDim.new(0, 6)
FeedLayout.Parent = FeedScroll
local FeedPadding = Instance.new("UIPadding")
FeedPadding.PaddingTop = UDim.new(0, 4)
FeedPadding.PaddingLeft = UDim.new(0, 8)
FeedPadding.PaddingRight = UDim.new(0, 8)
FeedPadding.Parent = FeedScroll
local EmptyLabel = Instance.new("TextLabel")
EmptyLabel.Size = UDim2.new(1, 0, 0, 130)
EmptyLabel.BackgroundTransparency = 1
EmptyLabel.Text = "Winter Cloud v3.1 Active! Open Settings to play your own MP3 music or Filter secrets!"
EmptyLabel.Font = Enum.Font.Gotham
EmptyLabel.TextSize = 12
EmptyLabel.TextColor3 = Color3.fromRGB(130, 142, 165)
EmptyLabel.LayoutOrder = 999999
EmptyLabel.ZIndex = 4
EmptyLabel.Parent = FeedScroll
-- FOOTER
local Footer = Instance.new("Frame")
Footer.Size = UDim2.new(1, 0, 0, 30)
Footer.Position = UDim2.new(0, 0, 1, -30)
Footer.BackgroundColor3 = ActiveTheme.header
Footer.BackgroundTransparency = 0.15
Footer.BorderSizePixel = 0
Footer.ZIndex = 4
Footer.Parent = MainFrame
local FooterLeftLbl = Instance.new("TextLabel")
FooterLeftLbl.Size = UDim2.new(0.75, 0, 1, 0)
FooterLeftLbl.Position = UDim2.new(0, 14, 0, 0)
FooterLeftLbl.BackgroundTransparency = 1
FooterLeftLbl.Text = "Cloud: Connected | Toggle UI: RightShift"
FooterLeftLbl.Font = Enum.Font.Gotham
FooterLeftLbl.TextSize = 11
FooterLeftLbl.TextColor3 = Color3.fromRGB(150, 162, 184)
FooterLeftLbl.TextXAlignment = Enum.TextXAlignment.Left
FooterLeftLbl.ZIndex = 4
FooterLeftLbl.Parent = Footer
MinBtn.MouseButton1Click:Connect(function()
IsMinimized = not IsMinimized
MinBtn.Text = IsMinimized and "+" or "-"
ColumnBar.Visible = not IsMinimized
FeedScroll.Visible = not IsMinimized
Footer.Visible = not IsMinimized
GarlandBar.Visible = not IsMinimized and UserSettings.GarlandEnabled
TweenObj(RootWrapper, 0.25, { Size = IsMinimized and UDim2.new(0, 880, 0, 50) or UDim2.new(0, 880, 0, 480) })
end)
-- РАБОЧЕЕ ОКНО ФИЛЬТРОВ (168 СЕКРЕТОК + ПОИСК)
local FilterModal = Instance.new("Frame")
FilterModal.Name = "FilterModal"
FilterModal.Size = UDim2.new(0, 330, 0, 380)
FilterModal.Position = UDim2.new(1, -342, 0, 56)
FilterModal.BackgroundColor3 = Color3.fromRGB(18, 21, 28)
FilterModal.BorderSizePixel = 0
FilterModal.Visible = false
FilterModal.ZIndex = 20
FilterModal.Parent = MainFrame
Instance.new("UICorner", FilterModal).CornerRadius = UDim.new(0, 10)
local FilterStroke = Instance.new("UIStroke")
FilterStroke.Color = Color3.fromRGB(58, 68, 86)
FilterStroke.Thickness = 1.2
FilterStroke.Parent = FilterModal
local FilterTitle = Instance.new("TextLabel")
FilterTitle.Size = UDim2.new(1, -24, 0, 34)
FilterTitle.Position = UDim2.new(0, 14, 0, 2)
FilterTitle.BackgroundTransparency = 1
FilterTitle.Text = "Secrets Whitelist (" .. tostring(#AllowedSecretsList) .. ")"
FilterTitle.Font = Enum.Font.GothamBold
FilterTitle.TextSize = 14
FilterTitle.TextColor3 = Color3.fromRGB(242, 244, 248)
FilterTitle.TextXAlignment = Enum.TextXAlignment.Left
FilterTitle.ZIndex = 21
FilterTitle.Parent = FilterModal
local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -24, 0, 28)
SearchBox.Position = UDim2.new(0, 12, 0, 36)
SearchBox.BackgroundColor3 = Color3.fromRGB(27, 31, 40)
SearchBox.PlaceholderText = "Search secret..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(115, 125, 144)
SearchBox.Text = ""
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.TextColor3 = Color3.fromRGB(235, 238, 245)
SearchBox.ClearTextOnFocus = false
SearchBox.ZIndex = 21
SearchBox.Parent = FilterModal
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 6)
local EnableAllBtn = Instance.new("TextButton")
EnableAllBtn.Size = UDim2.new(0.5, -15, 0, 24)
EnableAllBtn.Position = UDim2.new(0, 12, 0, 70)
EnableAllBtn.BackgroundColor3 = Color3.fromRGB(30, 35, 45)
EnableAllBtn.Text = "Enable All"
EnableAllBtn.Font = Enum.Font.GothamMedium
EnableAllBtn.TextSize = 11
EnableAllBtn.TextColor3 = Color3.fromRGB(74, 222, 128)
EnableAllBtn.ZIndex = 21
EnableAllBtn.Parent = FilterModal
Instance.new("UICorner", EnableAllBtn).CornerRadius = UDim.new(0, 5)
local DisableAllBtn = Instance.new("TextButton")
DisableAllBtn.Size = UDim2.new(0.5, -15, 0, 24)
DisableAllBtn.Position = UDim2.new(0.5, 3, 0, 70)
DisableAllBtn.BackgroundColor3 = Color3.fromRGB(30, 35, 45)
DisableAllBtn.Text = "Disable All"
DisableAllBtn.Font = Enum.Font.GothamMedium
DisableAllBtn.TextSize = 11
DisableAllBtn.TextColor3 = Color3.fromRGB(248, 113, 113)
DisableAllBtn.ZIndex = 21
DisableAllBtn.Parent = FilterModal
Instance.new("UICorner", DisableAllBtn).CornerRadius = UDim.new(0, 5)
local FilterScroll = Instance.new("ScrollingFrame")
FilterScroll.Size = UDim2.new(1, -16, 1, -108)
FilterScroll.Position = UDim2.new(0, 8, 0, 100)
FilterScroll.BackgroundTransparency = 1
FilterScroll.BorderSizePixel = 0
FilterScroll.ScrollBarThickness = 4
FilterScroll.ScrollBarImageColor3 = Color3.fromRGB(70, 78, 95)
FilterScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
FilterScroll.ZIndex = 21
FilterScroll.Parent = FilterModal
local FilterListLayout = Instance.new("UIListLayout")
FilterListLayout.Padding = UDim.new(0, 4)
FilterListLayout.Parent = FilterScroll
local FilterItemButtons = {}
local function RefreshFilterButtons()
for name, data in pairs(FilterItemButtons) do
local isOn = EnabledFilters[name] ~= false
data.toggle.Text = isOn and "ON" or "OFF"
data.toggle.BackgroundColor3 = isOn and ActiveTheme.accent or Color3.fromRGB(52, 56, 68)
data.toggle.TextColor3 = isOn and Color3.fromRGB(10, 18, 24) or Color3.fromRGB(165, 170, 182)
data.label.TextColor3 = isOn and Color3.fromRGB(235, 238, 245) or Color3.fromRGB(115, 120, 134)
end
end
for idx, name in ipairs(AllowedSecretsList) do
local item = Instance.new("Frame")
item.Size = UDim2.new(1, -8, 0, 28)
item.BackgroundColor3 = Color3.fromRGB(25, 29, 37)
item.BorderSizePixel = 0
item.ZIndex = 22
item.Parent = FilterScroll
Instance.new("UICorner", item).CornerRadius = UDim.new(0, 6)
local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(1, -64, 1, 0)
lbl.Position = UDim2.new(0, 10, 0, 0)
lbl.BackgroundTransparency = 1
lbl.Text = name
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = 12
lbl.TextTruncate = Enum.TextTruncate.AtEnd
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.ZIndex = 22
lbl.Parent = item
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0, 44, 0, 20)
toggle.Position = UDim2.new(1, -50, 0.5, -10)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 11
toggle.ZIndex = 22
toggle.Parent = item
Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 5)
toggle.MouseButton1Click:Connect(function()
EnabledFilters[name] = not (EnabledFilters[name] ~= false)
SaveFilters()
RefreshFilterButtons()
end)
FilterItemButtons[name] = { frame = item, label = lbl, toggle = toggle }
end
RefreshFilterButtons()
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
local q = string.lower(SearchBox.Text)
for name, data in pairs(FilterItemButtons) do
data.frame.Visible = (q == "" or string.find(string.lower(name), q, 1, true) ~= nil)
end
end)
EnableAllBtn.MouseButton1Click:Connect(function()
for name, _ in pairs(FilterItemButtons) do EnabledFilters[name] = true end
SaveFilters()
RefreshFilterButtons()
end)
DisableAllBtn.MouseButton1Click:Connect(function()
for name, _ in pairs(FilterItemButtons) do EnabledFilters[name] = false end
SaveFilters()
RefreshFilterButtons()
end)
-- SETTINGS MODAL + ПЛЕЕР МУЗЫКИ
local SettingsModal = Instance.new("Frame")
SettingsModal.Size = UDim2.new(0, 375, 0, 405)
SettingsModal.Position = UDim2.new(1, -387, 0, 56)
SettingsModal.BackgroundColor3 = Color3.fromRGB(18, 21, 28)
SettingsModal.BorderSizePixel = 0
SettingsModal.Visible = false
SettingsModal.ZIndex = 20
SettingsModal.Parent = MainFrame
Instance.new("UICorner", SettingsModal).CornerRadius = UDim.new(0, 10)
local SetStroke = Instance.new("UIStroke")
SetStroke.Color = Color3.fromRGB(58, 68, 86)
SetStroke.Parent = SettingsModal
local SetTitle = Instance.new("TextLabel")
SetTitle.Size = UDim2.new(1, -24, 0, 32)
SetTitle.Position = UDim2.new(0, 14, 0, 4)
SetTitle.BackgroundTransparency = 1
SetTitle.Text = "Settings & Custom Music Player"
SetTitle.Font = Enum.Font.GothamBold
SetTitle.TextSize = 14
SetTitle.TextColor3 = Color3.fromRGB(242, 244, 248)
SetTitle.TextXAlignment = Enum.TextXAlignment.Left
SetTitle.ZIndex = 21
SetTitle.Parent = SettingsModal
local ApiInput = Instance.new("TextBox")
ApiInput.Size = UDim2.new(1, -28, 0, 26)
ApiInput.Position = UDim2.new(0, 14, 0, 38)
ApiInput.BackgroundColor3 = Color3.fromRGB(27, 31, 40)
ApiInput.Text = UserSettings.FirebaseUrl
ApiInput.Font = Enum.Font.Gotham
ApiInput.TextSize = 11
ApiInput.TextColor3 = Color3.fromRGB(235, 238, 245)
ApiInput.ClearTextOnFocus = false
ApiInput.ZIndex = 21
ApiInput.Parent = SettingsModal
Instance.new("UICorner", ApiInput).CornerRadius = UDim.new(0, 6)
ApiInput.FocusLost:Connect(function()
local val = string.match(ApiInput.Text, "^%s*(.-)%s*$")
if val ~= "" then UserSettings.FirebaseUrl = val SaveUserSettings() end
end)
local MusicInput = Instance.new("TextBox")
MusicInput.Size = UDim2.new(1, -148, 0, 28)
MusicInput.Position = UDim2.new(0, 14, 0, 72)
MusicInput.BackgroundColor3 = Color3.fromRGB(27, 31, 40)
MusicInput.PlaceholderText = "music.mp3 or rbxassetid..."
MusicInput.Text = UserSettings.MusicFile
MusicInput.Font = Enum.Font.Gotham
MusicInput.TextSize = 11
MusicInput.TextColor3 = Color3.fromRGB(235, 238, 245)
MusicInput.ClearTextOnFocus = false
MusicInput.ZIndex = 21
MusicInput.Parent = SettingsModal
Instance.new("UICorner", MusicInput).CornerRadius = UDim.new(0, 6)
local PlayMusicBtn = Instance.new("TextButton")
PlayMusicBtn.Size = UDim2.new(0, 58, 0, 28)
PlayMusicBtn.Position = UDim2.new(1, -128, 0, 72)
PlayMusicBtn.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
PlayMusicBtn.Text = "Play"
PlayMusicBtn.Font = Enum.Font.GothamBold
PlayMusicBtn.TextSize = 11
PlayMusicBtn.TextColor3 = Color3.fromRGB(10, 20, 14)
PlayMusicBtn.ZIndex = 21
PlayMusicBtn.Parent = SettingsModal
Instance.new("UICorner", PlayMusicBtn).CornerRadius = UDim.new(0, 6)
local StopMusicBtn = Instance.new("TextButton")
StopMusicBtn.Size = UDim2.new(0, 52, 0, 28)
StopMusicBtn.Position = UDim2.new(1, -66, 0, 72)
StopMusicBtn.BackgroundColor3 = Color3.fromRGB(248, 113, 113)
StopMusicBtn.Text = "Stop"
StopMusicBtn.Font = Enum.Font.GothamBold
StopMusicBtn.TextSize = 11
StopMusicBtn.TextColor3 = Color3.fromRGB(20, 10, 12)
StopMusicBtn.ZIndex = 21
StopMusicBtn.Parent = SettingsModal
Instance.new("UICorner", StopMusicBtn).CornerRadius = UDim.new(0, 6)
local MusicStatusLbl = Instance.new("TextLabel")
MusicStatusLbl.Size = UDim2.new(1, -28, 0, 16)
MusicStatusLbl.Position = UDim2.new(0, 14, 0, 103)
MusicStatusLbl.BackgroundTransparency = 1
MusicStatusLbl.Text = "Put .mp3/.ogg/.wav in executor workspace folder"
MusicStatusLbl.Font = Enum.Font.Gotham
MusicStatusLbl.TextSize = 10
MusicStatusLbl.TextColor3 = Color3.fromRGB(150, 162, 184)
MusicStatusLbl.TextXAlignment = Enum.TextXAlignment.Left
MusicStatusLbl.ZIndex = 21
MusicStatusLbl.Parent = SettingsModal
PlayMusicBtn.MouseButton1Click:Connect(function()
UserSettings.MusicFile = MusicInput.Text
SaveUserSettings()
local ok, msg = PlayCustomTrack(MusicInput.Text)
MusicStatusLbl.Text = msg
MusicStatusLbl.TextColor3 = ok and Color3.fromRGB(74, 222, 128) or Color3.fromRGB(248, 113, 113)
end)
StopMusicBtn.MouseButton1Click:Connect(function()
MusicPlayerSound:Stop()
MusicStatusLbl.Text = "Music Stopped"
MusicStatusLbl.TextColor3 = Color3.fromRGB(150, 162, 184)
end)
local VolLabel = Instance.new("TextLabel")
VolLabel.Size = UDim2.new(1, -28, 0, 18)
VolLabel.Position = UDim2.new(0, 14, 0, 122)
VolLabel.BackgroundTransparency = 1
VolLabel.Text = "Music Volume: " .. tostring(UserSettings.MusicVolume) .. "%"
VolLabel.Font = Enum.Font.GothamMedium
VolLabel.TextSize = 11
VolLabel.TextColor3 = Color3.fromRGB(220, 228, 242)
VolLabel.TextXAlignment = Enum.TextXAlignment.Left
VolLabel.ZIndex = 21
VolLabel.Parent = SettingsModal
local VolTrack = Instance.new("TextButton")
VolTrack.Size = UDim2.new(1, -28, 0, 10)
VolTrack.Position = UDim2.new(0, 14, 0, 142)
VolTrack.BackgroundColor3 = Color3.fromRGB(30, 35, 45)
VolTrack.Text = ""
VolTrack.AutoButtonColor = false
VolTrack.ZIndex = 21
VolTrack.Parent = SettingsModal
Instance.new("UICorner", VolTrack).CornerRadius = UDim.new(1, 0)
local VolFill = Instance.new("Frame")
VolFill.Size = UDim2.new(UserSettings.MusicVolume / 100, 0, 1, 0)
VolFill.BackgroundColor3 = ActiveTheme.accent
VolFill.BorderSizePixel = 0
VolFill.ZIndex = 22
VolFill.Parent = VolTrack
Instance.new("UICorner", VolFill).CornerRadius = UDim.new(1, 0)
local draggingVol = false
local function UpdateMusicVol(inp)
local r = math.clamp((inp.Position.X - VolTrack.AbsolutePosition.X) / VolTrack.AbsoluteSize.X, 0, 1)
local pct = math.floor(r * 100 + 0.5)
UserSettings.MusicVolume = pct
VolFill.Size = UDim2.new(r, 0, 1, 0)
VolLabel.Text = "Music Volume: " .. tostring(pct) .. "%"
MusicPlayerSound.Volume = r
end
VolTrack.InputBegan:Connect(function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
draggingVol = true
UpdateMusicVol(inp)
end
end)
UserInputService.InputChanged:Connect(function(inp)
if draggingVol and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
UpdateMusicVol(inp)
end
end)
UserInputService.InputEnded:Connect(function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
if draggingVol then draggingVol = false SaveUserSettings() end
end
end)
local function CreateSetBtn(yPos, txt)
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, -28, 0, 26)
b.Position = UDim2.new(0, 14, 0, yPos)
b.BackgroundColor3 = Color3.fromRGB(27, 31, 40)
b.Text = txt
b.Font = Enum.Font.GothamMedium
b.TextSize = 11
b.TextColor3 = Color3.fromRGB(225, 232, 245)
b.ZIndex = 21
b.Parent = SettingsModal
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
return b
end
local SnowToggleBtn = CreateSetBtn(162, UserSettings.SnowEnabled and "Snowfall Effect: ON" or "Snowfall Effect: OFF")
SnowToggleBtn.MouseButton1Click:Connect(function()
UserSettings.SnowEnabled = not UserSettings.SnowEnabled
SnowLayer.Visible = UserSettings.SnowEnabled
SnowToggleBtn.Text = UserSettings.SnowEnabled and "Snowfall Effect: ON" or "Snowfall Effect: OFF"
SaveUserSettings()
end)
local SnowDensityBtn = CreateSetBtn(194, GetByIndex(SnowDensitySteps, UserSettings.SnowDensityIndex, DefaultSnowDensity).label)
SnowDensityBtn.MouseButton1Click:Connect(function()
UserSettings.SnowDensityIndex = (UserSettings.SnowDensityIndex % #SnowDensitySteps) + 1
SnowDensityBtn.Text = GetByIndex(SnowDensitySteps, UserSettings.SnowDensityIndex, DefaultSnowDensity).label
SaveUserSettings()
end)
local GarlandBtn = CreateSetBtn(226, UserSettings.GarlandEnabled and "New Year Garland: ON" or "New Year Garland: OFF")
GarlandBtn.MouseButton1Click:Connect(function()
UserSettings.GarlandEnabled = not UserSettings.GarlandEnabled
GarlandBar.Visible = UserSettings.GarlandEnabled and not IsMinimized
GarlandBtn.Text = UserSettings.GarlandEnabled and "New Year Garland: ON" or "New Year Garland: OFF"
SaveUserSettings()
end)
local HideFullBtn = CreateSetBtn(258, UserSettings.HideFullServers and "Hide Full Servers (8/8): ON" or "Hide Full Servers (8/8): OFF")
HideFullBtn.MouseButton1Click:Connect(function()
UserSettings.HideFullServers = not UserSettings.HideFullServers
HideFullBtn.Text = UserSettings.HideFullServers and "Hide Full Servers (8/8): ON" or "Hide Full Servers (8/8): OFF"
SaveUserSettings()
end)
local ThemeBtn = CreateSetBtn(290, "UI Theme: " .. ActiveTheme.name)
ThemeBtn.MouseButton1Click:Connect(function()
UserSettings.ThemeIndex = (UserSettings.ThemeIndex % #Themes) + 1
SaveUserSettings()
ActiveTheme = GetByIndex(Themes, UserSettings.ThemeIndex, DefaultTheme)
MainFrame.BackgroundColor3 = ActiveTheme.bg
MainStroke.Color = ActiveTheme.stroke
Header.BackgroundColor3 = ActiveTheme.header
StatusDot.BackgroundColor3 = ActiveTheme.accent
RateLabel.TextColor3 = ActiveTheme.accent
VolFill.BackgroundColor3 = ActiveTheme.accent
ThemeBtn.Text = "UI Theme: " .. ActiveTheme.name
RefreshHeaderToggles()
RefreshFilterButtons()
end)
local DemoBtn = Instance.new("TextButton")
DemoBtn.Size = UDim2.new(1, -28, 0, 30)
DemoBtn.Position = UDim2.new(0, 14, 0, 326)
DemoBtn.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
DemoBtn.Text = "Spawn Demo Alert (Rainbow + Snow Salute)"
DemoBtn.Font = Enum.Font.GothamBold
DemoBtn.TextSize = 11
DemoBtn.TextColor3 = Color3.fromRGB(10, 18, 26)
DemoBtn.ZIndex = 21
DemoBtn.Parent = SettingsModal
Instance.new("UICorner", DemoBtn).CornerRadius = UDim.new(0, 7)
local ResetSeenBtn = CreateSetBtn(364, "Resync Feed Cache")
ResetSeenBtn.MouseButton1Click:Connect(function()
SeenIds = {}
ResetSeenBtn.Text = "Cache Cleared!"
task.delay(1, function() if ResetSeenBtn and ResetSeenBtn.Parent then ResetSeenBtn.Text = "Resync Feed Cache" end end)
end)
FilterBtn.MouseButton1Click:Connect(function()
SettingsModal.Visible = false
FilterModal.Visible = not FilterModal.Visible
end)
SettingsBtn.MouseButton1Click:Connect(function()
FilterModal.Visible = false
SettingsModal.Visible = not SettingsModal.Visible
end)
-- СОЗДАНИЕ КАРТОЧКИ НАХОДКИ
local RowOrderCounter = 0
local function CreateEntryRow(entry, isDemo)
local rawName = tostring(entry.name or "Unknown")
local matchedBaseName, mutStyle = MatchAllowedSecret(rawName)
if not isDemo then
if not matchedBaseName or EnabledFilters[matchedBaseName] == false then return end
local minVal = GetByIndex(MinFarmSteps, UserSettings.MinFarmIndex, DefaultMinStep).val
if ParseFarmNumeric(entry.farm) < minVal then return end
if (os.time() - (tonumber(entry.timestamp) or os.time())) > DefaultConfig.MaxEntryAge then return end
end
local plrsText = tostring(entry.plrs or "?/8")
local curP, maxP = string.match(plrsText, "(%d+)%s*/%s*(%d+)")
local isFull = (curP and maxP and tonumber(curP) >= tonumber(maxP))
if UserSettings.HideFullServers and isFull and not isDemo then return end
if entry.scout and tostring(entry.scout) ~= "" then ActiveScouts[tostring(entry.scout)] = os.time() end
local numericFarm = ParseFarmNumeric(entry.farm)
PlayAlertSound()
local targetPlaceId = tonumber(entry.placeId) or game.PlaceId
local targetJobId = tostring(entry.jobId or "")
if not RootWrapper.Visible or isDemo then
ShowToastNotification(rawName, tostring(entry.farm or "$0/s"), tostring(entry.owner or "Unknown"), targetPlaceId, targetJobId)
end
local isGodTier = numericFarm >= 200e6
local hasRainbowShimmer = isGodTier or (mutStyle and mutStyle.isRainbow)
if hasRainbowShimmer or isDemo then TriggerSnowSalute() end
EmptyLabel.Visible = false
RowOrderCounter = RowOrderCounter - 1
local row = Instance.new("Frame")
row.Size = UDim2.new(1, 0, 0, 46)
row.BackgroundColor3 = ActiveTheme.row
row.BackgroundTransparency = 0.08
row.BorderSizePixel = 0
row.LayoutOrder = RowOrderCounter
row.ClipsDescendants = true
row.ZIndex = 5
row.Parent = FeedScroll
Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)
local rowStroke = Instance.new("UIStroke")
rowStroke.Color = hasRainbowShimmer and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(44, 52, 68)
rowStroke.Thickness = hasRainbowShimmer and 1.5 or 1
rowStroke.Parent = row
if hasRainbowShimmer then
local strokeGrad = Instance.new("UIGradient")
strokeGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(244, 114, 182)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(56, 189, 248)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(250, 204, 21))
})
strokeGrad.Parent = rowStroke
task.spawn(function()
local r = 0
while row and row.Parent do r = (r + 5) % 360 strokeGrad.Rotation = r task.wait(0.03) end
end)
end
local cardFrost = Instance.new("Frame")
cardFrost.Size = UDim2.new(1, 0, 0, 4)
cardFrost.BackgroundColor3 = Color3.fromRGB(225, 242, 255)
cardFrost.BackgroundTransparency = 0.85
cardFrost.BorderSizePixel = 0
cardFrost.ZIndex = 6
cardFrost.Parent = row
local nameLbl = Instance.new("TextLabel")
nameLbl.Size = UDim2.new(0, 210, 1, 0)
nameLbl.Position = UDim2.new(0, 16, 0, 0)
nameLbl.BackgroundTransparency = 1
nameLbl.Text = rawName
nameLbl.Font = Enum.Font.GothamBold
nameLbl.TextSize = 13
nameLbl.TextColor3 = Color3.fromRGB(244, 246, 250)
nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
nameLbl.TextXAlignment = Enum.TextXAlignment.Left
nameLbl.ZIndex = 6
nameLbl.Parent = row
local ownerLbl = Instance.new("TextLabel")
ownerLbl.Size = UDim2.new(0, 145, 1, 0)
ownerLbl.Position = UDim2.new(0, 254, 0, 0)
ownerLbl.BackgroundTransparency = 1
ownerLbl.Text = tostring(entry.owner or "Unknown")
ownerLbl.Font = Enum.Font.Gotham
ownerLbl.TextSize = 12
ownerLbl.TextColor3 = Color3.fromRGB(165, 174, 192)
ownerLbl.TextXAlignment = Enum.TextXAlignment.Left
ownerLbl.ZIndex = 6
ownerLbl.Parent = row
local farmLbl = Instance.new("TextLabel")
farmLbl.Size = UDim2.new(0, 95, 1, 0)
farmLbl.Position = UDim2.new(0, 410, 0, 0)
farmLbl.BackgroundTransparency = 1
farmLbl.Text = tostring(entry.farm or "$0/s")
farmLbl.Font = Enum.Font.GothamBold
farmLbl.TextSize = 12
farmLbl.TextColor3 = isGodTier and Color3.fromRGB(248, 113, 113) or Color3.fromRGB(74, 222, 128)
farmLbl.TextXAlignment = Enum.TextXAlignment.Left
farmLbl.ZIndex = 6
farmLbl.Parent = row
local plrsLbl = Instance.new("TextLabel")
plrsLbl.Size = UDim2.new(0, 65, 1, 0)
plrsLbl.Position = UDim2.new(0, 510, 0, 0)
plrsLbl.BackgroundTransparency = 1
plrsLbl.Text = plrsText
plrsLbl.Font = Enum.Font.GothamBold
plrsLbl.TextSize = 11
plrsLbl.TextColor3 = isFull and Color3.fromRGB(248, 113, 113) or Color3.fromRGB(190, 200, 215)
plrsLbl.ZIndex = 6
plrsLbl.Parent = row
local createdAt = tonumber(entry.timestamp) or os.time()
local addedLbl = Instance.new("TextLabel")
addedLbl.Size = UDim2.new(0, 75, 1, 0)
addedLbl.Position = UDim2.new(0, 580, 0, 0)
addedLbl.BackgroundTransparency = 1
addedLbl.Text = "0s ago"
addedLbl.Font = Enum.Font.Gotham
addedLbl.TextSize = 12
addedLbl.TextColor3 = Color3.fromRGB(155, 165, 185)
addedLbl.ZIndex = 6
addedLbl.Parent = row
local joinBtn = Instance.new("TextButton")
joinBtn.Size = UDim2.new(0, 160, 0, 30)
joinBtn.Position = UDim2.new(1, -170, 0.5, -15)
joinBtn.BackgroundColor3 = Color3.fromRGB(230, 236, 246)
joinBtn.Text = "Join"
joinBtn.Font = Enum.Font.GothamBold
joinBtn.TextSize = 13
joinBtn.TextColor3 = Color3.fromRGB(14, 18, 26)
joinBtn.ZIndex = 6
joinBtn.Parent = row
Instance.new("UICorner", joinBtn).CornerRadius = UDim.new(0, 7)
joinBtn.MouseButton1Click:Connect(function()
if targetJobId == "" or isDemo then return end
joinBtn.Text = "Launching..."
TriggerBridgeJoin(targetPlaceId, targetJobId)
end)
table.insert(ActiveRows, { frame = row, addedLbl = addedLbl, createdAt = createdAt })
TotalFound = TotalFound + 1
table.insert(RecentTimestamps, os.time())
if #ActiveRows > DefaultConfig.MaxRows then
local oldest = table.remove(ActiveRows, 1)
if oldest and oldest.frame then oldest.frame:Destroy() end
end
end
DemoBtn.MouseButton1Click:Connect(function()
CreateEntryRow({ name = "Rainbow Krampus", owner = "whalescripts", farm = "$450M/s", plrs = "5/8", timestamp = os.time(), jobId = "demo-101" }, true)
end)
ClearBtn.MouseButton1Click:Connect(function()
for idx, item in ipairs(ActiveRows) do if item.frame then item.frame:Destroy() end end
ActiveRows = {}
EmptyLabel.Visible = true
end)
task.spawn(function()
while ScreenGui and ScreenGui.Parent do
local now = os.time()
for idx, item in ipairs(ActiveRows) do
if item.addedLbl and item.addedLbl.Parent then
item.addedLbl.Text = math.max(0, now - item.createdAt) .. "s ago"
end
end
local valid = {}
for idx, t in ipairs(RecentTimestamps) do if (now - t) <= 60 then table.insert(valid, t) end end
RecentTimestamps = valid
RateLabel.Text = string.format("(%d · %d/m)", TotalFound, #RecentTimestamps)
task.wait(1)
end
end)
task.spawn(function()
while ScreenGui and ScreenGui.Parent do
local ok, raw = pcall(function()
return game:HttpGet(UserSettings.FirebaseUrl .. "?orderBy=%22$key%22&limitToLast=35")
end)
if ok and raw and raw ~= "" and raw ~= "null" then
StatusDot.BackgroundColor3 = ActiveTheme.accent
local parsedOk, data = pcall(function() return HttpService:JSONDecode(raw) end)
if parsedOk and type(data) == "table" then
for key, item in pairs(data) do
if type(item) == "table" then
local uid = tostring(item.id or key)
if not SeenIds[uid] then
SeenIds[uid] = true
CreateEntryRow(item, false)
end
end
end
end
end
task.wait(DefaultConfig.PollRate)
end
end)
