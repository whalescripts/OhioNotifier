local Config = {
    Title = "Ohio Notifier",
    Discord = "dsc.gg/ohionotifier",
    FeedFile = "ohionotifierfeed.json",
    FilterFile = "ohionotifierfilters.json",
    LogFile = "ohionotifierlogs.txt",
    JoinSignalFile = "ohiojointarget.txt",
    CustomSoundFiles = { "ohioalert.mp3", "ohioalert.ogg", "ohioalert.wav" },
    FallbackSoundId = "rbxassetid://4590657391",
    MaxRows = 45,
    PollRate = 0.25,
    ToggleKey = Enum.KeyCode.RightShift
}

-- Полный актуальный список Secret брейнротов от La Grande Combinasion ($10M/s) до Krampus ($450M/s)
local AllowedSecretsList = {
    "Los 25",
    "Conetto Morsetto",
    "La Grande Combinasion",
    "Noobini Bros",
    "Futbolini Skatini",
    "Tacorillo Crocodillo",
    "Pogo Pogo Penguin",
    "Mariachi Corazoni",
    "Swag Soda",
    "Noo my Heart",
    "Spooky Kart",
    "Noo my Gold",
    "Los 67",
    "Bacuru and Egguru",
    "Chimnino",
    "Gattino Hydrantino",
    "Money Money Cat",
    "Chicleteira Noelteira",
    "Nuclearo Dinossauro",
    "Los Combinasionas",
    "Bananito",
    "Coco and Mallo",
    "Chicleteira Surfeiteira",
    "Baskito",
    "Los Sweethearts",
    "Tacorita Bicicleta",
    "Motorino Bumbino",
    "Camera Ramena",
    "Spinny Hammy",
    "Las Sis",
    "Chicleteira Cupideira",
    "DJ Panda",
    "Girafini Raftini",
    "Deputy Leopard",
    "Los Planitos",
    "Snailo Clovero",
    "Chicleteira Champeona",
    "Peschito Machito",
    "Los Hotspotsitos",
    "Los Spooky Combinasionas",
    "Los Jolly Combinasionas",
    "Frullato Framingo",
    "Cigno Fulgoro",
    "Churrito Bunnito",
    "Money Money Puggy",
    "Qamar Camelamp",
    "Capitano Gullini",
    "Celularcini Viciosini",
    "Bat-in-the-Box",
    "Los Fruits",
    "Los Candies",
    "La Extinct Grande",
    "Balloon Baboon",
    "Los Bros",
    "La Spooky Grande",
    "Fang Fang Draculang",
    "Chillin Chili",
    "Chipso and Queso",
    "Money Money Reindeer",
    "Mieteteira Bicicleteira",
    "Tuff Toucan",
    "Tacoturbo Tacorito",
    "Oni Oni Panda",
    "Ranito Pepito",
    "Tralaledon",
    "Globa Steppa",
    "Gobblino Uniciclino",
    "Noodle Noodle Poodle",
    "Los Puggies",
    "W or L",
    "Los Cupids",
    "La Jolly Grande",
    "Los Mariachis",
    "Sand Sand Sand",
    "Esok Sekolah",
    "Los Primos",
    "Puffino Builderino",
    "Pum Pum Pum",
    "Eviledon",
    "Tang Tang Krampulang",
    "Honey Honey Bear",
    "Bufalino Boomberino",
    "Los Tacoritas",
    "Lovin Rose",
    "Fragola La La La",
    "Esok Goala",
    "Noo my Examen",
    "Noo my Resume",
    "Abyssaloco",
    "Coco and Mango",
    "Tang Tang Keletang",
    "La Taco Combinasion",
    "Dug dug dug",
    "Ketupat Kepat",
    "Tictac Sahur",
    "Boo Boo Rocket",
    "La Romantic Grande",
    "La Lucky Grande",
    "Orcaledon",
    "Swaggy Bros",
    "Jacko Jakat",
    "Tosto Dino",
    "Los Tangcitos",
    "Gym Bros",
    "Ketchuru and Musturu",
    "Rico Dinero",
    "Jolly Jolly Sahur",
    "Gold Gold Gold",
    "Lavadorito Spinito",
    "Orbi Mochi",
    "Money Money Bros",
    "Scorpino Coasterino",
    "Nachorilla",
    "Chicli Chicla",
    "Nacho Spyder",
    "La Anniversary Grande",
    "Rosetti Tualetti",
    "Garama and Madundung",
    "Pretzo Robo",
    "La Easter Grande",
    "Steakini Fattini",
    "Caylusaurus",
    "Hopilikalika Hopilikalako",
    "Los Tictacs",
    "Cloverat Clapat",
    "La Summer Grande",
    "Spaghetti Tualetti",
    "Spinny Bros",
    "Grabatron",
    "Pop Pop Petalini",
    "Spooky Spooky Sahur",
    "Tang Bros",
    "Quackini Snackini",
    "Queen Bee",
    "Ventoliero Pavonero",
    "Guest 666",
    "Festive 67",
    "Panda Popanda",
    "Gorillo Subwoofero",
    "Examen Bros",
    "Rubrikiko",
    "Los Spaghettis",
    "Sammyni Fattini",
    "Capitano Americano",
    "Rubiko and Kubiko",
    "Candini Fluffini",
    "La Ginger Sekolah",
    "Los Chillis",
    "Los Hackers",
    "Ginger Gerat",
    "La Craft Machine",
    "X-Mas Spirit",
    "Bird Bros",
    "Cangurato Gelato",
    "Cobra Gelato",
    "Spooky and Pumpky",
    "Boppin Bunny",
    "Tirilikalika Tirilikalako",
    "Nacho Bros",
    "Lavamanta",
    "S'more Serat",
    "Gold and Diamond",
    "Scorpi Inferni",
    "Yetimatic",
    "Sammyni Truckini",
    "Duggy Bros",
    "La Food Combinasion",
    "Flying Dutchman",
    "Tic Bros",
    "Los Admins",
    "La Fuse Machine",
    "La Secret Combinasion",
    "Sammyni Spookyni",
    "La Casa Boo",
    "Fragrama and Chocrama",
    "Cash or Card",
    "Bearito Cabinito",
    "Papafrito",
    "Spooketti Tualetti",
    "Los Sekolahs",
    "Scorpi Bros",
    "Sammyni Cakini",
    "Foxini Lanternini",
    "Popcuru and Fizzuru",
    "Fishino Clownino",
    "Lionello Casarello",
    "Pancake and Syrup",
    "Ball Bros",
    "Reinito Sleighito",
    "Fortunu and Cashuru",
    "Los Amigos",
    "Pizza and Ranch",
    "Burguro and Fryuro",
    "Scarino Crowino",
    "Cooki and Milki",
    "Ketupat Bros",
    "Machine Bros",
    "Los Secret Combinasionas",
    "Antonio",
    "Capitano Moby",
    "La Breakfast Combinasion",
    "Rosey and Teddy",
    "Bunny and Eggy",
    "Bumbatron",
    "Venuspino",
    "Jelly Moby",
    "Cerberus",
    "Celestial Pegasus",
    "Puppetmaster",
    "Sammyni Bros",
    "Medusini and Demonini",
    "Hydra Bunny",
    "Elefanto Frigo",
    "Cola Cat",
    "Kalika Bros",
    "Jolly Moby",
    "La Supreme Combinasion",
    "Digi Narwhal",
    "Kraken",
    "Cabin Bros",
    "Arcadragon",
    "Orchidox",
    "Hydra Serpent",
    "Love Love Bear",
    "Moby Bros",
    "Scary Bros",
    "Kitsune",
    "Dragon Cannelloni",
    "Arca Bros",
    "Draculino",
    "Signore Carapace",
    "Hydra Dragon Cannelloni",
    "Polaroidini",
    "Dragon Skeletonini",
    "Dragon Gingerini",
    "Plant Bros",
    "Dragon Aquanini",
    "Griffin",
    "Los Dragons",
    "Phoenix",
    "Krampus"
}

local MutationPrefixes = {
    "gold",
    "diamond",
    "rainbow",
    "candy",
    "bloodrot",
    "lava",
    "galaxy",
    "yin yang",
    "radioactive",
    "spooky",
    "extinct",
    "festive",
    "jolly"
}

local AllowedLookup = {}
for idx, name in ipairs(AllowedSecretsList) do
    AllowedLookup[string.lower(name)] = name
end

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer

local function GetGuiParent()
    local ok, parent = pcall(function()
        return (gethui and gethui()) or CoreGui
    end)
    return (ok and parent) or LocalPlayer:WaitForChild("PlayerGui")
end

local OldGui = GetGuiParent():FindFirstChild("OhioNotifierUI")
if OldGui then
    OldGui:Destroy()
end

local function TweenObj(obj, timeSec, props)
    local info = TweenInfo.new(timeSec, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local tw = TweenService:Create(obj, info, props)
    tw:Play()
    return tw
end

-- ================= СИСТЕМА ЗВУКОВ (ПОДДЕРЖКА СВОИХ ФАЙЛОВ С ПК) =================
local SoundEnabled = true
local AlertSound = Instance.new("Sound")
AlertSound.Name = "OhioAlertSound"
AlertSound.Volume = 1.0
AlertSound.Parent = SoundService

local function ResolveAlertSound()
    local assetLoader = getcustomasset or getsynasset
    if assetLoader and isfile then
        for idx, fileName in ipairs(Config.CustomSoundFiles) do
            if isfile(fileName) then
                local ok, assetUri = pcall(function()
                    return assetLoader(fileName)
                end)
                if ok and assetUri and assetUri ~= "" then
                    AlertSound.SoundId = assetUri
                    return fileName
                end
            end
        end
    end
    AlertSound.SoundId = Config.FallbackSoundId
    return "Default"
end

local LoadedSoundName = ResolveAlertSound()

local function PlayAlertSound()
    if not SoundEnabled then return end
    ResolveAlertSound()
    pcall(function()
        AlertSound:Stop()
        AlertSound:Play()
    end)
end

-- ================= ПАРСИНГ ДОХОДА И БЕЛЫЙ СПИСОК =================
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

    if AllowedLookup[lower] then
        return AllowedLookup[lower]
    end

    for pass = 1, 2 do
        local stripped = false
        for idx, prefix in ipairs(MutationPrefixes) do
            if string.sub(lower, 1, #prefix + 1) == (prefix .. " ") then
                cleaned = string.match(string.sub(cleaned, #prefix + 2), "^%s*(.-)%s*$")
                lower = string.lower(cleaned)
                stripped = true
                if AllowedLookup[lower] then
                    return AllowedLookup[lower]
                end
                break
            end
        end
        if not stripped then
            break
        end
    end

    return nil
end

local IsJoiningNow = false
local function TriggerBridgeJoin(targetPlaceId, targetJobId)
    if IsJoiningNow then return end
    IsJoiningNow = true

    local deepLink = "roblox://placeId=" .. tostring(targetPlaceId) .. "&gameInstanceId=" .. tostring(targetJobId)

    if setclipboard then
        pcall(function()
            setclipboard(deepLink)
        end)
    end

    if writefile then
        pcall(function()
writefile(Config.JoinSignalFile, deepLink)
end)
end
task.delay(0.35, function()
pcall(function()
game:Shutdown()
end)
end)
end
local function WriteNotifierLog(entry)
local timeStr = os.date("%H:%M:%S")
local line = string.format(
"[%s] [Ohio Notifier] Name: %s | Farm: %s | Owner: %s | Plrs: %s | JobId: %s",
timeStr,
tostring(entry.name or "Unknown"),
tostring(entry.farm or "$0/s"),
tostring(entry.owner or "Unknown"),
tostring(entry.plrs or "?/8"),
tostring(entry.jobId or "")
)
print(line)
if appendfile then
pcall(function()
appendfile(Config.LogFile, line .. "\n")
end)
elseif writefile and readfile and isfile then
pcall(function()
local prev = isfile(Config.LogFile) and readfile(Config.LogFile) or ""
writefile(Config.LogFile, prev .. line .. "\n")
end)
end
end
local EnabledFilters = {}
for idx, name in ipairs(AllowedSecretsList) do
EnabledFilters[name] = true
end
local function LoadFilters()
if isfile and isfile(Config.FilterFile) then
local ok, decoded = pcall(function()
return HttpService:JSONDecode(readfile(Config.FilterFile))
end)
if ok and type(decoded) == "table" then
for idx, allowedName in ipairs(AllowedSecretsList) do
if decoded[allowedName] ~= nil then
EnabledFilters[allowedName] = decoded[allowedName]
end
end
end
end
end
local function SaveFilters()
if writefile then
pcall(function()
writefile(Config.FilterFile, HttpService:JSONEncode(EnabledFilters))
end)
end
end
LoadFilters()
if writefile and isfile and not isfile(Config.FeedFile) then
pcall(function()
writefile(Config.FeedFile, "[]")
end)
end
-- Пороги минимального дохода
local MinFarmSteps = {
{ label = "Min: All", val = 0 },
{ label = "Min: $25M+", val = 25e6 },
{ label = "Min: $50M+", val = 50e6 },
{ label = "Min: $100M+", val = 100e6 },
{ label = "Min: $200M+", val = 200e6 }
}
local CurrentMinIndex = 1
local AutoJoinEnabled = false
local SeenIds = {}
local ActiveRows = {}
local TotalFound = 0
local RecentTimestamps = {}
local IsConnected = true
local IsMinimized = false
-- ================= GUI ROOT =================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OhioNotifierUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GetGuiParent()
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 860, 0, 445)
MainFrame.Position = UDim2.new(0.5, -430, 0.5, -222)
MainFrame.BackgroundColor3 = Color3.fromRGB(13, 14, 17)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame
local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(42, 45, 54)
MainStroke.Thickness = 1.2
MainStroke.Parent = MainFrame
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = Color3.fromRGB(19, 20, 25)
Header.BorderSizePixel = 0
Header.Parent = MainFrame
local HeaderGradient = Instance.new("UIGradient")
HeaderGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 28, 35)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 18, 22))
})
HeaderGradient.Rotation = 90
HeaderGradient.Parent = Header
local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1, 0, 0, 1)
HeaderLine.Position = UDim2.new(0, 0, 1, -1)
HeaderLine.BackgroundColor3 = Color3.fromRGB(38, 41, 50)
HeaderLine.BorderSizePixel = 0
HeaderLine.Parent = Header
local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.new(0, 8, 0, 8)
StatusDot.Position = UDim2.new(0, 16, 0.5, -4)
StatusDot.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
StatusDot.BorderSizePixel = 0
StatusDot.Parent = Header
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 310, 1, 0)
TitleLabel.Position = UDim2.new(0, 32, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.RichText = true
TitleLabel.Text = string.format(
'%s  |  %s',
Config.Title,
Config.Discord
)
TitleLabel.Font = Enum.Font.Gotham
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header
do
local dragging, dragInput, dragStart, startPos
Header.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = MainFrame.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
end)
end
end)
Header.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)
UserInputService.InputChanged:Connect(function(input)
if input == dragInput and dragging then
local delta = input.Position - dragStart
MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
end)
end
local function CreateHeaderButton(text, offsetX, width)
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, width, 0, 28)
btn.Position = UDim2.new(1, offsetX, 0.5, -14)
btn.BackgroundColor3 = Color3.fromRGB(30, 32, 39)
btn.Text = text
btn.Font = Enum.Font.GothamMedium
btn.TextSize = 11
btn.TextColor3 = Color3.fromRGB(232, 235, 242)
btn.AutoButtonColor = false
btn.Parent = Header
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 7)
corner.Parent = btn
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(50, 54, 66)
stroke.Thickness = 1
stroke.Parent = btn
btn.MouseEnter:Connect(function()
TweenObj(btn, 0.15, { BackgroundColor3 = Color3.fromRGB(42, 45, 55) })
end)
btn.MouseLeave:Connect(function()
if btn ~= AutoJoinBtn and btn ~= SoundBtn then
TweenObj(btn, 0.15, { BackgroundColor3 = Color3.fromRGB(30, 32, 39) })
end
end)
return btn
end
local MinBtn = CreateHeaderButton("-", -38, 26)
local FilterBtn = CreateHeaderButton("Filter", -98, 54)
local ClearBtn = CreateHeaderButton("Clear", -154, 50)
local SoundBtn = CreateHeaderButton("Sound: ON", -236, 76)
local MinFarmBtn = CreateHeaderButton("Min: All", -324, 82)
local AutoJoinBtn = CreateHeaderButton("Auto-Join: OFF", -426, 96)
SoundBtn.BackgroundColor3 = Color3.fromRGB(26, 46, 36)
SoundBtn.TextColor3 = Color3.fromRGB(74, 222, 128)
-- ЛКМ по Sound = Вкл/Выкл, ПКМ = Тест звука
SoundBtn.MouseButton1Click:Connect(function()
SoundEnabled = not SoundEnabled
SoundBtn.Text = SoundEnabled and "Sound: ON" or "Sound: OFF"
SoundBtn.BackgroundColor3 = SoundEnabled and Color3.fromRGB(26, 46, 36) or Color3.fromRGB(30, 32, 39)
SoundBtn.TextColor3 = SoundEnabled and Color3.fromRGB(74, 222, 128) or Color3.fromRGB(160, 166, 180)
end)
SoundBtn.MouseButton2Click:Connect(function()
local srcName = ResolveAlertSound()
SoundBtn.Text = "Test: " .. srcName
local prev = SoundEnabled
SoundEnabled = true
PlayAlertSound()
SoundEnabled = prev
task.delay(1.3, function()
if SoundBtn and SoundBtn.Parent then
SoundBtn.Text = SoundEnabled and "Sound: ON" or "Sound: OFF"
end
end)
end)
-- Переключение порога минимального дохода
MinFarmBtn.MouseButton1Click:Connect(function()
CurrentMinIndex = (CurrentMinIndex % #MinFarmSteps) + 1
local step = MinFarmSteps[CurrentMinIndex]
MinFarmBtn.Text = step.label
if step.val > 0 then
MinFarmBtn.TextColor3 = Color3.fromRGB(250, 204, 21)
else
MinFarmBtn.TextColor3 = Color3.fromRGB(232, 235, 242)
end
end)
-- Переключение Auto-Join
AutoJoinBtn.MouseButton1Click:Connect(function()
AutoJoinEnabled = not AutoJoinEnabled
AutoJoinBtn.Text = AutoJoinEnabled and "Auto-Join: ON" or "Auto-Join: OFF"
AutoJoinBtn.BackgroundColor3 = AutoJoinEnabled and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(30, 32, 39)
AutoJoinBtn.TextColor3 = AutoJoinEnabled and Color3.fromRGB(10, 20, 14) or Color3.fromRGB(232, 235, 242)
end)
MinBtn.MouseButton1Click:Connect(function()
IsMinimized = not IsMinimized
MinBtn.Text = IsMinimized and "+" or "-"
TweenObj(MainFrame, 0.25, {
Size = IsMinimized and UDim2.new(0, 860, 0, 48) or UDim2.new(0, 860, 0, 445)
})
end)
UserInputService.InputBegan:Connect(function(input, gp)
if not gp and input.KeyCode == Config.ToggleKey then
MainFrame.Visible = not MainFrame.Visible
end
end)
local ColumnBar = Instance.new("Frame")
ColumnBar.Name = "ColumnBar"
ColumnBar.Size = UDim2.new(1, 0, 0, 34)
ColumnBar.Position = UDim2.new(0, 0, 0, 48)
ColumnBar.BackgroundColor3 = Color3.fromRGB(16, 17, 21)
ColumnBar.BorderSizePixel = 0
ColumnBar.Parent = MainFrame
local ColLine = Instance.new("Frame")
ColLine.Size = UDim2.new(1, 0, 0, 1)
ColLine.Position = UDim2.new(0, 0, 1, -1)
ColLine.BackgroundColor3 = Color3.fromRGB(30, 32, 39)
ColLine.BorderSizePixel = 0
ColLine.Parent = ColumnBar
local function CreateColHeader(text, posX, width, align)
local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(0, width, 1, 0)
lbl.Position = UDim2.new(0, posX, 0, 0)
lbl.BackgroundTransparency = 1
lbl.Text = text
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = 12
lbl.TextColor3 = Color3.fromRGB(160, 166, 182)
lbl.TextXAlignment = align or Enum.TextXAlignment.Left
lbl.Parent = ColumnBar
return lbl
end
CreateColHeader("Name", 22, 215, Enum.TextXAlignment.Left)
CreateColHeader("Owner", 242, 155, Enum.TextXAlignment.Left)
CreateColHeader("Farm", 402, 95, Enum.TextXAlignment.Left)
CreateColHeader("Plrs", 502, 60, Enum.TextXAlignment.Center)
CreateColHeader("Added", 568, 75, Enum.TextXAlignment.Center)
local RateLabel = Instance.new("TextLabel")
RateLabel.Size = UDim2.new(0, 175, 1, 0)
RateLabel.Position = UDim2.new(1, -186, 0, 0)
RateLabel.BackgroundTransparency = 1
RateLabel.RichText = true
RateLabel.Text = '(0 · 0/m)'
RateLabel.Font = Enum.Font.GothamMedium
RateLabel.TextSize = 12
RateLabel.TextXAlignment = Enum.TextXAlignment.Center
RateLabel.Parent = ColumnBar
local FeedScroll = Instance.new("ScrollingFrame")
FeedScroll.Name = "FeedScroll"
FeedScroll.Size = UDim2.new(1, -8, 1, -90)
FeedScroll.Position = UDim2.new(0, 4, 0, 84)
FeedScroll.BackgroundTransparency = 1
FeedScroll.BorderSizePixel = 0
FeedScroll.ScrollBarThickness = 4
FeedScroll.ScrollBarImageColor3 = Color3.fromRGB(75, 80, 94)
FeedScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
FeedScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
FeedScroll.Parent = MainFrame
local FeedLayout = Instance.new("UIListLayout")
FeedLayout.SortOrder = Enum.SortOrder.LayoutOrder
FeedLayout.Padding = UDim.new(0, 6)
FeedLayout.Parent = FeedScroll
local FeedPadding = Instance.new("UIPadding")
FeedPadding.PaddingTop = UDim.new(0, 4)
FeedPadding.PaddingLeft = UDim.new(0, 8)
FeedPadding.PaddingRight = UDim.new(0, 8)
FeedPadding.PaddingBottom = UDim.new(0, 8)
FeedPadding.Parent = FeedScroll
local EmptyLabel = Instance.new("TextLabel")
EmptyLabel.Size = UDim2.new(1, 0, 0, 120)
EmptyLabel.BackgroundTransparency = 1
EmptyLabel.Text = "Waiting for Secrets (La Grande Combinasion & higher)...\nTip: Drop ohioalert.mp3 into executor workspace for custom alert sound (Right-click Sound to test)"
EmptyLabel.Font = Enum.Font.Gotham
EmptyLabel.TextSize = 12
EmptyLabel.TextColor3 = Color3.fromRGB(105, 110, 125)
EmptyLabel.LayoutOrder = 999999
EmptyLabel.Parent = FeedScroll
local FilterModal = Instance.new("Frame")
FilterModal.Name = "FilterModal"
FilterModal.Size = UDim2.new(0, 330, 0, 370)
FilterModal.Position = UDim2.new(1, -342, 0, 54)
FilterModal.BackgroundColor3 = Color3.fromRGB(18, 19, 24)
FilterModal.BorderSizePixel = 0
FilterModal.Visible = false
FilterModal.ZIndex = 10
FilterModal.Parent = MainFrame
local FilterCorner = Instance.new("UICorner")
FilterCorner.CornerRadius = UDim.new(0, 10)
FilterCorner.Parent = FilterModal
local FilterStroke = Instance.new("UIStroke")
FilterStroke.Color = Color3.fromRGB(58, 62, 74)
FilterStroke.Thickness = 1.2
FilterStroke.Parent = FilterModal
local FilterTitle = Instance.new("TextLabel")
FilterTitle.Size = UDim2.new(1, -24, 0, 36)
FilterTitle.Position = UDim2.new(0, 14, 0, 2)
FilterTitle.BackgroundTransparency = 1
FilterTitle.Text = "Secrets Filter (168 Secrets)"
FilterTitle.Font = Enum.Font.GothamBold
FilterTitle.TextSize = 14
FilterTitle.TextColor3 = Color3.fromRGB(242, 244, 248)
FilterTitle.TextXAlignment = Enum.TextXAlignment.Left
FilterTitle.ZIndex = 11
FilterTitle.Parent = FilterModal
local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -24, 0, 28)
SearchBox.Position = UDim2.new(0, 12, 0, 38)
SearchBox.BackgroundColor3 = Color3.fromRGB(27, 29, 36)
SearchBox.PlaceholderText = "Search secret..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(115, 120, 134)
SearchBox.Text = ""
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.TextColor3 = Color3.fromRGB(235, 238, 245)
SearchBox.ClearTextOnFocus = false
SearchBox.ZIndex = 11
SearchBox.Parent = FilterModal
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 6)
local EnableAllBtn = Instance.new("TextButton")
EnableAllBtn.Size = UDim2.new(0.5, -15, 0, 24)
EnableAllBtn.Position = UDim2.new(0, 12, 0, 72)
EnableAllBtn.BackgroundColor3 = Color3.fromRGB(30, 33, 41)
EnableAllBtn.Text = "Enable All"
EnableAllBtn.Font = Enum.Font.GothamMedium
EnableAllBtn.TextSize = 11
EnableAllBtn.TextColor3 = Color3.fromRGB(74, 222, 128)
EnableAllBtn.ZIndex = 11
EnableAllBtn.Parent = FilterModal
Instance.new("UICorner", EnableAllBtn).CornerRadius = UDim.new(0, 5)
local DisableAllBtn = Instance.new("TextButton")
DisableAllBtn.Size = UDim2.new(0.5, -15, 0, 24)
DisableAllBtn.Position = UDim2.new(0.5, 3, 0, 72)
DisableAllBtn.BackgroundColor3 = Color3.fromRGB(30, 33, 41)
DisableAllBtn.Text = "Disable All"
DisableAllBtn.Font = Enum.Font.GothamMedium
DisableAllBtn.TextSize = 11
DisableAllBtn.TextColor3 = Color3.fromRGB(248, 113, 113)
DisableAllBtn.ZIndex = 11
DisableAllBtn.Parent = FilterModal
Instance.new("UICorner", DisableAllBtn).CornerRadius = UDim.new(0, 5)
local FilterScroll = Instance.new("ScrollingFrame")
FilterScroll.Size = UDim2.new(1, -16, 1, -110)
FilterScroll.Position = UDim2.new(0, 8, 0, 102)
FilterScroll.BackgroundTransparency = 1
FilterScroll.BorderSizePixel = 0
FilterScroll.ScrollBarThickness = 4
FilterScroll.ScrollBarImageColor3 = Color3.fromRGB(70, 74, 85)
FilterScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
FilterScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
FilterScroll.ZIndex = 11
FilterScroll.Parent = FilterModal
local FilterListLayout = Instance.new("UIListLayout")
FilterListLayout.Padding = UDim.new(0, 4)
FilterListLayout.Parent = FilterScroll
local FilterItemButtons = {}
local function RefreshFilterButtons()
for name, data in pairs(FilterItemButtons) do
local isOn = EnabledFilters[name] ~= false
data.toggle.Text = isOn and "ON" or "OFF"
data.toggle.BackgroundColor3 = isOn and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(52, 55, 65)
data.toggle.TextColor3 = isOn and Color3.fromRGB(10, 20, 14) or Color3.fromRGB(165, 170, 182)
data.label.TextColor3 = isOn and Color3.fromRGB(235, 238, 245) or Color3.fromRGB(115, 120, 134)
end
end
local function AddFilterItem(name)
if FilterItemButtons[name] then return end
if EnabledFilters[name] == nil then
EnabledFilters[name] = true
end
local item = Instance.new("Frame")
item.Size = UDim2.new(1, -8, 0, 30)
item.BackgroundColor3 = Color3.fromRGB(25, 27, 33)
item.BorderSizePixel = 0
item.ZIndex = 12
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
lbl.ZIndex = 12
lbl.Parent = item
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0, 44, 0, 20)
toggle.Position = UDim2.new(1, -50, 0.5, -10)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 11
toggle.ZIndex = 12
toggle.Parent = item
Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 5)
toggle.MouseButton1Click:Connect(function()
EnabledFilters[name] = not (EnabledFilters[name] ~= false)
SaveFilters()
RefreshFilterButtons()
end)
FilterItemButtons[name] = { frame = item, label = lbl, toggle = toggle }
RefreshFilterButtons()
end
for idx, name in ipairs(AllowedSecretsList) do
AddFilterItem(name)
end
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
local q = string.lower(SearchBox.Text)
for name, data in pairs(FilterItemButtons) do
data.frame.Visible = (q == "" or string.find(string.lower(name), q, 1, true) ~= nil)
end
end)
EnableAllBtn.MouseButton1Click:Connect(function()
for name, val in pairs(FilterItemButtons) do
EnabledFilters[name] = true
end
SaveFilters()
RefreshFilterButtons()
end)
DisableAllBtn.MouseButton1Click:Connect(function()
for name, val in pairs(FilterItemButtons) do
EnabledFilters[name] = false
end
SaveFilters()
RefreshFilterButtons()
end)
FilterBtn.MouseButton1Click:Connect(function()
FilterModal.Visible = not FilterModal.Visible
end)
local function GetTierStyle(val)
if val >= 200e6 then
return Color3.fromRGB(248, 113, 113), Color3.fromRGB(248, 113, 113)
elseif val >= 50e6 then
return Color3.fromRGB(250, 204, 21), Color3.fromRGB(250, 204, 21)
elseif val >= 10e6 then
return Color3.fromRGB(74, 222, 128), Color3.fromRGB(74, 222, 128)
else
return Color3.fromRGB(220, 224, 232), Color3.fromRGB(90, 96, 115)
end
end
local RowOrderCounter = 0
local function CreateEntryRow(entry)
local rawName = tostring(entry.name or "Unknown")
-- 1. Строгий белый список (от La Grande и выше + мутации)
local matchedBaseName = MatchAllowedSecret(rawName)
if not matchedBaseName then
return
end
-- 2. Проверка в окне Filter
if EnabledFilters[matchedBaseName] == false then
return
end
-- 3. Проверка минимального порога дохода (Min $/s)
local numericFarm = ParseFarmNumeric(entry.farm)
local requiredMin = MinFarmSteps[CurrentMinIndex].val
if numericFarm < requiredMin then
return
end
-- Запись в логи + звуковое оповещение
WriteNotifierLog(entry)
PlayAlertSound()
EmptyLabel.Visible = false
RowOrderCounter = RowOrderCounter - 1
local farmColor, accentColor = GetTierStyle(numericFarm)
local row = Instance.new("Frame")
row.Name = "EntryRow"
row.Size = UDim2.new(1, 0, 0, 44)
row.BackgroundColor3 = Color3.fromRGB(21, 23, 28)
row.BorderSizePixel = 0
row.LayoutOrder = RowOrderCounter
row.ClipsDescendants = true
row.Parent = FeedScroll
local rowCorner = Instance.new("UICorner")
rowCorner.CornerRadius = UDim.new(0, 8)
rowCorner.Parent = row
local rowStroke = Instance.new("UIStroke")
rowStroke.Color = Color3.fromRGB(36, 39, 48)
rowStroke.Thickness = 1
rowStroke.Parent = row
local accentBar = Instance.new("Frame")
accentBar.Size = UDim2.new(0, 3, 1, -12)
accentBar.Position = UDim2.new(0, 4, 0, 6)
accentBar.BackgroundColor3 = accentColor
accentBar.BorderSizePixel = 0
accentBar.Parent = row
Instance.new("UICorner", accentBar).CornerRadius = UDim.new(1, 0)
row.MouseEnter:Connect(function()
TweenObj(row, 0.15, { BackgroundColor3 = Color3.fromRGB(27, 30, 37) })
TweenObj(rowStroke, 0.15, { Color = Color3.fromRGB(62, 67, 82) })
end)
row.MouseLeave:Connect(function()
TweenObj(row, 0.15, { BackgroundColor3 = Color3.fromRGB(21, 23, 28) })
TweenObj(rowStroke, 0.15, { Color = Color3.fromRGB(36, 39, 48) })
end)
local nameLbl = Instance.new("TextLabel")
nameLbl.Size = UDim2.new(0, 172, 1, 0)
nameLbl.Position = UDim2.new(0, 15, 0, 0)
nameLbl.BackgroundTransparency = 1
nameLbl.Text = rawName
nameLbl.Font = Enum.Font.GothamBold
nameLbl.TextSize = 13
nameLbl.TextColor3 = Color3.fromRGB(244, 246, 250)
nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
nameLbl.TextXAlignment = Enum.TextXAlignment.Left
nameLbl.Parent = row
local newBadge = Instance.new("TextLabel")
newBadge.Size = UDim2.new(0, 34, 0, 16)
newBadge.Position = UDim2.new(0, 192, 0.5, -8)
newBadge.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
newBadge.BackgroundTransparency = 0.82
newBadge.Text = "NEW"
newBadge.Font = Enum.Font.GothamBold
newBadge.TextSize = 9
newBadge.TextColor3 = Color3.fromRGB(74, 222, 128)
newBadge.Parent = row
Instance.new("UICorner", newBadge).CornerRadius = UDim.new(0, 4)
local ownerLbl = Instance.new("TextLabel")
ownerLbl.Size = UDim2.new(0, 150, 1, 0)
ownerLbl.Position = UDim2.new(0, 234, 0, 0)
ownerLbl.BackgroundTransparency = 1
ownerLbl.Text = tostring(entry.owner or "Unknown")
ownerLbl.Font = Enum.Font.Gotham
ownerLbl.TextSize = 12
ownerLbl.TextColor3 = Color3.fromRGB(160, 166, 180)
ownerLbl.TextTruncate = Enum.TextTruncate.AtEnd
ownerLbl.TextXAlignment = Enum.TextXAlignment.Left
ownerLbl.Parent = row
local farmLbl = Instance.new("TextLabel")
farmLbl.Size = UDim2.new(0, 95, 1, 0)
farmLbl.Position = UDim2.new(0, 394, 0, 0)
farmLbl.BackgroundTransparency = 1
farmLbl.Text = tostring(entry.farm or "$0/s")
farmLbl.Font = Enum.Font.GothamBold
farmLbl.TextSize = 12
farmLbl.TextColor3 = farmColor
farmLbl.TextXAlignment = Enum.TextXAlignment.Left
farmLbl.Parent = row
local plrsText = tostring(entry.plrs or "?/8")
local curP, maxP = string.match(plrsText, "(%d+)%s*/%s*(%d+)")
local isFull = (curP and maxP and tonumber(curP) >= tonumber(maxP))
local plrsLbl = Instance.new("TextLabel")
plrsLbl.Size = UDim2.new(0, 60, 1, 0)
plrsLbl.Position = UDim2.new(0, 494, 0, 0)
plrsLbl.BackgroundTransparency = 1
plrsLbl.Text = plrsText
plrsLbl.Font = Enum.Font.GothamMedium
plrsLbl.TextSize = 12
plrsLbl.TextColor3 = isFull and Color3.fromRGB(248, 113, 113) or Color3.fromRGB(185, 192, 206)
plrsLbl.TextXAlignment = Enum.TextXAlignment.Center
plrsLbl.Parent = row
local createdAt = tonumber(entry.timestamp) or os.time()
local addedLbl = Instance.new("TextLabel")
addedLbl.Size = UDim2.new(0, 75, 1, 0)
addedLbl.Position = UDim2.new(0, 560, 0, 0)
addedLbl.BackgroundTransparency = 1
addedLbl.Text = math.max(0, os.time() - createdAt) .. "s ago"
addedLbl.Font = Enum.Font.Gotham
addedLbl.TextSize = 12
addedLbl.TextColor3 = Color3.fromRGB(150, 156, 170)
addedLbl.TextXAlignment = Enum.TextXAlignment.Center
addedLbl.Parent = row
local joinBtn = Instance.new("TextButton")
joinBtn.Size = UDim2.new(0, 164, 0, 29)
joinBtn.Position = UDim2.new(1, -174, 0.5, -14.5)
joinBtn.BackgroundColor3 = Color3.fromRGB(224, 227, 234)
joinBtn.Text = "Join"
joinBtn.Font = Enum.Font.GothamBold
joinBtn.TextSize = 13
joinBtn.TextColor3 = Color3.fromRGB(16, 18, 22)
joinBtn.AutoButtonColor = false
joinBtn.Parent = row
local joinCorner = Instance.new("UICorner")
joinCorner.CornerRadius = UDim.new(0, 7)
joinCorner.Parent = joinBtn
joinBtn.MouseEnter:Connect(function()
TweenObj(joinBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(255, 255, 255) })
end)
joinBtn.MouseLeave:Connect(function()
if joinBtn.Text == "Join" then
TweenObj(joinBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(224, 227, 234) })
end
end)
local targetPlaceId = tonumber(entry.placeId) or game.PlaceId
local targetJobId = tostring(entry.jobId or "")
joinBtn.MouseButton1Click:Connect(function()
if targetJobId == "" then
joinBtn.Text = "No JobId"
task.wait(1)
joinBtn.Text = "Join"
return
end
joinBtn.Text = "Launching..."
TweenObj(joinBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(74, 222, 128) })
TriggerBridgeJoin(targetPlaceId, targetJobId)
end)
joinBtn.MouseButton2Click:Connect(function()
if setclipboard and targetJobId ~= "" then
setclipboard("roblox://placeId=" .. tostring(targetPlaceId) .. "&gameInstanceId=" .. tostring(targetJobId))
joinBtn.Text = "Link Copied!"
task.delay(1.2, function()
if joinBtn and joinBtn.Parent then
joinBtn.Text = "Join"
end
end)
end
end)
table.insert(ActiveRows, {
frame = row,
addedLbl = addedLbl,
newBadge = newBadge,
createdAt = createdAt
})
TotalFound = TotalFound + 1
table.insert(RecentTimestamps, os.time())
if #ActiveRows > Config.MaxRows then
local oldest = table.remove(ActiveRows, 1)
if oldest and oldest.frame then
oldest.frame:Destroy()
end
end
-- Если включён Auto-Join и на сервере есть свободное место (не 8/8) — заходим сразу
if AutoJoinEnabled and not isFull and targetJobId ~= "" then
joinBtn.Text = "Auto-Joining..."
TweenObj(joinBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(74, 222, 128) })
TriggerBridgeJoin(targetPlaceId, targetJobId)
end
end
ClearBtn.MouseButton1Click:Connect(function()
for idx, item in ipairs(ActiveRows) do
if item.frame then
item.frame:Destroy()
end
end
ActiveRows = {}
EmptyLabel.Visible = true
end)
task.spawn(function()
while ScreenGui and ScreenGui.Parent do
local now = os.time()
for idx, item in ipairs(ActiveRows) do
local diff = math.max(0, now - item.createdAt)
if item.addedLbl and item.addedLbl.Parent then
item.addedLbl.Text = diff .. "s ago"
end
if item.newBadge and item.newBadge.Parent and diff > 10 then
item.newBadge.Visible = false
end
end
local validTimes = {}
for idx, t in ipairs(RecentTimestamps) do
if (now - t) <= 60 then
table.insert(validTimes, t)
end
end
RecentTimestamps = validTimes
RateLabel.Text = string.format(
'(%d · %d/m)',
TotalFound,
#RecentTimestamps
)
task.wait(1)
end
end)
task.spawn(function()
while ScreenGui and ScreenGui.Parent do
if IsConnected and readfile and isfile and isfile(Config.FeedFile) then
local ok, raw = pcall(function()
return readfile(Config.FeedFile)
end)
if ok and raw and raw ~= "" then
local parsedOk, list = pcall(function()
return HttpService:JSONDecode(raw)
end)
if parsedOk and type(list) == "table" then
for idx, item in ipairs(list) do
local uid = tostring(item.id or (tostring(item.jobId) .. "-" .. tostring(item.name)))
if not SeenIds[uid] then
SeenIds[uid] = true
CreateEntryRow(item)
end
end
end
end
end
task.wait(Config.PollRate)
end
end)
