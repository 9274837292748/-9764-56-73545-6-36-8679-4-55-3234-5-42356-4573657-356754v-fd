local KDV_RAW="https://raw.githubusercontent.com/AstraOutlight/storage/main/"

if isfolder and not isfolder("KDV3") then
makefolder("KDV3")
end
local Occasions="Halloween"
if not isfolder("KRYSTALDANCE") then
makefolder("KRYSTALDANCE")
end
local KDV3 = game:GetService("CoreGui")
if KDV3:FindFirstChild("KRYSTALDANCE") then
KDV3.KRYSTALDANCE:Destroy()
end
local function notify(text,dur)
local Notify=game:GetService("StarterGui")
Notify:SetCore("SendNotification",{
Title="Krystal Dance V3";
Text=text;
Duration=5 or dur})
end
local ws=game.Workspace
if ws:FindFirstChild("full") then
ws.full:Destroy()
end
local Global = (getgenv and getgenv()) or shared
loadstring(game:HttpGet(KDV_RAW.."kdv3/deps/FunctionPack.lua"))()
local function choot(msg)
game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(msg)
end
local ScreenGui = Instance.new("ScreenGui",KDV3)
ScreenGui.Name ="KRYSTALDANCE"
local ui = Instance.new("Frame",ScreenGui)
local title = Instance.new("TextLabel")
local Frame = Instance.new("Frame")
local REANIMATE = Instance.new("TextButton",ui)
local Run1 = Instance.new("TextButton")
local Stop1 = Instance.new("TextButton",ui)
local ced = Instance.new("TextLabel")
local Show =Instance.new("TextButton")
local corner=Instance.new("UICorner",ui)
local corner1=Instance.new("UICorner",Run1)
corner2=Instance.new("UICorner",Stop1)
corner3=Instance.new("UICorner",Show)
corner4=Instance.new("UICorner",REANIMATE)
corner5=Instance.new("UICorner",DANCEINFO)
corner4=Instance.new("UICorner",Enable)
local CurrentFrame=Instance.new("Frame",ScreenGui)
local Stroke=Instance.new("UIStroke",CurrentFrame)
local Corner=Instance.new("UICorner",CurrentFrame)
Stroke.Thickness=3
Stroke.Transparency=.65
local CurrentPage=Instance.new("TextLabel",CurrentFrame)
local Page=Instance.new("TextLabel",CurrentFrame)
local CurrentKey=Instance.new("TextLabel",CurrentFrame)
local Key=Instance.new("TextLabel",CurrentFrame)
local DanceInfo=Instance.new("TextLabel",CurrentFrame)
local Dance=Instance.new("TextLabel",CurrentFrame)
local Credits=Instance.new("TextLabel",CurrentFrame)

local KDVReanimateMethod="Cool Reanimate"
local KDVReanimateOptions={"Cool Reanimate","Yuni Limb"}
local KDVReanimateIndex=1

ui.Name="ui"
ui.Active=true
ui.Size=UDim2.fromOffset(400,300)
ui.Position=UDim2.new(.5,-200,.5,-150)
ui.BackgroundColor3=Color3.fromRGB(38,38,38)
ui.BorderSizePixel=0
ui.ClipsDescendants=false
for _,child in ipairs(ui:GetChildren()) do
if child:IsA("UICorner") then child:Destroy() end
end
local uiRadius=Instance.new("UICorner")
uiRadius.CornerRadius=UDim.new(0,4)
uiRadius.Parent=ui
local uiStroke=Instance.new("UIStroke")
uiStroke.Color=Color3.fromRGB(86,86,86)
uiStroke.Thickness=1
uiStroke.Parent=ui

local function panelLabel(object,text,size,color)
object.BackgroundTransparency=1
object.BorderSizePixel=0
object.Text=text
object.Font=Enum.Font.Sarpanch
object.TextSize=size
object.TextColor3=color
object.TextScaled=false
object.TextWrapped=false
object.TextXAlignment=Enum.TextXAlignment.Left
end
local function panelButton(object,text)
object.Text=text
object.Font=Enum.Font.Sarpanch
object.TextSize=15
object.TextScaled=false
object.TextWrapped=false
object.TextColor3=Color3.fromRGB(240,242,247)
object.BackgroundColor3=Color3.fromRGB(79,79,79)
object.BorderSizePixel=0
for _,child in ipairs(object:GetChildren()) do
if child:IsA("UICorner") then child:Destroy() end
end
local stroke=Instance.new("UIStroke")
stroke.Color=Color3.fromRGB(86,86,86)
stroke.Thickness=1
stroke.Parent=object
local radius=Instance.new("UICorner")
radius.CornerRadius=UDim.new(0,5)
radius.Parent=object
end

title.Parent=ui
title.Name="Header"
panelLabel(title,"KRYSTAL DANCE  /  V3",17,Color3.fromRGB(240,242,247))
title.Position=UDim2.fromOffset(16,12)
title.Size=UDim2.new(1,-90,0,32)
title.Active=true
title.RichText=true
title.Text="<i><b>Krystal Dance</b></i>  /  V3"
local version=Instance.new("TextLabel")
version.Parent=ui
panelLabel(version,"V3",12,Color3.fromRGB(180,180,180))
version.TextXAlignment=Enum.TextXAlignment.Right
version.Position=UDim2.new(1,-56,0,18)
version.Size=UDim2.fromOffset(40,20)
version.Visible=false

Frame.Parent=ui
Frame.Name="HeaderDivider"
Frame.BackgroundColor3=Color3.fromRGB(86,86,86)
Frame.BorderSizePixel=0
Frame.Position=UDim2.fromOffset(16,53)
Frame.Size=UDim2.new(1,-32,0,1)

local EngineLabel=Instance.new("TextLabel")
EngineLabel.Parent=ui
EngineLabel.Name="ReanimateMethodLabel"
panelLabel(EngineLabel,"REANIMATION METHOD",14,Color3.fromRGB(200,200,200))
EngineLabel.Position=UDim2.fromOffset(16,71)
EngineLabel.Size=UDim2.new(1,-32,0,19)

local EngineButton=Instance.new("TextButton")
EngineButton.Parent=ui
EngineButton.Name="ReanimateMethodSelector"
panelButton(EngineButton,"COOL REANIMATE")
EngineButton.TextXAlignment=Enum.TextXAlignment.Left
EngineButton.Position=UDim2.fromOffset(16,101)
EngineButton.Size=UDim2.new(1,-32,0,42)

local methodText=Instance.new("TextLabel")
methodText.Parent=EngineButton
panelLabel(methodText,"COOL REANIMATE",15,Color3.fromRGB(240,242,247))
methodText.Position=UDim2.fromOffset(12,0)
methodText.Size=UDim2.new(1,-48,1,0)
local methodArrow=Instance.new("TextLabel")
methodArrow.Parent=EngineButton
panelLabel(methodArrow,"▼",15,Color3.fromRGB(240,242,247))
methodArrow.TextXAlignment=Enum.TextXAlignment.Center
methodArrow.Position=UDim2.new(1,-32,0,0)
methodArrow.Size=UDim2.fromOffset(28,42)
EngineButton.Text=""

local methodMenu=Instance.new("Frame")
methodMenu.Name="MethodMenu"
methodMenu.Parent=ScreenGui
methodMenu.BackgroundColor3=Color3.fromRGB(29,29,29)
methodMenu.BorderSizePixel=0
methodMenu.Size=UDim2.fromOffset(368,92)
methodMenu.Visible=false
methodMenu.ZIndex=100
methodMenu.ClipsDescendants=true
local methodMenuCorner=Instance.new("UICorner")
methodMenuCorner.CornerRadius=UDim.new(0,5)
methodMenuCorner.Parent=methodMenu
local methodMenuStroke=Instance.new("UIStroke")
methodMenuStroke.Color=Color3.fromRGB(86,86,86)
methodMenuStroke.Thickness=1
methodMenuStroke.Parent=methodMenu
local methodMenuPadding=Instance.new("UIPadding")
methodMenuPadding.PaddingTop=UDim.new(0,5)
methodMenuPadding.PaddingBottom=UDim.new(0,5)
methodMenuPadding.PaddingLeft=UDim.new(0,5)
methodMenuPadding.PaddingRight=UDim.new(0,5)
methodMenuPadding.Parent=methodMenu
local methodMenuLayout=Instance.new("UIListLayout")
methodMenuLayout.FillDirection=Enum.FillDirection.Vertical
methodMenuLayout.SortOrder=Enum.SortOrder.LayoutOrder
methodMenuLayout.Padding=UDim.new(0,4)
methodMenuLayout.Parent=methodMenu
local function closeMethodMenu()
methodMenu.Visible=false
methodArrow.Text="▼"
end
local function placeMethodMenu()
local p=EngineButton.AbsolutePosition
local sz=EngineButton.AbsoluteSize
methodMenu.Position=UDim2.fromOffset(p.X,p.Y+sz.Y+3)
methodMenu.Size=UDim2.fromOffset(sz.X,92)
end
for i,name in ipairs(KDVReanimateOptions) do
local option=Instance.new("TextButton")
option.Name="Option"..i
option.Parent=methodMenu
option.LayoutOrder=i
option.Size=UDim2.new(1,0,0,39)
option.BackgroundColor3=Color3.fromRGB(79,79,79)
option.BackgroundTransparency=0
option.BorderSizePixel=0
option.AutoButtonColor=true
option.Text="  "..name:upper()
option.TextXAlignment=Enum.TextXAlignment.Left
option.TextYAlignment=Enum.TextYAlignment.Center
option.TextColor3=Color3.fromRGB(240,242,247)
option.Font=Enum.Font.Sarpanch
option.TextSize=16
option.TextScaled=false
option.ZIndex=101
local optionCorner=Instance.new("UICorner")
optionCorner.CornerRadius=UDim.new(0,5)
optionCorner.Parent=option
option.MouseButton1Click:Connect(function()
KDVReanimateIndex=i
KDVReanimateMethod=name
methodText.Text=name:upper()
closeMethodMenu()
end)
end
EngineButton.MouseButton1Click:Connect(function()
if methodMenu.Visible then
closeMethodMenu()
else
placeMethodMenu()
methodMenu.Visible=true
methodArrow.Text="▲"
end
end)
ui:GetPropertyChangedSignal("Position"):Connect(function()
if methodMenu.Visible then placeMethodMenu() end
end)
EngineButton:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if methodMenu.Visible then placeMethodMenu() end
end)
game:GetService("UserInputService").InputBegan:Connect(function(input)
if not methodMenu.Visible then return end
if input.UserInputType~=Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.Touch then return end
local pos=input.Position
local menuPos=methodMenu.AbsolutePosition
local menuSize=methodMenu.AbsoluteSize
local buttonPos=EngineButton.AbsolutePosition
local buttonSize=EngineButton.AbsoluteSize
local insideMenu=pos.X>=menuPos.X and pos.X<=menuPos.X+menuSize.X and pos.Y>=menuPos.Y and pos.Y<=menuPos.Y+menuSize.Y
local insideButton=pos.X>=buttonPos.X and pos.X<=buttonPos.X+buttonSize.X and pos.Y>=buttonPos.Y and pos.Y<=buttonPos.Y+buttonSize.Y
if not insideMenu and not insideButton then closeMethodMenu() end
end)

REANIMATE.Name="Reanimate"
panelButton(REANIMATE,"REANIMATE")
REANIMATE.BackgroundColor3=Color3.fromRGB(110,110,110)
REANIMATE.Position=UDim2.fromOffset(16,160)
REANIMATE.Size=UDim2.new(1,-32,0,44)

Run1.Parent=ui
Run1.Name="Run"
panelButton(Run1,"RUN")
Run1.Position=UDim2.fromOffset(16,214)
Run1.Size=UDim2.new(.5,-22,0,42)
Stop1.Name="Stop"
panelButton(Stop1,"STOP")
Stop1.Position=UDim2.new(.5,6,0,214)
Stop1.Size=UDim2.new(.5,-22,0,42)

ced.Parent=ui
ced.Name="Status"
ced.Visible=false
panelLabel(ced,"READY  /  SELECT A METHOD",13,Color3.fromRGB(210,210,210))
ced.Position=UDim2.fromOffset(16,267)
ced.Size=UDim2.new(1,-32,0,18)

Show.Parent=ScreenGui
Show.Name="ToggleKDV3"
panelButton(Show,"HIDE")
Show.Size=UDim2.fromOffset(152,36)
Show.Position=UDim2.new(0,12,.5,-78)
Show.ZIndex=20

local isPanelHidden=false
Show.MouseButton1Click:Connect(function()
isPanelHidden=not isPanelHidden
ui.Visible=not isPanelHidden
Show.Text=isPanelHidden and "SHOW" or "HIDE"
end)

local dragging=false
local dragStart
local startPosition
local UserInputService=game:GetService("UserInputService")
title.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
dragging=true
dragStart=input.Position
startPosition=ui.Position
input.Changed:Connect(function()
if input.UserInputState==Enum.UserInputState.End then dragging=false end
end)
end
end)
UserInputService.InputChanged:Connect(function(input)
if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
local delta=input.Position-dragStart
ui.Position=UDim2.new(startPosition.X.Scale,startPosition.X.Offset+delta.X,startPosition.Y.Scale,startPosition.Y.Offset+delta.Y)
end
end)

CurrentFrame.Size=UDim2.new(0.26572, 0, 0.16564, 0);
CurrentFrame.Name=[[Current]]
CurrentFrame.Position=UDim2.new(0.385, 0, 1, 0);
CurrentFrame.BackgroundColor3=Color3.fromRGB(50,50,50)
CurrentFrame.BackgroundTransparency=.55

CurrentPage.Text=[[Page:]]
CurrentPage.Font=[[Arcade]]
CurrentPage.TextColor3=Color3.new(255,255,255)
CurrentPage.BackgroundTransparency=1
CurrentPage.Size=UDim2.new(0.2, 0, 0.59259, 0)
CurrentPage.Position=UDim2.new(0.01429, 0, 0, 0)
CurrentPage.TextSize=11
CurrentPage.Name=[[CurrentPage]]

Page.Text=[[1]]
Page.Font=[[Arcade]]
Page.BackgroundTransparency=1
Page.TextSize=18
Page.TextColor3=Color3.new(255,255,255)
Page.Size=UDim2.new(0.2, 0, 0.33333, 0)
Page.Position=UDim2.new(0.22857, 0, 0.11111, 0)
Page.Name=[[CurrentPage]]

CurrentKey.Text=[[Key:]]
CurrentKey.Font=[[Arcade]]
CurrentKey.Size=UDim2.new(0.2, 0, 0.33333, 0)
CurrentKey.TextColor3=Color3.new(255,255,255)
CurrentKey.BackgroundTransparency=1
CurrentKey.Position=UDim2.new(0.53571, 0, 0.12963, 0)
CurrentKey.TextSize=11
CurrentKey.Name=[[CurrentKey]]

Key.Text=[[None]]
Key.Font=[[Arcade]]
Key.BackgroundTransparency=1
Key.TextColor3=Color3.new(255,255,255)
Key.TextSize=18
Key.Size=UDim2.new(0.2, 0, 0.33333, 0)
Key.Position=UDim2.new(0.75, 0, 0.11111, 0)
Key.Name=[[Mode]]

DanceInfo.Text=[[Dance:]]
DanceInfo.Font=[[Arcade]]
DanceInfo.BackgroundTransparency=1
DanceInfo.TextColor3=Color3.new(255,255,255)
DanceInfo.TextSize=11
DanceInfo.Size=UDim2.new(0.2, 0, 0.3, 0)
DanceInfo.Position=UDim2.new(0, 0, 0.55556, 0)
DanceInfo.Name=[[PressedKey]]

Dance.Text=[[None]]
Dance.Font=[[Arcade]]
Dance.BackgroundTransparency=1
Dance.TextSize=10.5
Dance.TextColor3=Color3.new(255,255,255)
Dance.Size=UDim2.new(0.2, 0, 0.33333, 0)
Dance.Position=UDim2.new(0.310, 0, 0.55556, 0)

Credits.Text=[[Love By Xyris]]
Credits.Font=[[Fantasy]]
Credits.TextColor3=Color3.new(255,255,255)
Credits.BackgroundTransparency=1
Credits.TextSize=11
Credits.Size=UDim2.new(0.4, 0, 0.37037, 0)
Credits.Position=UDim2.new(0, 125, 0.56, 0);
Credits.Name=[[Credits]]
ui.Visible=true
local originalUIPosition = ui.Position
local isTweening = false
Show.MouseButton1Click:Connect(function()
if isTweening then return end

isTweening = true
isenabled = not isenabled

if isenabled then
local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tween = game:GetService("TweenService"):Create(ui, tweenInfo, {Position = UDim2.new(1.5, 0, originalUIPosition.Y.Scale, originalUIPosition.Y.Offset)})
tween:Play()
Show.Text = "Enable"

tween.Completed:Connect(function()
ui.Visible = false
isTweening = false
end)
else
ui.Visible = true
local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tween = game:GetService("TweenService"):Create(ui, tweenInfo, {Position = originalUIPosition})
tween:Play()
Show.Text = "Disable"

tween.Completed:Connect(function()
isTweening = false
end)
end
end)

local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tween = game:GetService("TweenService"):Create(Show, tweenInfo, {Position = UDim2.new(0, 0, .50, 0)})
tween:Play()

local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local savedPosition = nil
local lp=Players.LocalPlayer
local function savePosition()
local character = lp.Character or lp.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
savedPosition = humanoidRootPart.Position
end

local function teleportToSavedSpot()
if savedPosition then
local character = lp.Character or lp.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
humanoidRootPart.CFrame = CFrame.new(savedPosition)
savedPosition = nil
end
end
local function charespawn()
local character = localPlayer.Character
if character then
 savePosition()
local humanoid = character:FindFirstChildOfClass("Humanoid")
if humanoid then
humanoid.Health = 0
else
character:BreakJoints()
end
end
lp.CharacterAdded:Wait()
wait(4)
teleportToSavedSpot()
wait(2)
teleportToSavedSpot()
wait(.1)
teleportToSavedSpot()
wait(.1)
teleportToSavedSpot()
wait(.1)
teleportToSavedSpot()
wait(.1)
teleportToSavedSpot()
wait(.1)
teleportToSavedSpot()
end









































































local delfile = delfile or function(path)
if isfile and isfile(path) then
pcall(function()
if syn and syn.io then
syn.io.remove(path)
else
writefile(path, "")
end
end)
end
end





local ALLOWPROTECTION=true
local ALLOWPROTECTION1=false











local Place = game.placeId
local REANIMATION = false
local REANIMATED = false
local REANIMATED_CHARACTER = nil
local KDVYuniReanimator=nil

local function IsReanimated()
local character = (KDVReanimateMethod~="Cool Reanimate" and KDVYuniReanimator and KDVYuniReanimator.Character) or game:GetService("Players").LocalPlayer.Character

if not REANIMATED then
return false
end

if not character or character ~= REANIMATED_CHARACTER or not character.Parent then
REANIMATED = false
REANIMATED_CHARACTER = nil
return false
end

local humanoid = character:FindFirstChildOfClass("Humanoid")
if not humanoid or humanoid.Health <= 0 then
REANIMATED = false
REANIMATED_CHARACTER = nil
return false
end

return true
end

local function Backup()
if REANIMATION then
return false
end

if IsReanimated() then
return true
end

REANIMATION = true

if KDVReanimateMethod=="Yuni Limb" then
local method="Limb"
local ok,err=pcall(function()
if not KDVYuniReanimator then
local source=game:HttpGet(KDV_RAW.."kdv3/YuniReanimate.lua")
source=source:gsub("^%s*```[^\n]*\n", ""):gsub("\n%s*```%s*$", "")
local compiled,compileError=loadstring(source)
if not compiled then error("Yuni Limb source compilation failed: "..tostring(compileError)) end
KDVYuniReanimator=compiled()
end
KDVYuniReanimator.Start({ReanimType=method,RootPos=3,OverrideCamera=true,SmoothCam=true,FloatOnVoid=true,Shiftlock=true,AntiFling=true})
end)
REANIMATION=false
if not ok then
warn("[KDV3] Yuni "..method.." failed:",err)
notify("Yuni "..method.." failed - check console and install files")
return false
end
local rig=KDVYuniReanimator.Character
if not rig or not rig.Parent then
notify("Yuni reanimator did not create a rig")
return false
end
REANIMATED=true
REANIMATED_CHARACTER=rig
return true
end

if not game:IsLoaded() then
game.Loaded:Wait()
end

local ok, err = pcall(function()
loadstring(game:HttpGet(KDV_RAW.."kdv3/deps/Cool-Reanimate.lua"))()
end)

REANIMATION = false

if not ok then
REANIMATED = false
REANIMATED_CHARACTER = nil
warn("[KDV3] Cool-Reanimate failed:", err)
notify("Reanimate failed - check console")
return false
end

task.wait(0.35)

local character = game:GetService("Players").LocalPlayer.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")

if not character or not character.Parent or not humanoid then
REANIMATED = false
REANIMATED_CHARACTER = nil
notify("Reanimate did not create a usable rig")
return false
end

REANIMATED = true
REANIMATED_CHARACTER = character
return true
end

REANIMATE.MouseButton1Click:Connect(function()
if REANIMATION then
return notify("Reanimating")
end

if IsReanimated() then
return notify("Already reanimated")
end

if Backup() then
Run1.Visible = true
ced.Text="●  REANIMATED  /  "..KDVReanimateMethod:upper()
notify("Reanimated")
end
end)

function respawn()
local ws=game.Workspace
local char=game.Players.LocalPlayer.Character
local newChar = Instance.new("Model")
newChar.Parent = workspace
newChar.Name="AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
if char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid"):ChangeState(15) end
char:ClearAllChildren()
game.Players.LocalPlayer.Character = newChar
if ws then
dele=ws:WaitForChild(char.Name)
if dele then
dele:Destroy()
end
end
game.Players.LocalPlayer.Character = char
wait(.1)
newChar:Destroy()
end
local function forceRespawn()
local player = game:GetService("Players").LocalPlayer
if player.Character then
player.Character:BreakJoints()
end
wait(0.5)
player:LoadCharacter()
end


local full = game:GetObjects("rbxassetid://107495486817639")[1]:Clone()
full.Parent = game:GetService("Workspace")
local fallback = game:GetObjects("rbxassetid://117971041844492")[1]:FindFirstChildOfClass("KeyframeSequence")
fallback.Parent = full

local function loadlocalasset(id)
    id = tostring(id):gsub("^rbxassetid://", "")
    local asset = full:FindFirstChild(id)
    if not asset then
        warn("[KDV3] Missing bundled animation:", id, "using fallback")
        asset = fallback
    end
    return asset:Clone()
end


local danceCache = {}
local ASTRA_STORAGE_RAW = KDV_RAW..""

local function EncodeDancePath(value)
return (tostring(value):gsub("([^%w%-_%.~])", function(char)
return string.format("%%%02X", string.byte(char))
end))
end

local function IsUsableDanceSource(source)
if type(source) ~= "string" or #source == 0 then
return false
end

local lowered = string.lower(source:sub(1, 256))
if lowered:find("404: not found", 1, true)
or lowered:find("<!doctype", 1, true)
or lowered:find("<html", 1, true) then
return false
end

return true
end

local function GetDanceSource(danceName, url)
local attempts = {}
local seen = {}

local function addAttempt(candidate)
if candidate and candidate ~= "" and not seen[candidate] then
seen[candidate] = true
table.insert(attempts, candidate)
end
end

local names = {
tostring(danceName or ""),
string.lower(tostring(danceName or ""))
}

for _,name in ipairs(names) do
if name ~= "" then
addAttempt(ASTRA_STORAGE_RAW .. EncodeDancePath(name))
if not string.lower(name):match("%.lua$") then
addAttempt(ASTRA_STORAGE_RAW .. EncodeDancePath(name .. ".lua"))
end
end
end

if url and url ~= "" and url ~= "None" then
addAttempt(url)

local decoded = string.gsub(url, "%%20", " ")
local encoded = string.gsub(url, " ", "%%20")
if decoded ~= url then addAttempt(decoded) end
if encoded ~= url and encoded ~= decoded then addAttempt(encoded) end
end

local lastError = "dance not found"

for _,attempt in ipairs(attempts) do
local success,result = pcall(function()
return game:HttpGet(attempt)
end)

if success and IsUsableDanceSource(result) then
local loader = loadstring(result)
if loader then
return result, attempt
end
end

if not success then
lastError = tostring(result)
end
end

error(lastError or "Failed to download dance")
end

local function AddDance(Name, ScriptUrl)
local filePath = "KRYSTALDANCE/"..Name
if isfile(filePath) then
local success, danceData = pcall(function()
return loadstring(readfile(filePath))()
end)

if success and danceData then
if danceData:IsA("KeyframeSequence") then
local newDance = danceData:Clone()
newDance.Name = Name
newDance.Parent = full
print("Loaded from storage: "..Name)
return newDance
else
notify("Saved dance doesn't return KeyframeSequence: "..Name)
end
else
notify("Failed to load saved dance: "..Name.." - "..tostring(danceData))
end
end
notify("Downloading dance: "..Name)
local success, danceData, source = pcall(function()
local downloaded = GetDanceSource(Name, ScriptUrl)
local loader, loadError = loadstring(downloaded)
if not loader then error(loadError) end
return loader(), downloaded
end)

if success and danceData then
if danceData:IsA("KeyframeSequence") then
local newDance = danceData:Clone()
newDance.Name = Name
newDance.Parent = full
notify("Loaded: "..Name)
writefile(filePath, source)
return newDance
else
notify("Dance doesn't return KeyframeSequence: "..Name)
return nil
end
else
notify("Failed to load dance: "..Name.." - "..tostring(danceData))
return nil
end
end

local danceCache = {}
local function LoadDance(danceName, scriptUrl)
if danceCache[danceName] then
return danceCache[danceName]
end

local dance = AddDance(danceName, scriptUrl)
if dance then
danceCache[danceName] = dance
end
return dance
end

local timeposcur = 0
local ss=game:GetService("RunService")
if ss:FindFirstChild("BGM") then
ss.BGM:Destroy()
end
if ss:FindFirstChild("Dance") then
ss.Dance:Destroy()
end
local sound69 = Instance.new("Sound",ss)
local Playsound = Instance.new("Sound",ss)
Playsound.Name = "BGM"
Playsound.Volume = .75
Playsound.Looped = true
Playsound.Parent = game:GetService("RunService")
sound69.Looped = true
sound69.Name = "Dance"
sound69.Playing = true
sound69.Volume = .75
local exploit = "shitsploit"
pcall(function()
exploit = getexecutorname()
end)
local customasset = function(id)
if exploit ~= "CaetSploit" then
idwithoutthatbit= string.gsub(id,"KDV3/","")
if not isfile(id) then
 writefile(id,game:HttpGet(KDV_RAW..""..(idwithoutthatbit:gsub(" ","%%20"))))
end
 repeat task.wait() until isfile(id)
end
local s = Instance.new("Sound")
s.Parent =game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
s.SoundId = getcustomasset(id)
task.spawn(function()
task.wait(1)
s:Destroy()
end)
return s.SoundId
end



local function EncodeUrlComponent(value)
return (tostring(value):gsub("([^%w%-_%.~])", function(char)
return string.format("%%%02X", string.byte(char))
end))
end

local function IsValidAudioData(data)
if type(data) ~= "string" or #data < 64 then
return false
end
local start = string.lower(data:sub(1, 256))
if start:find("<!doctype", 1, true) or start:find("<html", 1, true) or start:find("github", 1, true) and start:find("<", 1, true) then
return false
end
return true
end

local function GetAudioCandidates(file)
local names = {}
local seenNames = {}
local function addName(name)
if name and name ~= "" and not seenNames[name] then
seenNames[name] = true
names[#names + 1] = name
end
end
addName(file)
addName(string.lower(file))
addName((file:gsub("_", " ")))
addName(string.lower(file:gsub("_", " ")))

local urls = {}
local seenUrls = {}
local function addUrl(url)
if not seenUrls[url] then
seenUrls[url] = true
urls[#urls + 1] = url
end
end
for _, name in ipairs(names) do
local encoded = EncodeUrlComponent(name)

addUrl(KDV_RAW.."" .. encoded)
addUrl(KDV_RAW.."yuni/" .. encoded)
addUrl("https://github.com/AstraOutlight/storage/raw/refs/heads/main/" .. encoded)

addUrl(KDV_RAW.."" .. encoded)
addUrl(KDV_RAW.."" .. encoded)
addUrl(KDV_RAW.."" .. encoded)

end
return urls
end

local function DownloadAudioData(file)
local lastError = "audio not found"
for _, url in ipairs(GetAudioCandidates(file)) do
local ok, data = pcall(function()
return game:HttpGet(url)
end)
if ok and IsValidAudioData(data) then
return data, url
end
if not ok then
lastError = tostring(data)
end
end
return nil, lastError
end

local validAudioFiles = {
"Sphere.mp3",
"rat.mp3",
"FunkedUp.mp3",
"Assumptions.mp3",
"Egypt.mp3",
"DO THE FLOP.mp3",
"caramell.mp3",
"Heel.mp3",
"gangnamm.mp3",
"Monkey.mp3",
"dancingin.mp3",
"dr.wav",
"griddy.mp3",
"lux.ogg",
"kazot.mp3",
"Domino.mp3",
"Liar.mp3",
"Mesmerizer.mp3",
"Box.mp3",
"Static.mp3",
"Prism.mp3",
"Headlock.mp3",
"TUCA DONKA.mp3",
"Break.mp3",
"XO.mp3",
"Soda.mp3",
"LoveForU.mp3",
"assum.mp3",
"balls.mp3",
"Distraction.mp3",
"ItBurns.mp3",
"chronoshift.mp3",
"KeepUp.mp3",
"Boombox.mp3",
"bloodpop.mp3",
"leftright.mp3",
"heavylove.mp3",
"Million.mp3",
"Bjean.mp3",
"Savor.mp3",
"Yamero.mp3",
"InternetAngel.mp3",
"CLUB PENGUIN DANCE.mp3",
"Runaway.mp3",
"MioHonda.mp3",
"Firework.mp3",
"C14.mp3",
"Slickback.mp3",
"Doodle.mp3",
"Goat.mp3",
"Bumblebee.mp3",
"Stock.mp3",
"Shuba Duck.mp3",
"Lemon.mp3",
"Birdbrain2.mp3",
"Fein.mp3",
"Popipo.mp3",
"Pickup.mp3",
"Billy.mp3",
"rotten.mp3",
"Spooky.mp3",
"JK.mp3",
"Flexworks.mp3",
"Unlockit.mp3",
"Insanity.mp3",
"Cafeteria.mp3",
"Tenna.mp3",
"Suki.mp3",
"CrissCross.mp3",
"Dare.mp3",
"Lagtrain.mp3",
"SmoothMoves.mp3",
"brain.mp3",
"espresso.mp3",
"rakuten.mp3",
"tort.mp3",
"TakeDown.mp3",
"Side Shuffle.mp3",
"Rambunctious.mp3",
"Electro Swing.mp3",
"Crank.mp3",
"Apple Pen.mp3",
"Igaku2.mp3",
"Down.mp3",
"Kemusan.mp3",
"Guli.mp3",
"ImOk.mp3",
"Spamton.mp3",
"Sit.mp3",
"Results.mp3",
"Yell.mp3",
"Yell1.mp3",
"Pixelation.mp3",
"Yell2.mp3",
"Touch.mp3",
"Lonely.mp3",
"whateverlike.mp3",
"matchmaker.mp3",
"faster.ogg",
"Metro.mp3",
"Jumpstyle.mp3",
"Invincible.mp3",
"CrackDown.mp3",
"CyberBop.mp3",
"BrickBattler.mp3",
"BreakDance2005.mp3",
"BreakDance.mp3",
"CrackDown.mp3",
"Halloween.mp3",
"TANOC.mp3",
"Shiawase.mp3",
"Tf2.mp3",
"Smug.mp3",
"Wait2.mp3",
"Livesey.mp3",
"Pokedance.mp3",
"Slash.mp3",
"GetDown.mp3",
"SpokenFor.mp3",
"EVG.mp3",
"cortisol.mp3",
"RetryNow.mp3",
"Cry For Me.mp3",
"Looping.mp3",
"Looping 2.mp3",
"Looping4.mp3",
"avgn.mp3",
"catchmyheart.mp3",
"psychoteddy.mp3",
"HaiYorokonde.mp3",
"JungJustice.mp3",
"Streetcat.mp3",
"FUKKIRETA.mp3",
"PonPon.mp3",
"lordverity.mp3",

}


local function DanceAsset(file)
local filePath = "KDV3/"..file
if isfile(filePath) then
local fileSize = 0
pcall(function()
fileSize = #readfile(filePath)
end)
if fileSize < 1 then
notify("Redownloading corrupted audio: " .. file)
delfile(filePath)
end
end

if not isfile(filePath) then
notify("Downloading Audio: " .. file)
local data, source = DownloadAudioData(file)
if not data then
notify("Failed to download audio: " .. file .. " - " .. tostring(source))
return ""
end
local success, errorMsg = pcall(function()
writefile(filePath, data)
end)
if not success then
notify("Failed to save audio: " .. file .. " - " .. tostring(errorMsg))
return ""
end
notify("Downloaded Audio: " .. file)
end
if isfile(filePath) then
local fileSize = 0
pcall(function()
fileSize = #readfile(filePath)
end)
if fileSize > 1 then
return customasset(filePath)
else
notify("Audio file is empty/corrupted: " .. file)
return ""
end
else
notify("File Not Found: " .. file)
return ""
end
end

local function Forcestop()
 Playsound:Stop()
 sound69:Stop()
end

local function Info(DanceInfo,KeyInfo)
 Dance.Text=DanceInfo
 Key.Text=KeyInfo
end

local char=game:GetService("Players").LocalPlayer.Character
local Character =char
local Humanoid = Character:WaitForChild("Humanoid")
local mode = 1
local INPUTLOOP =nil
local STATES =nil
local SITTING=nil
local UPDATE=nil
local sprinting = false
local uis = game:GetService("UserInputService")






local RUNNING = false

local function StartKDVVisualizer(char, hrp, h, sound69, Playsound, techc, imgl2, imgl2b, ned, CurrentFrame)
local RunService = game:GetService("RunService")
local Player = game:GetService("Players").LocalPlayer
local PlayerMouse = Player:GetMouse()
local Camera = workspace.CurrentCamera
local Character =char
local Humanoid = Character:WaitForChild("Humanoid")
local IsR6 = (Humanoid.RigType == Enum.HumanoidRigType.R6)
local Head = Character:WaitForChild("Head")
local Torso = if IsR6 then Character:WaitForChild("Torso") else Character:WaitForChild("UpperTorso")
local Neck = if IsR6 then Torso:WaitForChild("Neck") else Head:WaitForChild("Neck")
local Waist = if IsR6 then nil else Torso:WaitForChild("Waist")
local NeckOriginC0 = Neck.C0
local WaistOriginC0 = if Waist then Waist.C0 else nil
Neck.MaxVelocity = 1/3
local AllowedStates = {Enum.HumanoidStateType.Running, Enum.HumanoidStateType.Climbing, Enum.HumanoidStateType.Swimming, Enum.HumanoidStateType.Freefall, Enum.HumanoidStateType.Seated}
local IsAllowedState = (table.find(AllowedStates, Humanoid:GetState()) ~= nil)
local find = table.find
local atan = math.atan
local atan2 = math.atan2
Humanoid.StateChanged:Connect(function(_, new)
IsAllowedState = (find(AllowedStates, new) ~= nil)
end)
local oldC0N = Neck.C0
local updatesPerSecond = 10
local Character = char
local Root = char.HumanoidRootPart
introsound = Instance.new("Sound",Root)
introsound.SoundId = "rbxassetid://236146895"
introsound.Volume = 1
introsound:Play()
bigfedora = Instance.new("Part",Character)
bigfedora.Size = Vector3.new(2,2,2)
bigfedora.CFrame = bigfedora.CFrame:inverse() * Root.CFrame * CFrame.new(math.random(-60,60),-.2,math.random(-60,60)) * CFrame.Angles(0,math.rad(math.random(-180,180)),0)
bigfedora.CanCollide = false
bigfedora.Anchored = true
bigfedora.Name = "mbigf"
mbigfedora = Instance.new("SpecialMesh", bigfedora)
mbigfedora.MeshType = "FileMesh"
mbigfedora.Scale = Vector3.new(5, 5, 5)
mbigfedora.MeshId,mbigfedora.TextureId = 'http://www.roblox.com/asset/?id=1125478','http://www.roblox.com/asset/?id=1125479'
coroutine.resume(coroutine.create(function()
for i = 1, 60 do
bigfedora.CFrame = bigfedora.CFrame:lerp(CFrame.new(Root.Position) * CFrame.new(0,-.1,0) * CFrame.Angles(math.rad(0),math.rad(0),math.rad(0)),.09)
task.wait(1/60)
end
wait(.25)
for i = 1, 50 do
bigfedora.CFrame = bigfedora.CFrame:lerp(CFrame.new(char.Head.Position),.05)
task.wait(1/60)
end
zmc = 0
for i = 1, 29 do
zmc = zmc + 2
mbigfedora.Scale = mbigfedora.Scale - Vector3.new(.25,.25,.25)
bigfedora.CFrame = bigfedora.CFrame * CFrame.Angles(math.rad(0),math.rad(zmc),0)
task.wait(1/60)
end
bigfedora:Remove()
end))
local nim= 0
char.Humanoid.Died:Connect(function()
sound69.PlaybackSpeed = 0
sound69.Parent = nil
sound69.Volume = 0
end)
local hum = char.Humanoid
local cf = CFrame.new
local DIEDLOOP
local HEADLOOP
repeat
char.Humanoid:Move(Vector3.new(0,0,-1),true)
task.wait(1/60)
nim=nim+1
until nim==10
wait(2)
local r = 255
local g = 0
local b = 0
local stage = 1

local sine=1
local change=1

local VisualizerState={
Dance={Peak=120,Smoothed=0,SoundId=""},
BGM={Peak=120,Smoothed=0,SoundId=""}
}

local function AdaptiveVisualizerLevel(sound,state,deltaTime)
local soundId=tostring(sound.SoundId or "")
if state.SoundId~=soundId then
state.SoundId=soundId
state.Peak=math.max(120,sound.PlaybackLoudness)
state.Smoothed=0
end

local loudness=math.max(0,sound.PlaybackLoudness)
local peakDecay=math.pow(0.997,deltaTime*60)
state.Peak=math.max(120,loudness,state.Peak*peakDecay)

local normalized=math.clamp(loudness/state.Peak,0,1)
local shaped=normalized^0.8
local smoothing=math.clamp(deltaTime*10,0,1)
state.Smoothed=state.Smoothed+(shaped-state.Smoothed)*smoothing

return state.Smoothed
end

UPDATE=RunService.Heartbeat:Connect(function(deltaTime: number)
if not IsReanimated() then
UPDATE:Disconnect()
UPDATE = nil
RUNNING = false
local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tween = game:GetService("TweenService"):Create(CurrentFrame, tweenInfo, {Position = UDim2.new(0, 15, 1.15, 0)})
CurrentFrame.BackgroundColor3=Color3.fromRGB(50,50,50)
CurrentFrame.BackgroundTransparency=.55
tween:Play()
local player = game.Players.LocalPlayer.PlayerGui
if player then
local Gui=player:FindFirstChild("VISgui")
if Gui then
Gui:Destroy()
end
end
end
sine = sine + change
local function Alpha(n)
return math.clamp(n*deltaTime*60,0,1)
end
hum.CameraOffset =hum.CameraOffset:Lerp((hrp.CFrame*cf(0,1.5,0)):PointToObjectSpace(h.Position),Alpha(.15))
if IsAllowedState and dancing == false then
local HeadPosition = Head.Position
if Neck then
local MousePos = PlayerMouse.Hit.Position
local TranslationVector = (HeadPosition - MousePos).Unit
local Pitch = atan(TranslationVector.Y)
local Yaw = TranslationVector:Cross(Torso.CFrame.LookVector).Y
local Roll = atan(Yaw)

local NeckCFrame
if IsR6 then
NeckCFrame = CFrame.Angles(Pitch, 0, Yaw)
else
 NeckCFrame = CFrame.Angles(-Pitch * 0.5, Yaw, -Roll * 0.5)
 local waistCFrame = CFrame.Angles(-Pitch * 0.5, Yaw * 0.5, 0)
 Waist.C0 = Waist.C0:Lerp(WaistOriginC0 * waistCFrame, updatesPerSecond * deltaTime)
end
Neck.C0 = Neck.C0:Lerp(NeckOriginC0 * NeckCFrame, updatesPerSecond * deltaTime)
end
elseif dancing == true then
Neck.C0 = oldC0N
end
if char.Humanoid.MoveDirection == Vector3.new(0,0,0) then
walking = false
idle = true
else
walking = true
idle = false
end
local danceVisualizerLevel=AdaptiveVisualizerLevel(sound69,VisualizerState.Dance,deltaTime)
local bgmVisualizerLevel=AdaptiveVisualizerLevel(Playsound,VisualizerState.BGM,deltaTime)


if stage == 1 then
g = g + 2.5
if g >= 255 then
g = 255
stage = 2
end
elseif stage == 2 then
r = r - 2.5
if r <= 0 then
r = 0
stage = 3
end
elseif stage == 3 then
b = b + 2.5
if b >= 255 then
b = 255
stage = 4
end
elseif stage == 4 then
g = g - 2.5
if g <= 0 then
g = 0
stage = 5
end
elseif stage == 5 then
r = r + 2.5
if r >= 255 then
r = 255
stage = 6
end
elseif stage == 6 then
b = b - 2.5
if b <= 0 then
b = 0
stage = 1
end
end
local rgb=Color3.fromRGB(r,g,b)
techc.ImageColor3=rgb
ned.TextColor3=rgb

if dancing==true then
if Occasions=="Halloween" then
techc.Rotation = techc.Rotation + 0.1
imgl2.Rotation = imgl2.Rotation - (10 + 120*danceVisualizerLevel)*deltaTime
imgl2.ImageColor3 = Color3.new(0,0,0)
imgl2b.Rotation = imgl2b.Rotation + (20 + 240*danceVisualizerLevel)*deltaTime
imgl2b.ImageColor3 = Color3.new(220/255 + sound69.PlaybackLoudness/500,100/255 + sound69.PlaybackLoudness/750,0)
else
techc.Rotation = techc.Rotation + 0.1
imgl2.Rotation = imgl2.Rotation - (10 + 120*danceVisualizerLevel)*deltaTime
imgl2.ImageColor3 = Color3.new(0.15 + sound69.PlaybackLoudness/2500,0,0.6 + sound69.PlaybackLoudness/1000)
imgl2b.Rotation = imgl2b.Rotation + (20 + 240*danceVisualizerLevel)*deltaTime
imgl2b.ImageColor3 = Color3.new(0,0.3 + sound69.PlaybackLoudness/1500,0.6 + sound69.PlaybackLoudness/1000)
end
CurrentFrame.BackgroundColor3=Color3.fromRGB(50-sound69.PlaybackLoudness/25,50-sound69.PlaybackLoudness/25,50-sound69.PlaybackLoudness/25)
CurrentFrame.BackgroundTransparency=.75-sound69.PlaybackLoudness/500
else
CurrentFrame.BackgroundColor3=Color3.fromRGB(25+Playsound.PlaybackLoudness/25,25+Playsound.PlaybackLoudness/25,25+Playsound.PlaybackLoudness/25)
CurrentFrame.BackgroundTransparency=.25+Playsound.PlaybackLoudness/200
if Occasions=="Halloween" then
techc.Rotation = techc.Rotation + 0.1
imgl2.Rotation = imgl2.Rotation - (10 + 120*bgmVisualizerLevel)*deltaTime
imgl2.ImageColor3 = Color3.new(0,0,0)
imgl2b.Rotation = imgl2b.Rotation + (20 + 240*bgmVisualizerLevel)*deltaTime
imgl2b.ImageColor3 = Color3.new(220/255 + Playsound.PlaybackLoudness/500,100/255 + Playsound.PlaybackLoudness/750,0)
else
techc.Rotation = techc.Rotation + 0.1
imgl2.Rotation = imgl2.Rotation - (10 + 120*bgmVisualizerLevel)*deltaTime
imgl2.ImageColor3 = Color3.new(0.15 + Playsound.PlaybackLoudness/2500,0,0.6 + Playsound.PlaybackLoudness/1000)
imgl2b.Rotation = imgl2b.Rotation + (20 + 240*bgmVisualizerLevel)*deltaTime
imgl2b.ImageColor3 = Color3.new(0,0.3 + Playsound.PlaybackLoudness/1500,0.6 + Playsound.PlaybackLoudness/1000)
end
end

ned.Rotation = 0 - 2 * math.cos(sine / 24)
ned.Position = UDim2.new(0.6,0 - 10 * math.cos(sine / 32),0.8,0 - 10 * math.cos(sine / 45))
end)
end

Run1.MouseButton1Click:Connect(function()
if REANIMATION then return notify("Reanimating please wait") end
if RUNNING then return notify("SCRIPT IS RUNNING!!") end

if IsReanimated() then
Run1.Visible = false
RUNNING = true
ced.Text="●  RUNNING  /  "..KDVReanimateMethod:upper()






local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tween = game:GetService("TweenService"):Create(CurrentFrame, tweenInfo, {Position = UDim2.new(0, 15, .8, 0)})
tween:Play()
tween:Play()
local player = game:GetService("Players").LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local workspace = game:GetService("Workspace")
local SG = Instance.new("ScreenGui")
SG.Parent = player:WaitForChild("PlayerGui")
local CaptionStroke = Instance.new("UIStroke")
local Caption = Instance.new("TextLabel")
local G = Color3.fromRGB(100, 100, 100)
local A = Color3.fromRGB(255,255,255)
local W = Color3.fromRGB(255, 255, 255)
local H = ColorSequence.new{
ColorSequenceKeypoint.new(0, A),
ColorSequenceKeypoint.new(0.500, G),
ColorSequenceKeypoint.new(1, W)
}

local basgui = Instance.new("GuiMain")
basgui.Parent = game:GetService("Players").LocalPlayer.PlayerGui
basgui.Name = "VISgui"
local fullscreenz = Instance.new("Frame")
fullscreenz.Parent = basgui
fullscreenz.BackgroundColor3 = Color3.new(255, 255, 255)
fullscreenz.BackgroundTransparency = 1
fullscreenz.BorderColor3 = Color3.new(17, 17, 17)
fullscreenz.Size = UDim2.new(1, 0, 1, 0)
fullscreenz.Position = UDim2.new(0, 0, 0, 0)
local imgl2 = Instance.new("ImageLabel",fullscreenz)
imgl2.BackgroundTransparency = 1
imgl2.BorderSizePixel = 0
imgl2.ImageTransparency = 0.5
imgl2.ImageColor3 = Color3.new(0,0,0)
imgl2.Position = UDim2.new(0.75,0,0.55,0)
imgl2.Size = UDim2.new(0,600,0,600)
imgl2.Image = "rbxassetid://320731120"
imgl2.Visible = true
local techc = imgl2:Clone()
techc.Parent = fullscreenz
techc.ImageTransparency = 0.5
techc.Size = UDim2.new(0,700,0,700)
techc.Position = UDim2.new(0.75,-50,0.55,-50)
techc.ImageColor3 = Color3.new(0,0,0)
techc.Image = "rbxassetid://521073910"
techc.Visible = true
local circl = imgl2:Clone()
circl.Parent = fullscreenz
circl.ImageTransparency = 0
circl.Size = UDim2.new(0,500,0,500)
circl.Position = UDim2.new(0.75,50,0.55,50)
circl.ImageColor3 = Color3.new(0,0,0)
circl.Image = "rbxassetid://997291547"
circl.Visible = true
local circl2 = imgl2:Clone()
circl2.Parent = fullscreenz
circl2.ImageTransparency = 0
circl2.ImageColor3 = Color3.new(0,0,0)
circl2.Image = "rbxassetid://997291547"
circl2.Visible = true
local imgl2b = imgl2:Clone()
imgl2b.Parent = fullscreenz
imgl2b.ImageTransparency = 0
imgl2b.Size = UDim2.new(0,500,0,500)
imgl2b.Position = UDim2.new(0.75,50,0.55,50)
local ned = Instance.new("TextLabel",fullscreenz)
ned.ZIndex = 2
ned.FontFace = Font.new([[rbxasset://fonts/families/PressStart2P.json]], Enum.FontWeight.Bold, Enum.FontStyle.Italic)
ned.BackgroundTransparency = 1
ned.BorderSizePixel = 0.65
ned.Size = UDim2.new(0.4,0,0.2,0)
ned.Position = UDim2.new(0.6,0,0.8,0)
ned.TextColor3 = Color3.new(1,0,0)
ned.TextStrokeColor3 = Color3.new(0,0,0)
ned.TextScaled = true
ned.TextStrokeTransparency = 0

ned.Text = ""
ned.TextSize = 24
ned.Rotation = 1
ned.TextYAlignment = "Bottom"
local Text3 = Instance.new("UIStroke",ned)
Text3.Thickness = 5
Text3.Color = Color3.fromRGB(0,0,0)
Text3.LineJoinMode = Enum.LineJoinMode.Miter









local lol = math.random(1,30)
if lol == 2 then
lol = true
end
local idleanim = loadlocalasset("rbxassetid://74204337812128")
local walkanim = loadlocalasset("rbxassetid://73688515498572")
local randompart = Instance.new("Part",game:GetService("RunService"))
local coolparticles = game:GetObjects("rbxassetid://87299663038091")[1].ParticleAttachment
coolparticles.Parent = randompart
local playbacktrack = true
local script = Instance.new("LocalScript")
real = true
local mrandom=math.random
local playanother = false
local playing = false
local dancing = false
local sin=math.sin
local osclock=os.clock
sine=sine or 1
local cos=math.cos
change=change or 1
local rtrnv;
local c;
local tbl3;
local v;
local anim;
local count;
local hhhh;
local asdf;
local s;
local animid;
local plr;
local legitjustran = false
local loopsplaying=0
local rst
local switch=false
local lst
local rht
local lht
local nt
local rjt
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local cframe;
local torso;
local rs;
local ls;
local rh;
local lh;
local n;
local rj;
local rsc0;
local lsc0;
local rhc0;
local lhc0;
local rjc0;
local nc02;
local gc0;
local orsc0;
local olsc0;
local orhc0;
local olhc0;
local orjc0;
local onc0;
local count2;
local maxcount2;
local walking = false
local idle = false
local char=game:GetService("Players").LocalPlayer.Character
local RunService = game:GetService("RunService")
local hum=char:FindFirstChildOfClass("Humanoid")
local h=char:WaitForChild("Head")
local t=char:WaitForChild("Torso")
local hrp=char:WaitForChild("HumanoidRootPart")
if char:FindFirstChild("Animate") then
char.Animate.Enabled = false
end
for i, v in pairs(hum:GetPlayingAnimationTracks()) do
v:Stop()
end
local function getnext(tbl, number)
local best = math.huge
local r
for t in pairs(tbl) do
local d = t - number
if d > 0 and d < best then
best = d
r = t
end
end
if not r then
for t in pairs(tbl) do
if not r or t < r then
r = t
end
end
end
return r
end

local function wait2(tim)
if tim<0.1 then
game:GetService("RunService").Heartbeat:Wait()
else
for i=1,tim*40 do
game:GetService("RunService").Heartbeat:Wait()
end
end
end
local function kftotbl(kf)
tbl3 = {}
for i,v in pairs(kf:GetDescendants()) do
if v:IsA("Pose") then
tbl3[string.sub(v.Name,1,1)..string.sub(v.Name,#v.Name,#v.Name)] = v.CFrame
end
end
return(tbl3)
end
local plr = game.Players.LocalPlayer
local RunService = game:GetService("RunService")

local function functionToBind()
char.Humanoid:Move(Vector3.new(0,0,-1),false)
end
local script = Instance.new("Script")
ArtificialHB = Instance.new("BindableEvent",script)
ArtificialHB.Name = "Heartbeat"
script:WaitForChild("Heartbeat")
frame = 1 / 60
tf = 0
allowframeloss = false
tossremainder = false
lastframe = tick()
script.Heartbeat:Fire()
game:GetService("RunService").Heartbeat:Connect(function(s,p)
tf = tf + s
if tf >= frame then
if allowframeloss then
script.Heartbeat:Fire()
lastframe = tick()
else
for i = 1,math.floor(tf / frame) do
pcall(function()
script.Heartbeat:Fire()
end)
end
lastframe = tick()
end
if tossremainder then
tf = 0
else
tf = tf - frame * math.floor(tf / frame)
end
end
end)
function swait(num)
if num == 0 or num == nil then
ArtificialHB.Event:Wait()
else
for i = 0,num do
ArtificialHB.Event:Wait()
end
end
end
function fwait(seconds)
seconds = (seconds < 0.000001) and 0.000001 or seconds
local event = game:GetService("RunService").PreRender or game:GetService("RunService").Heartbeat

 local startTime = tick()
 while tick() - startTime < seconds do
 event:Wait()
 end
end
local function makeanimlibrary()
local RunService = game:GetService("RunService")

local __EasingStyles__ = Enum.EasingStyle
local __EasingDirections__ = Enum.EasingDirection
local __Enum__PoseEasingStyle__ = #"Enum.PoseEasingStyle."
local __Enum__PoseEasingDirection__ = #"Enum.PoseEasingDirection."

local function EasingStyleFix(style)
local name = string.sub(tostring(style), __Enum__PoseEasingStyle__ + 1)
return (function()
local suc, res = pcall(function() return __EasingStyles__[name] end)
if not suc then
return Enum.EasingStyle.Linear
else
return res
end
end)()
end

local function EasingDirectionFix(dir)
local name = string.sub(tostring(dir), __Enum__PoseEasingDirection__ + 1)
return __EasingDirections__[name] or Enum.EasingDirection.In
end

local function ConvertToTable(animationInstance)
assert(animationInstance and typeof(animationInstance) == "Instance" and animationInstance:IsA("KeyframeSequence"),
"ConvertToTable requires a KeyframeSequence instance")
local keyframes = animationInstance:GetKeyframes()
local sequence = {}
for i, frame in ipairs(keyframes) do
local entry = { Time = frame.Time, Data = {} }
for _, child in ipairs(frame:GetDescendants()) do
if child:IsA("Pose") and child.Weight > 0 then
entry.Data[child.Name] = {
CFrame = child.CFrame,
EasingStyle = EasingStyleFix(child.EasingStyle),
EasingDirection = EasingDirectionFix(child.EasingDirection),
Weight = child.Weight
}
end
end
sequence[i] = entry
end
table.sort(sequence, function(a, b) return a.Time < b.Time end)
return sequence, animationInstance.Loop
end

local function AutoGetMotor6D(model, motorType)
assert(model and typeof(model) == "Instance" and model:IsA("Model"), "AutoGetMotor6D requires a Model instance")
local useBone = false
if motorType == "Bone" then
useBone = true
else
for _, desc in ipairs(model:GetDescendants()) do
if desc:IsA("Bone") then useBone = true; break end
end
end
local motors = {}
if useBone then
for _, bone in ipairs(model:GetDescendants()) do
if bone:IsA("Bone") then
motors[bone.Name] = bone
end
end
else
for _, part in ipairs(model:GetDescendants()) do
if part:IsA("BasePart") then
for _, joint in ipairs(part:GetJoints()) do
if joint:IsA("Motor6D") and joint.Part1 == part then
motors[part.Name] = joint
break
end
end
end
end
end
return motors
end

local cframe_zero = CFrame.new()
local UpdateEvent = RunService.PreSimulation

local AnimLibrary = {}
AnimLibrary.__index = AnimLibrary

function AnimLibrary.new(target, keyframeSeq, settings, motorType)
local self = setmetatable({}, AnimLibrary)
self.Looped = false
self.TimePosition = 0
self.IsPlaying = false
self.Speed = 1
self.Settings = settings or {}

if typeof(target) == "Instance" and target:IsA("Model") then
self.Motor6D = AutoGetMotor6D(target, motorType)
else
self.Motor6D = target
end

assert(keyframeSeq, "Animation keyframe sequence required")
if typeof(keyframeSeq) == "Instance" then
local seq, looped = ConvertToTable(keyframeSeq)
self.Animation = seq
self.Looped = looped
elseif type(keyframeSeq) == "table" then
self.Animation = keyframeSeq
else
error("Invalid keyframe sequence format")
end

self.Length = self.Animation[#self.Animation].Time
return self
end

local function getSurrounding(seq, t)
local prev, next = seq[1], seq[#seq]
for i = 1, #seq-1 do
if seq[i].Time <= t and seq[i+1].Time >= t then
prev, next = seq[i], seq[i+1]
break
end
end
return prev, next
end

function AnimLibrary:Play()
if self.IsPlaying then return end
self.IsPlaying = true

local startClock = os.clock()
local startOffset = self.TimePosition or 0

self._conn = UpdateEvent:Connect(function()
if not self.IsPlaying then return end

local pos

pos = (os.clock() - startClock) * (self.Speed or 1) + startOffset

if pos > self.Length then
if self.Looped then
pos = pos % self.Length
startClock = os.clock()
else
self:Stop()
return
end
end

self.TimePosition = pos

local prev, next = getSurrounding(self.Animation, pos)
local span = next.Time - prev.Time
local alpha = span > 0 and (pos - prev.Time) / span or 0

for joint, prevData in pairs(prev.Data) do
local nextData = next.Data[joint] or prevData
local ease = game:GetService("TweenService"):GetValue(
alpha,
nextData.EasingStyle,
nextData.EasingDirection
)

local motor = self.Motor6D[joint]
if motor then
motor.Transform = prevData.CFrame:Lerp(nextData.CFrame, ease)
end
end
end)
end

function AnimLibrary:Stop()
self.IsPlaying = false
if self._conn then self._conn:Disconnect(); self._conn = nil end
for _, motor in pairs(self.Motor6D) do motor.Transform = cframe_zero end
end

AnimLibrary.AutoGetMotor6D = AutoGetMotor6D
AnimLibrary.KeyFrameSequanceToTable = ConvertToTable
return AnimLibrary
end
local animplayer = makeanimlibrary()
local currentanim = nil
local iscurrentadance = nil

local function GetAnimationRig()
local currentCharacter = (KDVReanimateMethod~="Cool Reanimate" and KDVYuniReanimator and KDVYuniReanimator.Character) or game:GetService("Players").LocalPlayer.Character
if not currentCharacter then
return nil, nil
end

local motors = animplayer.AutoGetMotor6D(currentCharacter, "Motor6D")
return currentCharacter, motors
end

local char, rigTable = GetAnimationRig()


local function playanim(id, speed, isadance, custominstance, looped)
local asset

if typeof(id) == "Instance" then
asset = id
elseif type(id) == "string" and full:FindFirstChild(id) then
asset = full:FindFirstChild(id)
elseif type(id) == "string" and full:FindFirstChild("DanceLookup") and full.DanceLookup:FindFirstChild(id) then
asset = full:FindFirstChild(full.DanceLookup[id].Value)
elseif custominstance then
asset = custominstance
else
asset = loadlocalasset(id)
end

if not asset then
warn("[KDV3] Animation asset was not found:", tostring(id))
return
end

local currentCharacter, currentRig = GetAnimationRig()

if not currentCharacter or not currentRig then
warn("[KDV3] Cool-Reanimate animation rig is unavailable")
return
end

char = currentCharacter
rigTable = currentRig

if currentanim then
currentanim:Stop()
currentanim = nil
end

currentanim = animplayer.new(rigTable, asset, nil, "Motor6D")
currentanim.Speed = speed or 1
if looped == nil then currentanim.Looped = true else currentanim.Looped = looped end
currentanim:Play()

iscurrentadance = isadance == true
end

local JUMP_ANIMATION_URL = KDV_RAW.."jump"
local FALL_ANIMATION_URL = KDV_RAW.."fall"

local jumpAnimation = nil
local fallAnimation = nil

local function GetJumpAnimation()
if not jumpAnimation then
jumpAnimation = LoadDance("jump", JUMP_ANIMATION_URL)
end
return jumpAnimation
end

local function GetFallAnimation()
if not fallAnimation then
fallAnimation = LoadDance("fall", FALL_ANIMATION_URL)
end
return fallAnimation
end

local function choose()
local choice = math.random(1, 3)
if choice == 1 then
return "rbxassetid://35930009"
elseif choice == 2 then
return "rbxassetid://1846368080"
elseif choice == 3 then
return "rbxassetid://17422147220"
end
end
wait(.1)
playbacktrack=true
local DarlingDanceToken=0
local DarlingDanceConnection=nil
local function CancelDarlingDance()
DarlingDanceToken+=1
if DarlingDanceConnection then
DarlingDanceConnection:Disconnect()
DarlingDanceConnection=nil
end
end

local function stopanim()
 CancelDarlingDance()
 Info("None","None")
 loopsplaying = math.max(0, loopsplaying - 1)
 local SavedTime = Playsound.TimePosition
 playanother = true
 if dancing then
 Playsound.PlaybackSpeed = 1
 if playbacktrack == true then
 Playsound.Volume = 0
 Playsound:Stop()
 else
 Playsound.Volume = .75
 Playsound:Stop()
 end
 end
 coolparticles.Parent = randompart
 pcall(function()
rst:Cancel()
rht:Cancel()
lht:Cancel()
lst:Cancel()
nt:Cancel()
rjt:Cancel()
 end)
 sound69.Volume=1
 if dancing == true then
 dancing = false
 idle = true
 char.Humanoid:Move(Vector3.new(0,0,-1),true)
 walking = false
 wait(.065)

 if playbacktrack and not dancing then
 sound69:Stop()
 sound69.Volume=0
 Playsound:Play()
 Playsound.TimePosition = SavedTime
 Playsound.Volume = .75
 end

 if walking == true and idle == false and char.Humanoid.MoveDirection ~= Vector3.new(0,0,0) and dancing == false and playanother == true then
 task.spawn(function()
 playanim(74204337812128, 1, false)
 end)
 end
 end
end


local ImportedTableOfDances={
{Name="Rat Dance",Music="ChessTypeBeat.mp3",DanceName="Yuni_RatDance",Url=KDV_RAW.."yuni/RatDance.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Assumptions",Music="Assumptions.mp3",DanceName="Yuni_Assumptions",Url=KDV_RAW.."yuni/Assumptions.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Prince of Egypt",Music="PrinceOfEgypt.mp3",DanceName="Yuni_PrinceOfEgypt",Url=KDV_RAW.."yuni/PrinceOfEgypt.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Do The Flop",Music="DoTheFlop.mp3",DanceName="Yuni_DoTheFlop",Url=KDV_RAW.."yuni/DoTheFlop.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Heel Toe Hop",Music="HeelToeHop.mp3",DanceName="Yuni_HeelToeHop",Url=KDV_RAW.."yuni/HeelToeHop.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Headlock",Music="Headlock.mp3",DanceName="Yuni_Headlock",Url=KDV_RAW.."yuni/Headlock.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Dancing Domino",Music="Dancing Domino.mp3",DanceName="Yuni_Dancing_Domino",Url=KDV_RAW.."yuni/Dancing%20Domino.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Liar Dancer",Music="Liar Dancer.mp3",DanceName="Yuni_Liar_Dancer",Url=KDV_RAW.."yuni/Liar%20Dancer.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Mesmerizer",Music="Mesmerizer.mp3",DanceName="Yuni_Mesmerizer",Url=KDV_RAW.."yuni/Mesmerizer.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Box Swing",Music="Box Swing.mp3",DanceName="Yuni_Box_Swing",Url=KDV_RAW.."yuni/Box%20Swing.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Prism Shuffle",Music="Prism Shuffle.mp3",DanceName="Yuni_Prism_Shuffle",Url=KDV_RAW.."yuni/Prism%20Shuffle.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Hakari",Music="Hakari.mp3",DanceName="Yuni_Hakari",Url=KDV_RAW.."yuni/Hakari.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Commercial Break",Music="Commercial Break.mp3",DanceName="Yuni_Commercial_Break",Url=KDV_RAW.."yuni/Commercial%20Break.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Distraction",Music="Distraction.mp3",DanceName="Yuni_Distraction",Url=KDV_RAW.."yuni/Distraction.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Very Hot",Music="Very Hot.mp3",DanceName="Yuni_Very_Hot",Url=KDV_RAW.."yuni/Very%20Hot.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Sit",Music="Sit.mp3",DanceName="Yuni_Sit",Url=KDV_RAW.."yuni/Sit.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="3年C組14番窪園チヨコの入閣",Music="C14.mp3",DanceName="Yuni_C14",Url=KDV_RAW.."yuni/C14.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Slickback",Music="Slickback.mp3",DanceName="Yuni_Slickback",Url=KDV_RAW.."yuni/Slickback.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Doodle",Music="Doodle.mp3",DanceName="Yuni_Doodle",Url=KDV_RAW.."yuni/Doodle.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Popipo",Music="Popipo.mp3",DanceName="Yuni_Popipo",Url=KDV_RAW.."yuni/Popipo.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Pickup The Phone",Music="PickupThePhone.mp3",DanceName="Yuni_PickupThePhone",Url=KDV_RAW.."yuni/PickupThePhone.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Spooky Month",Music="Spooky.mp3",DanceName="Yuni_Spooky",Url=KDV_RAW.."yuni/Spooky.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="JK Limited Flexworks",Music="JK Limited Flexworks.mp3",DanceName="Yuni_JK_Limited_Flexworks",Url=KDV_RAW.."yuni/JK%20Limited%20Flexworks.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="KJ Unlimited Flexworks",Music="KJ Unlimited Flexworks.mp3",DanceName="Yuni_KJ_Unlimited_Flexworks",Url=KDV_RAW.."yuni/KJ%20Unlimited%20Flexworks.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Cafeteria",Music="Cafeteria.mp3",DanceName="Yuni_Cafeteria",Url=KDV_RAW.."yuni/Cafeteria.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Out Of Touch",Music="Out Of Touch.mp3",DanceName="Yuni_Out_Of_Touch",Url=KDV_RAW.."yuni/Out%20Of%20Touch.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Requiem",Music="Requiem.mp3",DanceName="Yuni_Requiem",Url=KDV_RAW.."yuni/Requiem.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Jumpstyle",Music="Jumpstyle.mp3",DanceName="Yuni_Jumpstyle",Url=KDV_RAW.."yuni/Jumpstyle.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Smug Dance",Music="Smug Dance.mp3",DanceName="Yuni_Smug_Dance",Url=KDV_RAW.."yuni/Smug%20Dance.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Metro Man",Music="Metro Man.mp3",DanceName="Yuni_Metro_Man",Url=KDV_RAW.."yuni/Metro%20Man.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Wait!",Music="Wait.mp3",DanceName="Yuni_Wait",Url=KDV_RAW.."yuni/Wait.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Pokedance",Music="Pokedance.mp3",DanceName="Yuni_Pokedance",Url=KDV_RAW.."yuni/Pokedance.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Spoken For",Music="Spoken For.mp3",DanceName="Yuni_Spoken_For",Url=KDV_RAW.."yuni/Spoken%20For.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Low Cortisol",Music="Low Cortisol.mp3",DanceName="Yuni_Low_Cortisol",Url=KDV_RAW.."yuni/Low%20Cortisol.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Everybody Gangnam",Music="Everybody Gangnam.mp3",DanceName="Yuni_Everybody_Gangnam",Url=KDV_RAW.."yuni/Everybody%20Gangnam.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Looping The Rooms",Music="Looping The Rooms.mp3",DanceName="Yuni_Looping_The_Rooms",Url=KDV_RAW.."yuni/Looping%20The%20Rooms.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Cry For Me",Music="Cry For Me.mp3",DanceName="Yuni_Cry_For_Me",Url=KDV_RAW.."yuni/Cry%20For%20Me.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Kai And Speed",Music="Kai And Speed.mp3",DanceName="Yuni_Kai_And_Speed",Url=KDV_RAW.."yuni/Kai%20And%20Speed.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Civillian Yell",Music="Civillian Yell.mp3",DanceName="Yuni_Civillian_Yell",Url=KDV_RAW.."yuni/Civillian%20Yell.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Skeleton Bashing Shield",Music="Skeleton Bashing Shield.mp3",DanceName="Yuni_Skeleton_Bashing_Shield",Url=KDV_RAW.."yuni/Skeleton%20Bashing%20Shield.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="When Someone Ships",Music="When Someone Ships.mp3",DanceName="Yuni_When_Someone_Ships",Url=KDV_RAW.."yuni/When%20Someone%20Ships.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Golden Dandelion",Music="Golden Dandelion.mp3",DanceName="Yuni_Golden_Dandelion",Url=KDV_RAW.."yuni/Golden%20Dandelion.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Tails Yell",Music="Tails Yell.mp3",DanceName="Yuni_Tails_Yell",Url=KDV_RAW.."yuni/Tails%20Yell.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="California Girls",Music="California Girls.mp3",DanceName="Yuni_California_Girls",Url=KDV_RAW.."yuni/California%20Girls.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Doomer",Music="Doomer.mp3",DanceName="Yuni_Doomer",Url=KDV_RAW.."yuni/Doomer.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Chegou 3",Music="Chegou 3.mp3",DanceName="Yuni_Chegou_3",Url=KDV_RAW.."yuni/Chegou%203.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Hikari",Music="Hikari.mp3",DanceName="Yuni_Hikari",Url=KDV_RAW.."yuni/Hikari.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Default Dance",Music="Default Dance.mp3",DanceName="Yuni_Default_Dance",Url=KDV_RAW.."yuni/Default%20Dance.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Kemusan",Music="Kemusan.mp3",DanceName="Yuni_Kemusan",Url=KDV_RAW.."yuni/Kemusan.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Omni Man Flashbang",Music="Omni Man Flashbang.mp3",DanceName="Yuni_Omni_Man_Flashbang",Url=KDV_RAW.."yuni/Omni%20Man%20Flashbang.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Bouncin",Music="Bouncin.mp3",DanceName="Yuni_Bouncin",Url=KDV_RAW.."yuni/Bouncin.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Shucks",Music="Shucks.mp3",DanceName="Yuni_Shucks",Url=KDV_RAW.."yuni/Shucks.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Teto Territory",Music="Teto Territory.mp3",DanceName="Yuni_Teto_Territory",Url=KDV_RAW.."yuni/Teto%20Territory.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Analog Horror Funk",Music="Analog Horror Funk.mp3",DanceName="Yuni_Analog_Horror_Funk",Url=KDV_RAW.."yuni/Analog%20Horror%20Funk.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Konton Boogie",Music="Konton Boogie.mp3",DanceName="Yuni_Konton_Boogie",Url=KDV_RAW.."yuni/Konton%20Boogie.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Lil Buddy Was Sick",Music="Lil Buddy Was Sick.mp3",DanceName="Yuni_Lil_Buddy_Was_Sick",Url=KDV_RAW.."yuni/Lil%20Buddy%20Was%20Sick.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Go Mufasa",Music="Go Mufasa.mp3",DanceName="Yuni_Go_Mufasa",Url=KDV_RAW.."yuni/Go%20Mufasa.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Hit The Jackpot",Music="Hit The Jackpot.mp3",DanceName="Yuni_Hit_The_Jackpot",Url=KDV_RAW.."yuni/Hit%20The%20Jackpot.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Epical",Music="Epical.mp3",DanceName="Yuni_Epical",Url=KDV_RAW.."yuni/Epical.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Montagem Xonada",Music="Montagem Xonada.mp3",DanceName="Yuni_Montagem_Xonada",Url=KDV_RAW.."yuni/Montagem%20Xonada.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Encore",Music="Encore.mp3",DanceName="Yuni_Encore",Url=KDV_RAW.."yuni/Encore.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Number",Music="Number.mp3",DanceName="Yuni_Number",Url=KDV_RAW.."yuni/Number.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Bang Bang Bang",Music="Bang Bang Bang.mp3",DanceName="Yuni_Bang_Bang_Bang",Url=KDV_RAW.."yuni/Bang%20Bang%20Bang.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Tetoris",Music="Tetoris.mp3",DanceName="Yuni_Tetoris",Url=KDV_RAW.."yuni/Tetoris.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Lord Verity",Music="Lord Verity.mp3",DanceName="Yuni_Lord_Verity",Url=KDV_RAW.."yuni/Lord%20Verity.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=1},
{Name="Darling Dance",Music="darlingdanceintro.wav",DanceName="darlingdanceintro",Url=KDV_RAW.."darlingdanceintro.lua",IntroLoop={IntroMusic="darlingdanceintro.wav",LoopMusic="darlingdanceloop.wav",IntroDance="darlingdanceintro",LoopDance="darlingdanceloop",IntroUrl=KDV_RAW.."darlingdanceintro.lua",LoopUrl=KDV_RAW.."darlingdanceloop.lua"},Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Honestly",Music="honestly.wav",DanceName="honestly",Url=KDV_RAW.."honestly.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Memeism",Music="memeism.wav",DanceName="memeism",Url=KDV_RAW.."memeism.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Naoya Party",Music="naoyaparty.wav",DanceName="naoyaparty",Url=KDV_RAW.."naoyaparty.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Rat 1",Music="rat.mp3",DanceName="Rat1",Url=KDV_RAW.."Rat1.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Boogie Down",Music="FunkedUp.mp3",DanceName="None",Url="None",Id=122471664395501,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Assumptions",Music="Assumptions.mp3",DanceName="Assumptions",Url=KDV_RAW.."Assumptions.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Egypt",Music="Egypt.mp3",DanceName="Egypt",Url=KDV_RAW.."Egypt.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Flop",Music="DO THE FLOP.mp3",DanceName="Flop",Url=KDV_RAW.."Flop.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="CaramellDansen",Music="caramell.mp3",DanceName="Nonw",Url="None",Id=114964447248296,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Heel Toe Hop",Music="Heel.mp3",DanceName="Heel",Url=KDV_RAW.."HeelToeHop.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Gangnam",Music="gangnamm.mp3",DanceName="None",Url="None",Id=133530633475679,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Bomb Monkey",Music="Monkey.mp3",DanceName="BombMonkey",Url=KDV_RAW.."Bomb%20Monkey.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Starlit",Music="dancingin.mp3",DanceName="None",Url="None",Id=136139381223407,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Swag Walk",Music="dr.wav",DanceName="None",Url="None",Id=110403709064010,Offset=0,WalkSpeed=4,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Griddy",Music="griddy.mp3",DanceName="None",Url="None",Id=114928062507098,Offset=0,WalkSpeed=4,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Luxurious",Music="lux.ogg",DanceName="None",Url="None",Id=94534967284996,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Kazotsky",Music="kazot.mp3",DanceName="None",Url="None",Id=86634257330162,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Domino",Music="Domino.mp3",DanceName="Domino",Url=KDV_RAW.."Domino.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Liar Dancer",Music="Liar.mp3",DanceName="Liar",Url=KDV_RAW.."Liar.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Mesmerizer",Music="Mesmerizer.mp3",DanceName="Mesmerizer",Url=KDV_RAW.."Mesmerizer.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Box Swing",Music="Box.mp3",DanceName="BoxSwing",Url=KDV_RAW.."Box%20Swing.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Static 1",Music="Static.mp3",DanceName="Static",Url=KDV_RAW.."Static.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Prism Shuffle",Music="Prism.mp3",DanceName="Prism",Url=KDV_RAW.."Prism%20Shuffle.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Headlock",Music="Headlock.mp3",DanceName="Headlock",Url=KDV_RAW.."Headlock.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Hakari",Music="TUCA DONKA.mp3",DanceName="Hakari",Url=KDV_RAW.."Hakari.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Commercial Break",Music="Break.mp3",DanceName="Commercial",Url=KDV_RAW.."Commercial.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Soda Pop",Music="Soda.mp3",DanceName="Soda",Url=KDV_RAW.."Soda%20Pop.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="XO",Music="XO.mp3",DanceName="None",Url="None",Id=89807443968447,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="L4U",Music="LoveForU.mp3",DanceName="L4U",Url=KDV_RAW.."Love4U.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Assumptios Shuffle",Music="assum.mp3",DanceName="None",Url="None",Id=129275138998868,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Peashooter",Music="balls.mp3",DanceName="None",Url="None",Id=124616782933406,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Distraction",Music="Distraction.mp3",DanceName="Distraction",Url=KDV_RAW.."Distraction.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Very Hot",Music="ItBurns.mp3",DanceName="ItBurns",Url=KDV_RAW.."It%20Burns.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Chronoshift",Music="chronoshift.mp3",DanceName="Chronoshift",Url=KDV_RAW.."Chronoshift.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Keep Up",Music="KeepUp.mp3",DanceName="Keep",Url=KDV_RAW.."Keep%20Up.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Boombox",Music="Boombox.mp3",DanceName="None",Url="None",Id=92629504992703,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="BloodPop",Music="bloodpop.mp3",DanceName="None",Url="None",Id=82472212108809,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Sit",Music="Sit.mp3",DanceName="Sit",Url=KDV_RAW.."Sit.lua",Id="None",Offset=0,WalkSpeed=0,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Left Right",Music="leftright.mp3",DanceName="None",Url="None",Id=107261816578577,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Heavy Love",Music="heavylove.mp3",DanceName="None",Url="None",Id=101332118847458,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Million",Music="Million.mp3",DanceName="None",Url="None",Id=109123683211464,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Billie Jean",Music="Bjean.mp3",DanceName="BillieJean",Url=KDV_RAW.."BillieJean.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Billie Jean2",Music="Bjean.mp3",DanceName="BillieJean2",Url=KDV_RAW.."BillieJean2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Savor W",Music="Savor.mp3",DanceName="Savor",Url=KDV_RAW.."Savor.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Yamero",Music="Yamero.mp3",DanceName="Yamero",Url=KDV_RAW.."Yamero.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Angel",Music="InternetAngel.mp3",DanceName="Angel",Url=KDV_RAW.."Angel.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Club Penguin",Music="CLUB PENGUIN DANCE.mp3",DanceName="ClubPenguin",Url=KDV_RAW.."Club%20Penguin.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Runaway",Music="Runaway.mp3",DanceName="Runaway",Url=KDV_RAW.."Runaway.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="MioHonda",Music="MioHonda.mp3",DanceName="MioHonda",Url=KDV_RAW.."Miohonda.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Firework",Music="Firework.mp3",DanceName="Firework",Url=KDV_RAW.."Firework.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="C14",Music="C14.mp3",DanceName="C14",Url=KDV_RAW.."C14.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Slickback",Music="Slickback.mp3",DanceName="Slickback",Url=KDV_RAW.."Slickback.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Doodle",Music="Doodle.mp3",DanceName="Doodle",Url=KDV_RAW.."Doodle.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Goated Dance",Music="Goat.mp3",DanceName="Goat",Url=KDV_RAW.."Goat.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Bumblebee",Music="Bumblebee.mp3",DanceName="Bumblebee",Url=KDV_RAW.."Bumblebee.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Stock Shuffle",Music="Stock.mp3",DanceName="Stock",Url=KDV_RAW.."Stock%20Shuffle.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Rat 2",Music="rat.mp3",DanceName="Rat2",Url=KDV_RAW.."Rat2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Shuba Duck",Music="Shuba Duck.mp3",DanceName="Shuba",Url=KDV_RAW.."Shuba%20Duck.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Lemon Melon",Music="Lemon.mp3",DanceName="None",Url="None",Id=138510336377177,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Birdbrain",Music="Birdbrain2.mp3",DanceName="Birdbrain",Url=KDV_RAW.."Birdbrain.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Fein",Music="Fein.mp3",DanceName="Fein",Url=KDV_RAW.."Fein.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Popipo",Music="Popipo.mp3",DanceName="Popipo",Url=KDV_RAW.."Popipo.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Pickup",Music="Pickup.mp3",DanceName="Pickup",Url=KDV_RAW.."Pickup.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Silly Billy 1",Music="Billy.mp3",DanceName="Billy",Url=KDV_RAW.."Billy.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Sinful",Music="rotten.mp3",DanceName="None",Url="None",Id=89457637802764,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Spooky",Music="Spooky.mp3",DanceName="Spooky",Url=KDV_RAW.."Spooky.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="JK",Music="JK.mp3",DanceName="Limited",Url=KDV_RAW.."Limited.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=1},
{Name="KJ",Music="Flexworks.mp3",DanceName="Flexworks",Url=KDV_RAW.."Flexworks.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=1},
{Name="CrissCross",Music="CrissCross.mp3",DanceName="None",Url="None",Id=109275255555630,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Too Much Brain",Music="brain.mp3",DanceName="None",Url="None",Id=93547721311170,Offset=0,WalkSpeed=4,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Espresso",Music="espresso.mp3",DanceName="None",Url="None",Id=87342159331194,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Rakuten",Music="rakuten.mp3",DanceName="None",Url="None",Id=121967347012647,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Torture",Music="tort.mp3",DanceName="None",Url="None",Id=99811468921857,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Unlockit",Music="Unlockit.mp3",DanceName="Unlockit",Url=KDV_RAW.."Unlockit.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Smooth Moves",Music="SmoothMoves.mp3",DanceName="SmoothMoves",Url=KDV_RAW.."SmoothMoves.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Lagtrain",Music="Lagtrain.mp3",DanceName="Lagtrain",Url=KDV_RAW.."Lagtrain.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Suki",Music="Suki.mp3",DanceName="Suki",Url=KDV_RAW.."Suki.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Cafeteria",Music="Cafeteria.mp3",DanceName="Cafeteria",Url=KDV_RAW.."Cafeteria.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Dare",Music="Dare.mp3",DanceName="Dare",Url=KDV_RAW.."Dare.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Tenna 1",Music="Tenna.mp3",DanceName="Tenna",Url=KDV_RAW.."Tenna.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Insanity",Music="Insanity.mp3",DanceName="Insanity",Url=KDV_RAW.."Insanity.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Tenna 2",Music="Tenna.mp3",DanceName="Tenna2",Url=KDV_RAW.."Tenna%202.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Rambunctious",Music="Rambunctious.mp3",DanceName="Rambunctious",Url=KDV_RAW.."Rambunctious.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Side Shuffle",Music="Side Shuffle.mp3",DanceName="Sideshuffle",Url=KDV_RAW.."Side%20Shuffle.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Electro Swing",Music="Electro Swing.mp3",DanceName="Electro",Url=KDV_RAW.."Electro%20Swing.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="MioHonda Step",Music="MioHonda.mp3",DanceName="Step",Url=KDV_RAW.."Step.lua",Id="None",Offset=0,WalkSpeed=4,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Apple Pen",Music="Apple Pen.mp3",DanceName="Applepen",Url=KDV_RAW.."Apple%20Pen.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Crank That",Music="Crank.mp3",DanceName="Crankthat",Url=KDV_RAW.."Crank%20That.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Take Down",Music="TakeDown.mp3",DanceName="TakeDown",Url=KDV_RAW.."Takedown.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Going Down",Music="Down.mp3",DanceName="Down",Url=KDV_RAW.."Going%20Down.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Spamton",Music="Spamton.mp3",DanceName="Spamton",Url=KDV_RAW.."Spamton.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Kemusan",Music="Kemusan.mp3",DanceName="Kemusan",Url=KDV_RAW.."Kemusan.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Im Ok",Music="ImOk.mp3",DanceName="ImOk",Url=KDV_RAW.."ImOk.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Medicine Teto (Igaku)",Music="Igaku2.mp3",DanceName="Igaku",Url=KDV_RAW.."Igaku.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Headlock 2",Music="Headlock.mp3",DanceName="Headlock3",Url=KDV_RAW.."Headlock3.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Guli",Music="Guli.mp3",DanceName="Guli",Url=KDV_RAW.."Guli.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Results",Music="Results.mp3",DanceName="Results",Url=KDV_RAW.."Results.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Static 2",Music="Static.mp3",DanceName="Static2",Url=KDV_RAW.."Static2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Silly Billy 2",Music="Billy.mp3",DanceName="Billy2",Url=KDV_RAW.."Billy2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Yell 2",Music="Yell.mp3",DanceName="Yell",Url=KDV_RAW.."Yell.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Yell 3",Music="Yell1.mp3",DanceName="Yell1",Url=KDV_RAW.."Yell1.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Yell 1",Music="Yell2.mp3",DanceName="Yell2",Url=KDV_RAW.."Yell2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Out of Touch",Music="Touch.mp3",DanceName="Touch",Url=KDV_RAW.."Touch.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Hakari (Lonely)",Music="Lonely.mp3",DanceName="Hakari",Url=KDV_RAW.."Hakari.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Rat 3",Music="rat.mp3",DanceName="None",Url="None",Id=117971041844492,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Uh",Music="whateverlike.mp3",DanceName="None",Url="None",Id=99152023738830,Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="CyberBop",Music="CyberBop.mp3",DanceName="CyberBop",Url=KDV_RAW.."CyberBop.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Invincible",Music="Invincible.mp3",DanceName="Invincible",Url=KDV_RAW.."Invincible.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Jumpstyle",Music="Jumpstyle.mp3",DanceName="Jumpstyle3",Url=KDV_RAW.."Jumsptyle3.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="BreakDance",Music="BreakDance.mp3",DanceName="BreakDance",Url=KDV_RAW.."BreakDance.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="BreakDance 2005",Music="BreakDance2005.mp3",DanceName="BreakDance2005",Url=KDV_RAW.."BreakDance2005.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Requiem",Music="faster.ogg",DanceName="Requiem",Url=KDV_RAW.."Requiem.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Metro Man",Music="Metro.mp3",DanceName="Metro",Url=KDV_RAW.."Metro.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="CrackDown",Music="CrackDown.mp3",DanceName="CrackDown",Url=KDV_RAW.."CrackDown.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Wait",Music="Wait2.mp3",DanceName="Wait",Url=KDV_RAW.."Wait.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Smug Dance",Music="Smug.mp3",DanceName="Smug",Url=KDV_RAW.."Smug.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Takino",Music="Takino.mp3",DanceName="Takino",Url=KDV_RAW.."Takino.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Jumpstyle 1",Music="Jumpstyle.mp3",DanceName="Jumpstyle4",Url=KDV_RAW.."Jumpstyle4.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Livesey Walk",Music="Livesey.mp3",DanceName="Livesey",Url=KDV_RAW.."Livesey.lua",Id="None",Offset=0,WalkSpeed=4,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Mesmerizer 1",Music="Mesmerizer.mp3",DanceName="Mesmerizer1",Url=KDV_RAW.."Mesmerizer1.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Pokedance",Music="Pokedance.mp3",DanceName="Pokedance",Url=KDV_RAW.."Pokedance.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Keep Up 1",Music="KeepUp.mp3",DanceName="KeepUp1",Url=KDV_RAW.."Keep%20Up1.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Get Down",Music="GetDown.mp3",DanceName="GetDown",Url=KDV_RAW.."Get%20Down.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Spoken For",Music="SpokenFor.mp3",DanceName="SpokenFor",Url=KDV_RAW.."Spoken%20For.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Everybody Gangnam",Music="EVG.mp3",DanceName="EverybodyGangnam",Url=KDV_RAW.."EverybodyGangnam.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Low Cortisol",Music="cortisol.mp3",DanceName="cortisol",Url=KDV_RAW.."cortisol.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Domino 2",Music="Domino.mp3",DanceName="Domino2",Url=KDV_RAW.."Domino2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Looping The Rooms",Music="Looping.mp3",DanceName="Looping",Url=KDV_RAW.."Looping.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Cry For Me",Music="Cry For Me.mp3",DanceName="Cry For Me",Url=KDV_RAW.."Cry%20For%20Me.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="With Friends",Music="Withfriends.mp3",DanceName="With Friends",Url=KDV_RAW.."With%20Friends.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},


{Name="Funny",Music="Funny.mp3",DanceName="Funny",Url=KDV_RAW.."Funny.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="CivillianYell",Music="CivillianYell.mp3",DanceName="CivillianYell",Url=KDV_RAW.."CivillianYell.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Looping The Rooms 2",Music="Looping 2.mp3",DanceName="Looping 2",Url=KDV_RAW.."Looping%202.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Hakari 3 (Lonely)",Music="Lonely.mp3",DanceName="Hakari3",Url=KDV_RAW.."Hakari3.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Hakari 3",Music="TUCA DONKA.mp3",DanceName="Hakari3",Url=KDV_RAW.."Hakari3.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Skeleton",Music="Sellywarcry.mp3",DanceName="Skeleton",Url=KDV_RAW.."Skeleton.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Someone Ships",Music="Idk.mp3",DanceName="Idk",Url=KDV_RAW.."Idk.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Golden Dandelion",Music="TsSoGolden.mp3",DanceName="TsSoGolden",Url=KDV_RAW.."TsSoGolden.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Retry Now",Music="RetryNow.mp3",DanceName="Retry Now",Url=KDV_RAW.."Retry%20Now.lua",Id="None",Offset=0,WalkSpeed=14,Looped=false,UseSoundPos=true,Alpha=.1},


{Name="Low Cortisol 2",Music="cortisol.mp3",DanceName="cortisol2",Url=KDV_RAW.."cortisol2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Metro Man 2",Music="Metro.mp3",DanceName="Metroman2",Url=KDV_RAW.."Metroman2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Medicine Teto (Igaku) 2",Music="Igaku2.mp3",DanceName="Igaku2",Url=KDV_RAW.."Igaku2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Hakari 4",Music="TUCA DONKA.mp3",DanceName="Hakari 4",Url=KDV_RAW.."Hakari%204.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Looping The Rooms 3",Music="Looping.mp3",DanceName="Looping 3",Url=KDV_RAW.."Looping%203.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Microwave",Music="Microwave.mp3",DanceName="Microwave",Url=KDV_RAW.."Microwave.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Lil Buddy Was Sick",Music="Lilbuddy.mp3",DanceName="LilBuddy",Url=KDV_RAW.."LilBuddy.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Low Quality",Music="LowQuality.mp3",DanceName="LowQuality",Url=KDV_RAW.."LowQuality.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},

{Name="Looping The Rooms 4",Music="Looping 2.mp3",DanceName="Looping4",Url=KDV_RAW.."Looping4.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Funny 2",Music="Funny2.mp3",DanceName="Funny2",Url=KDV_RAW.."Funny2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},

{Name="California Girls",Music="California.mp3",DanceName="California Girls",Url=KDV_RAW.."California%20Girls.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},

{Name="Doomer",Music="Doomer.mp3",DanceName="Doomer",Url=KDV_RAW.."Doomer.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},

{Name="Chegou 3",Music="Chegou 3.mp3",DanceName="Chegou 3",Url=KDV_RAW.."Chegou%203.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},
{Name="Hikari",Music="Hikari.mp3",DanceName="Hikari",Url=KDV_RAW.."Hikari.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},



{Name="Minos Prime",Music="Prime.mp3",DanceName="Minos Prime",Url=KDV_RAW.."Minos%20Prime.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Default Dance",Music="Fortnite.mp3",DanceName="Default Dance",Url=KDV_RAW.."Default%20Dance.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Omni Man",Music="omni.mp3",DanceName="omni",Url=KDV_RAW.."omni.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.015},
{Name="Unlockit SEWH",Music="Unlockit2.mp3",DanceName="Unlockit2",Url=KDV_RAW.."Unlockit2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Birdbrain Laggy",Music="BirdbrainAlt.mp3",DanceName="Birdbrainv2",Url=KDV_RAW.."Birdbrainv2.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Doomer Alt",Music="Doomer.mp3",DanceName="DoomerAlt",Url=KDV_RAW.."DoomerAlt.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=false,Alpha=.1},

{Name="Bouncin",Music="Bouncin.mp3",DanceName="Bouncin",Url=KDV_RAW.."Bouncin.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Static Alt",Music="Static.mp3",DanceName="StaticAlt",Url=KDV_RAW.."StaticAlt.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.050},
{Name="Miss The Quiet",Music="miss the quiet.mp3",DanceName="miss the quiet",Url=KDV_RAW.."miss%20the%20quiet.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Shucks",Music="shucks.mp3",DanceName="shucks",Url=KDV_RAW.."shucks.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Teto Territory",Music="teto territory.mp3",DanceName="teto territory",Url=KDV_RAW.."teto%20territory.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Analog horror funk",Music="Analog horror funk.mp3",DanceName="Analog horror funk",Url=KDV_RAW.."Analog%20horror%20funk.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Niche Baby",Music="ai niche baby.mp3",DanceName="ai niche baby",Url=KDV_RAW.."ai%20niche%20baby.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Konton Boogie",Music="konton boogie.mp3",DanceName="konton boogie",Url=KDV_RAW.."konton%20boogie.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Go mufasa",Music="go mufasa.mp3",DanceName="go mufasa",Url=KDV_RAW.."go%20mufasa.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Butcher Vanity",Music="butcher vanity.mp3",DanceName="butcher vanity",Url=KDV_RAW.."butcher%20vanity.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Hit the jackpot",Music="Hit the jackpot.mp3",DanceName="Hit the jackpot",Url=KDV_RAW.."Hit%20the%20jackpot.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},

{Name="Rodeo",Music="Rodeo.mp3",DanceName="Rodeo",Url=KDV_RAW.."Rodeo.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Epical",Music="Epical.mp3",DanceName="Epical",Url=KDV_RAW.."Epical.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Doom Mc Bringer",Music="Doom Mc Bringer.mp3",DanceName="Doom Mc Bringer",Url=KDV_RAW.."Doom%20Mc%20Bringer.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Hai Yorokonde",Music="Hai Yorokonde.mp3",DanceName="Hai Yorokonde",Url=KDV_RAW.."Hai%20Yorokonde.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Rickroll",Music="Rickroll.mp3",DanceName="Rickroll",Url=KDV_RAW.."Rickroll.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Montagem Xonada",Music="Xonada.mp3",DanceName="Xonada",Url=KDV_RAW.."Xonada.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Encore",Music="Encore.mp3",DanceName="Encore",Url=KDV_RAW.."Encore.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Chegou 3 Remake",Music="Chegou 3.mp3",DanceName="Chegou 2",Url=KDV_RAW.."Chegou%202.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Akage",Music="Akage.mp3",DanceName="Akage",Url=KDV_RAW.."Akage.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Japanese Meme",Music="Japan.mp3",DanceName="Japanese Meme",Url=KDV_RAW.."Japanese%20Meme.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Number",Music="Number.mp3",DanceName="Number",Url=KDV_RAW.."Number.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},

{Name="Macarena",Music="Macarena.mp3",DanceName="macarena",Url=KDV_RAW.."macarena.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},

{Name="Bang Bang Bang",Music="bangbangbang.mp3",DanceName="bangbangbang",Url=KDV_RAW.."bangbangbang.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Alter Ego",Music="alterego.mp3",DanceName="alterego",Url=KDV_RAW.."alterego.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Dai Dai Dai Kirai",Music="daidaidaikirai.mp3",DanceName="daidaidaikirai",Url=KDV_RAW.."daidaidaikirai.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Split Dance",Music="splitdance.mp3",DanceName="splitdance",Url=KDV_RAW.."splitdance.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Trust me!",Music="trustme.mp3",DanceName="trustmeloop",Url=KDV_RAW.."trustmeloop.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Lagtrain Alt",Music="Lagtrain.mp3",DanceName="LagtrainAlt",Url=KDV_RAW.."LagtrainAlt.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},

{Name="Tetoris",Music="Tetoris.mp3",DanceName="Tetoris",Url=KDV_RAW.."Tetoris.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="PP music",Music="Pp music.mp3",DanceName="PPmusic",Url=KDV_RAW.."PPmusic.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Toothless",Music="Toothless.mp3",DanceName="Toothless",Url=KDV_RAW.."Toothless.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Name This",Music="Name This.mp3",DanceName="Name This Dance",Url=KDV_RAW.."Name%20This%20Dance.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Rat 4",Music="Rat.mp3",DanceName="Rat4",Url=KDV_RAW.."Rat4.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Encore 1",Music="Encore.mp3",DanceName="Encore 1",Url=KDV_RAW.."Encore%201.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},

{Name="Shucks Mid Scene",Music="Angry Shucks.mp3",DanceName="Shucks Mid Scene",Url=KDV_RAW.."Shucks%20Mid%20Scene.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=10},
{Name="AVGN",Music="avgn.mp3",DanceName="avgn",Url=KDV_RAW.."avgn.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Catch My Heart",Music="catchmyheart.mp3",DanceName="catchmyheart",Url=KDV_RAW.."catchmyheart.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Psycho Teddy",Music="psychoteddy.mp3",DanceName="psychoteddy",Url=KDV_RAW.."psychoteddy.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Hai Yorokonde",Music="HaiYorokonde.mp3",DanceName="HaiYorokonde",Url=KDV_RAW.."HaiYorokonde.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Jung Justice",Music="JungJustice.mp3",DanceName="JungJustice",Url=KDV_RAW.."JungJustice.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Streetcat",Music="Streetcat.mp3",DanceName="Streetcat",Url=KDV_RAW.."Streetcat.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="FUKKIRETA",Music="FUKKIRETA.mp3",DanceName="FUKKIRETA",Url=KDV_RAW.."FUKKIRETA.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Pon Pon",Music="PonPon.mp3",DanceName="PonPon",Url=KDV_RAW.."PonPon.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},
{Name="Lord Verity",Music="lordverity.mp3",DanceName="lordverity",Url=KDV_RAW.."lordverity.lua",Id="None",Offset=0,WalkSpeed=14,Looped=true,UseSoundPos=true,Alpha=.1},

}

local ControlsList={
{Page=1,Key='Q',Dance='Rat 1'},
{Page=1,Key='E',Dance='Boogie'},
{Page=1,Key='R',Dance='Assumptions'},
{Page=1,Key='T',Dance='Egypt'},
{Page=1,Key='Y',Dance='Flop'},
{Page=1,Key='U',Dance='Caramell'},
{Page=1,Key='F',Dance='Heel Toe Hop'},
{Page=1,Key='G',Dance='Gangnam'},
{Page=1,Key='P',Dance='Bomb Monkey'},
{Page=1,Key='J',Dance='Starlit'},
{Page=1,Key='K',Dance='DR'},
{Page=1,Key='L',Dance='Griddy'},
{Page=1,Key='Z',Dance='Luxurious'},
{Page=1,Key='X',Dance='Kazot'},
{Page=1,Key='H',Dance='Domino'},
{Page=1,Key='V',Dance='Liar'},
{Page=1,Key='C',Dance='Mesmerizer'},
{Page=1,Key='N',Dance='Box Swing'},
{Page=1,Key=',',Dance='Static'},
{Page=1,Key='[',Dance='Prism'},
{Page=1,Key=']',Dance='Headlock'},
{Page=1,Key='B',Dance='Hakari'},
{Page=1,Key='-',Dance='Commercial'},
{Page=2,Key='Q',Dance='XO'},
{Page=2,Key='E',Dance='Soda'},
{Page=2,Key='R',Dance='L4U'},
{Page=2,Key='T',Dance='Assumptions Shuffle'},
{Page=2,Key='Y',Dance='Peashooter'},
{Page=2,Key='H',Dance='Distraction'},
{Page=2,Key='G',Dance='ItBurns'},
{Page=2,Key='F',Dance='Chronoshift'},
{Page=2,Key='J',Dance='Keep Up'},
{Page=2,Key='K',Dance='Boombox'},
{Page=2,Key='U',Dance='Bloodpop'},
{Page=2,Key='N',Dance='Sit'},
{Page=2,Key='Z',Dance='Two'},
{Page=2,Key='X',Dance='Heavylove'},
{Page=2,Key='C',Dance='Million'},
{Page=2,Key='V',Dance='BJ'},
{Page=2,Key='B',Dance='Savor'},
{Page=2,Key='P',Dance='Yamero'},
{Page=2,Key=',',Dance='Angel'},
{Page=2,Key='-',Dance='Club'},
{Page=2,Key='[',Dance='Runaway'},
{Page=2,Key=']',Dance='MioHonda'},
{Page=2,Key='L',Dance='Firework'},
{Page=3,Key='Q',Dance='C14'},
{Page=3,Key='E',Dance='Slickback'},
{Page=3,Key='R',Dance='Doodle'},
{Page=3,Key='T',Dance='Goat'},
{Page=3,Key='Y',Dance='Bumblebee'},
{Page=3,Key='U',Dance='Stock'},
{Page=3,Key='P',Dance='Rat 2'},
{Page=3,Key='F',Dance='Shuba Duck'},
{Page=3,Key='G',Dance='Lemon'},
{Page=3,Key='H',Dance='Birdbrain'},
{Page=3,Key='J',Dance='Fein'},
{Page=3,Key='K',Dance='Popipo'},
{Page=3,Key='L',Dance='Pickup'},
{Page=3,Key='Z',Dance='Yourself'},
{Page=3,Key='X',Dance='Sinful'},
{Page=3,Key='C',Dance='Spooky'},
{Page=3,Key='V',Dance='JK'},
{Page=3,Key='B',Dance='KJ'},
{Page=3,Key='N',Dance='CrissCross'},
{Page=3,Key=',',Dance='Brain'},
{Page=3,Key='[',Dance='Espresso'},
{Page=3,Key=']',Dance='Rakuten'},
{Page=3,Key='-',Dance='Torture'},
{Page=4,Key='Q',Dance='Unlockit'},
{Page=4,Key='E',Dance='Smooth Moves'},
{Page=4,Key='R',Dance='Lagtrain'},
{Page=4,Key='T',Dance='Suki'},
{Page=4,Key='Y',Dance='Cafeteria'},
{Page=4,Key='U',Dance='Dare'},
{Page=4,Key='P',Dance='Tenna 1'},
{Page=4,Key='F',Dance='Insanity'},
{Page=4,Key='G',Dance='Tenna 2'},
{Page=4,Key='H',Dance='Rambunctious'},
{Page=4,Key='J',Dance='Side Shuffle'},
{Page=4,Key='K',Dance='Electo'},
{Page=4,Key='L',Dance='Step'},
{Page=4,Key='Z',Dance='Apple Pen'},
{Page=4,Key='X',Dance='Crank That'},
{Page=4,Key='C',Dance='TakeDown'},
{Page=4,Key='V',Dance='Going Down'},
{Page=4,Key='B',Dance='Spamton'},
{Page=4,Key='N',Dance='Kemusan'},
{Page=4,Key=',',Dance='Im Ok'},
{Page=4,Key='-',Dance='Igaku'},
{Page=4,Key='[',Dance='Headlock 2'},
{Page=4,Key=']',Dance='Guli Guli'},
{Page=5,Key='Q',Dance='Results'},
{Page=5,Key='E',Dance='Static 2'},
{Page=5,Key='R',Dance='Billy 2'},
{Page=5,Key='T',Dance='Yell 2'},
{Page=5,Key='Y',Dance='Yell 3'},
{Page=5,Key='U',Dance='Yell 1'},
{Page=5,Key='P',Dance='Touch'},
{Page=5,Key='F',Dance='Lonely'},
{Page=5,Key='G',Dance='Rat 3'},
{Page=5,Key='H',Dance='Uh'},
{Page=5,Key='J',Dance='CyberBop'},
{Page=5,Key='K',Dance='Invincible'},
{Page=5,Key='L',Dance='Jumpstyle'},
{Page=5,Key='Z',Dance='BreakDance'},
{Page=5,Key='X',Dance='BreakDance 2005'},
{Page=5,Key='C',Dance='Requiem'},
{Page=5,Key='V',Dance='Metro Man'},
{Page=5,Key='B',Dance='Crack Down'},
{Page=5,Key='N',Dance='Smug Dance'},
{Page=5,Key=']',Dance='Wait'},
{Page=5,Key='[',Dance='Jumpstyle 1'},
{Page=5,Key='-',Dance='Keep Up 1'},
{Page=5,Key=',',Dance='Livesey'},
{Page=6,Key='Q',Dance='Mesmerizer 1'},
{Page=6,Key='E',Dance='Pokedance'},
{Page=6,Key='R',Dance='Takino'},
{Page=6,Key='T',Dance='Spoken For'},
{Page=6,Key='Y',Dance='Get Down'},
{Page=6,Key='U',Dance='GEverybody Gangnam'},
{Page=6,Key='P',Dance='low cortisol'},
{Page=6,Key='F',Dance='retry niw'},
{Page=6,Key='G',Dance='Cry For Me'},
{Page=6,Key='H',Dance='looping the rooms 3'},
}


local ImportedKeyOrder={
{Name="q",Display="Q"},{Name="e",Display="E"},{Name="r",Display="R"},{Name="t",Display="T"},
{Name="y",Display="Y"},{Name="u",Display="U"},{Name="p",Display="P"},{Name="f",Display="F"},
{Name="g",Display="G"},{Name="h",Display="H"},{Name="j",Display="J"},{Name="k",Display="K"},
{Name="l",Display="L"},{Name="z",Display="Z"},{Name="x",Display="X"},{Name="c",Display="C"},
{Name="v",Display="V"},{Name="b",Display="B"},{Name="n",Display="N"},{Name="minus",Display="-"},
{Name="comma",Display=","},{Name="leftbracket",Display="["},{Name="rightbracket",Display="]"}
}

local ImportedBindings={}
local ImportedStartPage=7




local function NormalizeDuplicateDanceName(value)
return string.lower((tostring(value or ""):gsub("[^%w]","")))
end


local ExistingDanceAliases={
["whensomeoneships"]="someoneships",
["someoneisshipping"]="someoneships",
["c14"]="c14",
["boogiedown"]="boogie",
["caramelldansen"]="caramell",
["swagwalk"]="dr",
["kazotsky"]="kazot",
["liardancer"]="liar",
["static1"]="static",
["prismshuffle"]="prism",
["commercialbreak"]="commercial",
["sodapop"]="soda",
["assumptiosshuffle"]="assumptionsshuffle",
["veryhot"]="itburns",
["leftright"]="two",
["billiejean"]="bj",
["sillybilly1"]="yourself",
["miohondastep"]="step",
["sillybilly2"]="billy2",
["hakarilonely"]="lonely",
["savorw"]="savor",
["clubpenguin"]="club",
["goateddance"]="goat",
["stockshuffle"]="stock",
["lemonmelon"]="lemon",
["toomuchbrain"]="brain",
["electroswing"]="electo",
["medicinetetoigaku"]="igaku",
["guli"]="guliguli",
["outoftouch"]="touch",
["liveseywalk"]="livesey",
["everybodygangnam"]="geverybodygangnam",
["retrynow"]="retryniw"
}

local function CanonicalDuplicateDanceName(value)
local raw=tostring(value or "")
if raw:find("窪園チヨコ",1,true) or raw:find("3年C組14番",1,true) then
return "c14"
end
local normalized=NormalizeDuplicateDanceName(raw)
return ExistingDanceAliases[normalized] or normalized
end

local SeenDanceNames={}
for _,control in ipairs(ControlsList) do
if control.Dance then
local normalized=CanonicalDuplicateDanceName(control.Dance)
if normalized~="" then
SeenDanceNames[normalized]=true
end
end
end

local UniqueImportedDances={}
local ExistingImportedNames={}
for _,danceData in ipairs(ImportedTableOfDances) do
if not tostring(danceData.DanceName or ""):match("^Yuni_") then
ExistingImportedNames[CanonicalDuplicateDanceName(danceData.Name)]=true
end
end
for _,danceData in ipairs(ImportedTableOfDances) do
local normalized=CanonicalDuplicateDanceName(danceData.Name)
if normalized~="" and not SeenDanceNames[normalized] and (not tostring(danceData.DanceName or ""):match("^Yuni_") or not ExistingImportedNames[normalized]) then
SeenDanceNames[normalized]=true
table.insert(UniqueImportedDances,danceData)
end
end

for index,danceData in ipairs(UniqueImportedDances) do
local keyData=ImportedKeyOrder[((index-1)%#ImportedKeyOrder)+1]
local dancePage=ImportedStartPage+math.floor((index-1)/#ImportedKeyOrder)
ImportedBindings[dancePage]=ImportedBindings[dancePage] or {}
ImportedBindings[dancePage][keyData.Name]=danceData
table.insert(ControlsList,{Page=dancePage,Key=keyData.Display,Dance=danceData.Name,Data=danceData})
if danceData.Music and danceData.Music~="None" and not table.find(validAudioFiles,danceData.Music) then
table.insert(validAudioFiles,danceData.Music)
end
end

local MAX_DANCE_PAGE=ImportedStartPage+math.max(0,math.ceil(#UniqueImportedDances/#ImportedKeyOrder)-1)

local FAVORITES_PAGE=MAX_DANCE_PAGE+1
local FAVORITES_FILE="KRYSTALDANCE/favourites.json"
local HttpService=game:GetService("HttpService")
local FavoriteEntries={}
local FavoriteBindings={}

local function NormalizeDanceName(value)
return string.lower((tostring(value or ""):gsub("[^%w]","")))
end

local DanceDataLookup={}
for _,danceData in ipairs(ImportedTableOfDances) do
local names={
danceData.Name,
danceData.DanceName
}
for _,name in ipairs(names) do
local normalized=NormalizeDanceName(name)
if normalized~="" and not DanceDataLookup[normalized] then
DanceDataLookup[normalized]=danceData
end
end
end

for _,entry in ipairs(ControlsList) do
if not entry.Data then
entry.Data=DanceDataLookup[NormalizeDanceName(entry.Dance)]
end
end

local function FavoriteMatches(a,b)
return tonumber(a.Page)==tonumber(b.Page)
and tostring(a.Key)==tostring(b.Key)
and tostring(a.Dance)==tostring(b.Dance)
end

local function IsFavorite(entry)
for _,favorite in ipairs(FavoriteEntries) do
if FavoriteMatches(favorite,entry) then
return true
end
end
return false
end

local function RebuildFavoriteBindings()
FavoriteBindings={}
for index,entry in ipairs(FavoriteEntries) do
local keyData=ImportedKeyOrder[index]
if not keyData then
break
end
FavoriteBindings[keyData.Name]=entry
entry.FavoriteKey=keyData.Display
end
end

local function SaveFavorites()
local serializable={}
for _,entry in ipairs(FavoriteEntries) do
serializable[#serializable+1]={
Page=entry.Page,
Key=entry.Key,
Dance=entry.Dance
}
end
pcall(function()
writefile(FAVORITES_FILE,HttpService:JSONEncode(serializable))
end)
end

local function LoadFavorites()
if not isfile or not isfile(FAVORITES_FILE) then
return
end

local ok,data=pcall(function()
return HttpService:JSONDecode(readfile(FAVORITES_FILE))
end)
if not ok or type(data)~="table" then
return
end

for _,saved in ipairs(data) do
for _,entry in ipairs(ControlsList) do
if FavoriteMatches(saved,entry) and #FavoriteEntries<#ImportedKeyOrder then
FavoriteEntries[#FavoriteEntries+1]=entry
break
end
end
end

RebuildFavoriteBindings()
end

local function ToggleFavorite(entry)
for index,favorite in ipairs(FavoriteEntries) do
if FavoriteMatches(favorite,entry) then
table.remove(FavoriteEntries,index)
RebuildFavoriteBindings()
SaveFavorites()
return false
end
end

if #FavoriteEntries>=#ImportedKeyOrder then
notify("Favourites page is full")
return nil
end

FavoriteEntries[#FavoriteEntries+1]=entry
RebuildFavoriteBindings()
SaveFavorites()
return true
end

local FavoriteKeyCodeMap={
["-"]=Enum.KeyCode.Minus,
[","]=Enum.KeyCode.Comma,
["["]=Enum.KeyCode.LeftBracket,
["]"]=Enum.KeyCode.RightBracket
}

local function GetControlKeyCode(displayKey)
if FavoriteKeyCodeMap[displayKey] then
return FavoriteKeyCodeMap[displayKey]
end
local ok,keyCode=pcall(function()
return Enum.KeyCode[string.upper(tostring(displayKey))]
end)
if ok then
return keyCode
end
return nil
end

local FavoriteReplayBusy=false
local function ReplayControlEntry(entry)
if FavoriteReplayBusy then
return
end

local keyCode=GetControlKeyCode(entry.Key)
if not keyCode then
notify("Could not replay favourite: "..tostring(entry.Dance))
return
end

FavoriteReplayBusy=true
task.spawn(function()
local VirtualInputManager=game:GetService("VirtualInputManager")
mode=tonumber(entry.Page) or 1
Page.Text=tostring(mode)

VirtualInputManager:SendKeyEvent(true,keyCode,false,game)
task.wait()
VirtualInputManager:SendKeyEvent(false,keyCode,false,game)
task.wait(.05)

mode=FAVORITES_PAGE
Page.Text=tostring(FAVORITES_PAGE)
FavoriteReplayBusy=false
end)
end

LoadFavorites()


local function PlayImportedDance(danceData,keyName)
if not danceData then return false end
if dancing then
char.Humanoid.WalkSpeed=14*char:GetScale()
stopanim()
return true
end
stopanim()
if danceData.IntroLoop then
local parts=danceData.IntroLoop
local introAnimation=LoadDance(parts.IntroDance,parts.IntroUrl)
local loopAnimation=LoadDance(parts.LoopDance,parts.LoopUrl)
local introAudio=DanceAsset(parts.IntroMusic)
local loopAudio=DanceAsset(parts.LoopMusic)
if not introAnimation or not loopAnimation or introAudio=="" or loopAudio=="" then
notify("Darling Dance: failed to load intro or loop")
return true
end
dancing=true
Playsound.Volume=0
char.Humanoid.WalkSpeed=(tonumber(danceData.WalkSpeed) or 14)*char:GetScale()
Info(danceData.Name,keyName)
sound69:Stop()
sound69.Looped=false
sound69.SoundId=introAudio
sound69.TimePosition=0
local loopSound=sound69:Clone()
loopSound.Name="DarlingDanceLoopSound"
loopSound.SoundId=loopAudio
loopSound.Looped=true
loopSound.TimePosition=0
loopSound.Parent=sound69.Parent
pcall(function()
game:GetService("ContentProvider"):PreloadAsync({loopSound})
end)
playanim(introAnimation,1,true,nil,false)
sound69:Play()
local token=DarlingDanceToken
local introTrack=currentanim
local introLength=introTrack and introTrack.Length or 0
local switched=false
DarlingDanceConnection=RunService.PreSimulation:Connect(function()
if token~=DarlingDanceToken or not dancing then
loopSound:Stop()
loopSound:Destroy()
if DarlingDanceConnection then DarlingDanceConnection:Disconnect() DarlingDanceConnection=nil end
return
end
if switched then return end
if not introTrack or currentanim~=introTrack then return end
local pos=introTrack.TimePosition or 0
if introLength<=0 then return end
local remaining=introLength-pos
if remaining>1/60 and introTrack.IsPlaying then return end
switched=true
local overflow=math.max(0,-remaining)
if DarlingDanceConnection then DarlingDanceConnection:Disconnect() DarlingDanceConnection=nil end
if token~=DarlingDanceToken or not dancing then loopSound:Destroy() return end
playanim(loopAnimation,1,true,nil,true)
if currentanim then currentanim.TimePosition=math.min(overflow,math.max(0,currentanim.Length-.001)) end
sound69:Stop()
loopSound:Play()
local cleanup
cleanup=RunService.Heartbeat:Connect(function()
if token~=DarlingDanceToken or not dancing or not loopSound.Parent then
if cleanup then cleanup:Disconnect() end
loopSound:Stop()
loopSound:Destroy()
end
end)
end)
return true
end
dancing=true
Playsound.Volume=0
task.wait(.005)
char.Humanoid.WalkSpeed=(tonumber(danceData.WalkSpeed) or 14)*char:GetScale()
sound69.PlaybackSpeed=1
sound69.Looped=true
sound69.TimePosition=tonumber(danceData.Offset) or 0
if danceData.Music and danceData.Music~="None" then
sound69.SoundId=DanceAsset(danceData.Music)
end
Info(danceData.Name,keyName)
local animation
if danceData.Url and danceData.Url~="None" and danceData.DanceName and danceData.DanceName~="None" then
animation=LoadDance(danceData.DanceName,danceData.Url)
elseif danceData.Id and danceData.Id~="None" then
animation=tonumber(danceData.Id) or danceData.Id
end
if sound69.SoundId and sound69.SoundId~="" then
sound69:Play()
end
if animation then
playanim(animation)
else
notify("Animation unavailable: "..tostring(danceData.Name))
stopanim()
end
return true
end


local MobileControls=Instance.new("Frame")
MobileControls.Name="KDV3MobileControls"
MobileControls.Parent=ScreenGui
MobileControls.Size=UDim2.fromOffset(244,48)
MobileControls.Position=UDim2.new(1,-254,1,-108)
MobileControls.BackgroundColor3=Color3.fromRGB(15,15,15)
MobileControls.BorderSizePixel=1
MobileControls.BorderColor3=Color3.fromRGB(85,85,85)
MobileControls.Visible=game:GetService("UserInputService").TouchEnabled
local MobileIndex=1
local MobileEntries=UniqueImportedDances
local function MobileButton(text,x,width,callback)
local button=Instance.new("TextButton")
button.Parent=MobileControls
button.Position=UDim2.fromOffset(x,5)
button.Size=UDim2.fromOffset(width,38)
button.Text=text
button.TextSize=15
button.Font=Enum.Font.Code
button.TextColor3=Color3.new(1,1,1)
button.BackgroundColor3=Color3.fromRGB(35,35,35)
button.BorderColor3=Color3.fromRGB(85,85,85)
button.Activated:Connect(callback)
return button
end
local MobileName
MobileButton("<",5,34,function()
MobileIndex=(MobileIndex-2)%#MobileEntries+1
MobileName.Text=MobileEntries[MobileIndex].Name
end)
MobileName=MobileButton("",44,119,function()
if MobileEntries[MobileIndex] then
if dancing then stopanim() end
PlayImportedDance(MobileEntries[MobileIndex],"MOBILE")
end
end)
MobileButton(">",168,34,function()
MobileIndex=MobileIndex%#MobileEntries+1
MobileName.Text=MobileEntries[MobileIndex].Name
end)
MobileButton("X",207,32,function() stopanim() end)
if #MobileEntries>0 then MobileName.Text=MobileEntries[MobileIndex].Name end
MobileName.TextScaled=true
MobileName.TextSize=13

local function PrimStyle(object, role)
if not object or not object:IsA("GuiObject") then return end
if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
object.Font=Enum.Font.Sarpanch
object.TextScaled=false
if role=="title" then object.TextSize=20
elseif role=="hint" then object.TextSize=14
elseif role=="row" then object.TextSize=16
else object.TextSize=16 end
object.TextColor3=Color3.fromRGB(240,242,247)
end
if role=="panel" then object.BackgroundColor3=Color3.fromRGB(38,38,38)
elseif role=="row" then object.BackgroundColor3=Color3.fromRGB(29,29,29)
elseif role=="field" then object.BackgroundColor3=Color3.fromRGB(38,38,38)
elseif role=="button" then object.BackgroundColor3=Color3.fromRGB(79,79,79) end
if role~="hint" then
object.BorderSizePixel=0
for _,child in ipairs(object:GetChildren()) do
if child:IsA("UICorner") then child.CornerRadius=UDim.new(0,4) end
end
end
end
local function PrimOutline(object)
if not object then return end
local stroke=object:FindFirstChild("PrimStyleOutline")
if not stroke then stroke=Instance.new("UIStroke");stroke.Name="PrimStyleOutline";stroke.Parent=object end
stroke.Color=Color3.fromRGB(86,86,86)
stroke.Thickness=1
stroke.Transparency=0
end

PrimStyle(ui,"panel")
PrimStyle(title,"title")
title.TextSize=21
PrimStyle(version,"hint")
PrimStyle(EngineLabel,"hint")
EngineLabel.TextSize=15
PrimStyle(EngineButton,"button")
methodText.Font=Enum.Font.Sarpanch
methodText.TextSize=17
methodArrow.Font=Enum.Font.Sarpanch
methodArrow.TextSize=15
PrimStyle(REANIMATE,"button")
PrimStyle(Run1,"button")
PrimStyle(Stop1,"button")
PrimOutline(ui)
local ControlsToggle=Instance.new("TextButton")
ControlsToggle.Name="Controls"
ControlsToggle.Parent=ScreenGui
ControlsToggle.Size=UDim2.fromOffset(152,34)
ControlsToggle.Position=UDim2.new(0,12,0.5,6)
ControlsToggle.BackgroundColor3=Color3.fromRGB(79,79,79)
ControlsToggle.BorderSizePixel=1
ControlsToggle.BorderColor3=Color3.fromRGB(77,77,82)
ControlsToggle.Font=Enum.Font.Code
ControlsToggle.Text="DANCES / KEYS"
ControlsToggle.TextColor3=Color3.new(1,1,1)
ControlsToggle.TextScaled=false
ControlsToggle.TextSize=15


local ControlsPanel=Instance.new("Frame")
ControlsPanel.Name="ControlsPanel"
ControlsPanel.Parent=ScreenGui
ControlsPanel.Size=UDim2.fromOffset(460,510)
ControlsPanel.Position=UDim2.new(0,174,0.5,-255)
ControlsPanel.BackgroundColor3=Color3.fromRGB(38,38,38)
ControlsPanel.BorderSizePixel=0
ControlsPanel.Visible=false
ControlsPanel.Active=true
ControlsPanel.Draggable=true

local controlsCorner=Instance.new("UICorner",ControlsPanel)
controlsCorner.CornerRadius=UDim.new(0,4)
local ControlsStroke=Instance.new("UIStroke",ControlsPanel)
ControlsStroke.Thickness=2
ControlsStroke.Transparency=.45

local ControlsTitle=Instance.new("TextLabel")
ControlsTitle.Parent=ControlsPanel
ControlsTitle.Size=UDim2.new(1,-50,0,40)
ControlsTitle.Position=UDim2.new(0,12,0,2)
ControlsTitle.BackgroundTransparency=1
ControlsTitle.Font=Enum.Font.Code
ControlsTitle.Text="DANCE LIBRARY  /  CONTROLS"
ControlsTitle.TextColor3=Color3.new(1,1,1)
ControlsTitle.TextScaled=false
ControlsTitle.TextSize=18
ControlsTitle.TextXAlignment=Enum.TextXAlignment.Left

local ControlsClose=Instance.new("TextButton")
ControlsClose.Parent=ControlsPanel
ControlsClose.Size=UDim2.new(0,36,0,36)
ControlsClose.Position=UDim2.new(1,-40,0,4)
ControlsClose.BackgroundColor3=Color3.fromRGB(37,37,40)
ControlsClose.BorderSizePixel=0
ControlsClose.Font=Enum.Font.Arcade
ControlsClose.Text="X"
ControlsClose.TextColor3=Color3.new(1,1,1)
ControlsClose.TextScaled=false
ControlsClose.TextSize=15
Instance.new("UICorner",ControlsClose).CornerRadius=UDim.new(0,5)


local ControlsSearch=Instance.new("TextBox")
ControlsSearch.Parent=ControlsPanel
ControlsSearch.Size=UDim2.new(1,-24,0,34)
ControlsSearch.Position=UDim2.new(0,12,0,46)
ControlsSearch.BackgroundColor3=Color3.fromRGB(45,45,45)
ControlsSearch.BorderSizePixel=0
ControlsSearch.ClearTextOnFocus=false
ControlsSearch.Font=Enum.Font.Code
ControlsSearch.PlaceholderText="Search name, page or key..."
ControlsSearch.Text=""
ControlsSearch.TextColor3=Color3.new(1,1,1)
ControlsSearch.PlaceholderColor3=Color3.fromRGB(170,170,170)
ControlsSearch.TextSize=15
Instance.new("UICorner",ControlsSearch).CornerRadius=UDim.new(0,5)


local Predownload=Instance.new("TextButton")
Predownload.Parent=ControlsPanel
Predownload.Size=UDim2.new(1,-24,0,36)
Predownload.Position=UDim2.new(0,12,0,86)
Predownload.BackgroundColor3=Color3.fromRGB(55,55,55)
Predownload.BorderSizePixel=0
Predownload.Font=Enum.Font.Code
Predownload.Text="PREDOWNLOAD ALL"
Predownload.TextColor3=Color3.new(1,1,1)
Predownload.TextScaled=false
Predownload.TextSize=15
Instance.new("UICorner",Predownload).CornerRadius=UDim.new(0,5)


local ControlsListFrame=Instance.new("ScrollingFrame")
ControlsListFrame.Parent=ControlsPanel
ControlsListFrame.Size=UDim2.new(1,-24,1,-134)
ControlsListFrame.Position=UDim2.new(0,12,0,128)
ControlsListFrame.BackgroundTransparency=1
ControlsListFrame.BorderSizePixel=0
ControlsListFrame.ScrollBarThickness=6
ControlsListFrame.AutomaticCanvasSize=Enum.AutomaticSize.Y
ControlsListFrame.CanvasSize=UDim2.new()
local ControlsLayout=Instance.new("UIListLayout",ControlsListFrame)
ControlsLayout.Padding=UDim.new(0,4)
ControlsLayout.SortOrder=Enum.SortOrder.LayoutOrder

local ControlRows={}

local function UpdateControlRow(item)
local favoriteEntry=nil
for _,favorite in ipairs(FavoriteEntries) do
if FavoriteMatches(favorite,item.Entry) then
favoriteEntry=favorite
break
end
end

if favoriteEntry then
item.Label.Text="[FAV "..tostring(favoriteEntry.FavoriteKey or "?").."]  P"..item.Entry.Page.."  ["..item.Entry.Key.."]  "..item.Entry.Dance
item.Label.BackgroundColor3=Color3.fromRGB(65,65,65)
else
item.Label.Text="P"..item.Entry.Page.."  ["..item.Entry.Key.."]  "..item.Entry.Dance
item.Label.BackgroundColor3=Color3.fromRGB(29,29,29)
end
end

local function RefreshControlRows()
for _,item in ipairs(ControlRows) do
UpdateControlRow(item)
end
end

for index,entry in ipairs(ControlsList) do
local row=Instance.new("TextButton")
row.Parent=ControlsListFrame
row.Size=UDim2.new(1,-4,0,38)
row.BackgroundColor3=Color3.fromRGB(29,29,29)
row.BorderSizePixel=0
row.AutoButtonColor=false
row.Font=Enum.Font.Code
row.Text=""
row.TextColor3=Color3.new(1,1,1)
row.TextSize=14
row.TextXAlignment=Enum.TextXAlignment.Left
row.TextWrapped=true
row.LayoutOrder=index

local rowCorner=Instance.new("UICorner",row)
rowCorner.CornerRadius=UDim.new(0,5)
local padding=Instance.new("UIPadding",row)
padding.PaddingLeft=UDim.new(0,8)

local favoriteButton=Instance.new("TextButton")
favoriteButton.Name="Favorite"
favoriteButton.Parent=row
favoriteButton.AnchorPoint=Vector2.new(1,0.5)
favoriteButton.Position=UDim2.new(1,-5,0.5,0)
favoriteButton.Size=UDim2.new(0,44,0,28)
favoriteButton.BackgroundColor3=Color3.fromRGB(72,72,72)
favoriteButton.BorderSizePixel=0
favoriteButton.Font=Enum.Font.Code
favoriteButton.Text="FAV"
favoriteButton.TextColor3=Color3.new(1,1,1)
favoriteButton.TextSize=12
favoriteButton.ZIndex=row.ZIndex+1


local favCorner=Instance.new("UICorner",favoriteButton)
favCorner.CornerRadius=UDim.new(0,5)
local item={Label=row,Entry=entry,FavoriteButton=favoriteButton}
ControlRows[#ControlRows+1]=item
UpdateControlRow(item)

local function toggleThisFavorite()
local state=ToggleFavorite(entry)
if state==nil then return end
RefreshControlRows()
if state then
notify("Favourited: "..entry.Dance)
else
notify("Removed favourite: "..entry.Dance)
end
end


row.MouseButton2Click:Connect(toggleThisFavorite)
favoriteButton.Activated:Connect(toggleThisFavorite)



row.Activated:Connect(function()
    if entry.Data then
        PlayImportedDance(entry.Data, tostring(entry.Key))
        return
    end


    local keyCode=GetControlKeyCode(entry.Key)
    if not keyCode then
        notify("Could not play: "..tostring(entry.Dance))
        return
    end

    local oldMode=mode
    mode=tonumber(entry.Page) or 1
    Page.Text=tostring(mode)

    task.spawn(function()
        local VirtualInputManager=game:GetService("VirtualInputManager")
        VirtualInputManager:SendKeyEvent(true,keyCode,false,game)
        task.wait()
        VirtualInputManager:SendKeyEvent(false,keyCode,false,game)
        task.wait(.05)

        if mode==(tonumber(entry.Page) or 1) then
            Page.Text=tostring(mode)
        else
            Page.Text=tostring(oldMode)
        end
    end)
end)
end

local ControlsCount=Instance.new("TextLabel")
ControlsCount.Parent=ControlsPanel
ControlsCount.BackgroundTransparency=1
ControlsCount.Position=UDim2.new(0,12,1,-20)
ControlsCount.Size=UDim2.new(1,-24,0,18)
ControlsCount.Font=Enum.Font.Code
ControlsCount.TextSize=12
ControlsCount.TextXAlignment=Enum.TextXAlignment.Left
ControlsCount.TextColor3=Color3.fromRGB(145,145,145)
ControlsListFrame.Size=UDim2.new(1,-24,1,-155)
local function FilterControls()
local query=string.lower(ControlsSearch.Text):gsub("^%s+",""):gsub("%s+$","")
local visible=0
for _,item in ipairs(ControlRows) do
local haystack=string.lower(tostring(item.Entry.Dance).." page "..tostring(item.Entry.Page).." p"..tostring(item.Entry.Page).." "..tostring(item.Entry.Key))
local match=query=="" or string.find(haystack,query,1,true)~=nil
item.Label.Visible=match
if match then visible+=1 end
end
ControlsCount.Text=tostring(visible).." / "..tostring(#ControlRows).." dances    |    click to play    |    FAV to save"
end
for _,element in ipairs({ControlsToggle,ControlsClose,ControlsSearch,Predownload}) do
if element:IsA("GuiButton") or element:IsA("TextBox") then
 element.Font=Enum.Font.Code
 element.BorderSizePixel=1
 element.BorderColor3=Color3.fromRGB(75,75,80)
end
end
PrimStyle(ControlsToggle,"button")
ControlsToggle.TextSize=16
PrimStyle(ControlsPanel,"panel")
PrimStyle(ControlsTitle,"title")
PrimStyle(ControlsClose,"button")
PrimStyle(ControlsSearch,"field")
PrimStyle(Predownload,"button")
PrimStyle(ControlsCount,"hint")
PrimOutline(ControlsPanel)
PrimOutline(ControlsSearch)
for _,item in ipairs(ControlRows) do
PrimStyle(item.Label,"row")
item.Label.TextSize=16
PrimStyle(item.FavoriteButton,"button")
item.FavoriteButton.TextSize=14
end
ControlsSearch:GetPropertyChangedSignal("Text"):Connect(FilterControls)
FilterControls()
ControlsToggle.MouseButton1Click:Connect(function() ControlsPanel.Visible=not ControlsPanel.Visible end)
ControlsClose.MouseButton1Click:Connect(function() ControlsPanel.Visible=false end)


;(function()
local SuggestionHttpService=game:GetService("HttpService")

local SuggestionButton=Instance.new("TextButton")
SuggestionButton.Name="Suggest"
SuggestionButton.Parent=ScreenGui
SuggestionButton.Size=UDim2.fromOffset(152,34)
SuggestionButton.Position=UDim2.new(0,12,0.5,-36)
SuggestionButton.BackgroundColor3=Color3.fromRGB(79,79,79)
SuggestionButton.BorderSizePixel=1
SuggestionButton.BorderColor3=Color3.fromRGB(77,77,82)
SuggestionButton.Font=Enum.Font.Code
SuggestionButton.Text="SUGGEST"
SuggestionButton.TextColor3=Color3.new(1,1,1)
SuggestionButton.TextScaled=false
SuggestionButton.TextSize=14

local SuggestionStroke=Instance.new("UIStroke",SuggestionButton)
SuggestionStroke.Transparency=.55

local SuggestionFrame=Instance.new("Frame")
SuggestionFrame.Name="SuggestionPanel"
SuggestionFrame.Parent=ScreenGui
SuggestionFrame.Size=UDim2.new(0,380,0,240)
SuggestionFrame.Position=UDim2.new(0,174,0.5,-120)
SuggestionFrame.BackgroundColor3=Color3.fromRGB(38,38,38)
SuggestionFrame.BorderSizePixel=0
SuggestionFrame.Visible=false
SuggestionFrame.Active=true
SuggestionFrame.Draggable=true

local SuggestionPanelStroke=Instance.new("UIStroke",SuggestionFrame)
SuggestionPanelStroke.Thickness=2
SuggestionPanelStroke.Transparency=.45

local SuggestionTitle=Instance.new("TextLabel")
SuggestionTitle.Parent=SuggestionFrame
SuggestionTitle.Size=UDim2.new(1,-52,0,38)
SuggestionTitle.Position=UDim2.new(0,12,0,2)
SuggestionTitle.BackgroundTransparency=1
SuggestionTitle.Font=Enum.Font.Code
SuggestionTitle.Text="SEND A SUGGESTION"
SuggestionTitle.TextColor3=Color3.new(1,1,1)
SuggestionTitle.TextScaled=false
SuggestionTitle.TextSize=17

local SuggestionClose=Instance.new("TextButton")
SuggestionClose.Parent=SuggestionFrame
SuggestionClose.Size=UDim2.new(0,34,0,34)
SuggestionClose.Position=UDim2.new(1,-40,0,4)
SuggestionClose.BackgroundColor3=Color3.fromRGB(55,55,55)
SuggestionClose.BorderSizePixel=0
SuggestionClose.Font=Enum.Font.Arcade
SuggestionClose.Text="X"
SuggestionClose.TextColor3=Color3.new(1,1,1)
SuggestionClose.TextScaled=true
Instance.new("UICorner",SuggestionClose).CornerRadius=UDim.new(0,6)

local SuggestionHint=Instance.new("TextLabel")
SuggestionHint.Parent=SuggestionFrame
SuggestionHint.Size=UDim2.new(1,-24,0,22)
SuggestionHint.Position=UDim2.new(0,12,0,42)
SuggestionHint.BackgroundTransparency=1
SuggestionHint.Font=Enum.Font.Gotham
SuggestionHint.Text="Your username, send time and device type are included."
SuggestionHint.TextColor3=Color3.fromRGB(185,185,185)
SuggestionHint.TextSize=11
SuggestionHint.TextXAlignment=Enum.TextXAlignment.Left

local SuggestionBox=Instance.new("TextBox")
SuggestionBox.Parent=SuggestionFrame
SuggestionBox.Size=UDim2.new(1,-24,0,108)
SuggestionBox.Position=UDim2.new(0,12,0,68)
SuggestionBox.BackgroundColor3=Color3.fromRGB(42,42,42)
SuggestionBox.BorderSizePixel=0
SuggestionBox.ClearTextOnFocus=false
SuggestionBox.MultiLine=true
SuggestionBox.TextWrapped=true
SuggestionBox.TextYAlignment=Enum.TextYAlignment.Top
SuggestionBox.Font=Enum.Font.Gotham
SuggestionBox.Text=""
SuggestionBox.PlaceholderText="Type your suggestion here..."
SuggestionBox.TextColor3=Color3.new(1,1,1)
SuggestionBox.PlaceholderColor3=Color3.fromRGB(150,150,150)
SuggestionBox.TextSize=14
Instance.new("UICorner",SuggestionBox).CornerRadius=UDim.new(0,7)
local SuggestionPadding=Instance.new("UIPadding",SuggestionBox)
SuggestionPadding.PaddingLeft=UDim.new(0,8)
SuggestionPadding.PaddingRight=UDim.new(0,8)
SuggestionPadding.PaddingTop=UDim.new(0,7)
SuggestionPadding.PaddingBottom=UDim.new(0,7)

local SuggestionStatus=Instance.new("TextLabel")
SuggestionStatus.Parent=SuggestionFrame
SuggestionStatus.Size=UDim2.new(0.58,-8,0,38)
SuggestionStatus.Position=UDim2.new(0,12,1,-50)
SuggestionStatus.BackgroundTransparency=1
SuggestionStatus.Font=Enum.Font.Gotham
SuggestionStatus.Text=""
SuggestionStatus.TextColor3=Color3.fromRGB(190,190,190)
SuggestionStatus.TextSize=11
SuggestionStatus.TextXAlignment=Enum.TextXAlignment.Left
SuggestionStatus.TextWrapped=true

local SendSuggestion=Instance.new("TextButton")
SendSuggestion.Parent=SuggestionFrame
SendSuggestion.Size=UDim2.new(0.42,-4,0,38)
SendSuggestion.Position=UDim2.new(0.58,0,1,-50)
SendSuggestion.BackgroundColor3=Color3.fromRGB(64,64,64)
SendSuggestion.BorderSizePixel=0
SendSuggestion.Font=Enum.Font.Arcade
SendSuggestion.Text="SEND"
SendSuggestion.TextColor3=Color3.new(1,1,1)
SendSuggestion.TextScaled=true
Instance.new("UICorner",SendSuggestion).CornerRadius=UDim.new(0,7)

PrimStyle(SuggestionButton,"button")
SuggestionButton.TextSize=16
PrimStyle(SuggestionFrame,"panel")
PrimStyle(SuggestionTitle,"title")
PrimStyle(SuggestionClose,"button")
PrimStyle(SuggestionHint,"hint")
PrimStyle(SuggestionBox,"field")
PrimStyle(SuggestionStatus,"hint")
PrimStyle(SendSuggestion,"button")
PrimOutline(SuggestionFrame)
PrimOutline(SuggestionBox)
Show.Position=UDim2.new(0,12,0.5,-90)
Show.Size=UDim2.fromOffset(152,36)
ControlsToggle.Position=UDim2.new(0,12,0.5,-48)
ControlsToggle.Size=UDim2.fromOffset(152,36)
SuggestionButton.Position=UDim2.new(0,12,0.5,-6)
SuggestionButton.Size=UDim2.fromOffset(152,36)
for _,nav in ipairs({Show,ControlsToggle,SuggestionButton}) do
nav.Font=Enum.Font.Sarpanch
nav.TextSize=16
nav.TextScaled=false
nav.TextColor3=Color3.fromRGB(255,255,255)
nav.BackgroundColor3=Color3.fromRGB(79,79,79)
nav.BorderSizePixel=0
nav.ZIndex=20
for _,c in ipairs(nav:GetChildren()) do
if c:IsA("UICorner") then c.CornerRadius=UDim.new(0,5) end
end
if not nav:FindFirstChildOfClass("UICorner") then
local radius=Instance.new("UICorner",nav)
radius.CornerRadius=UDim.new(0,5)
end
end
local function GetSuggestionRequest()
return request
or http_request
or (syn and syn.request)
or (http and http.request)
end

local function GetDeviceType()
local UserInputService=game:GetService("UserInputService")
if UserInputService.VREnabled then
return "VR"
elseif UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
return "Mobile"
elseif UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
return "Console"
end
return "PC"
end

local function TrimSuggestion(value)
return tostring(value or ""):gsub("^%s+",""):gsub("%s+$","")
end

local SUGGESTION_WEBHOOK="https://discord.com/api/webhooks/1546413809676320790/sed0y1xFszCcR9BYIbWN76Z2Qt5_A-7TEZZ4lzpRQqir7O2pI3Dd_cAsvHprTKq3Zoi4"
local SendingSuggestion=false



local DiscordPromptDismissed=false
local DISCORD_INVITE="https://discord.gg/FUJWTqGPyH"

local DiscordPopup=Instance.new("Frame")
DiscordPopup.Name="DiscordSuggestionPopup"
DiscordPopup.Parent=ScreenGui
DiscordPopup.Size=UDim2.new(0,360,0,190)
DiscordPopup.Position=UDim2.new(0.5,-180,0.5,-95)
DiscordPopup.BackgroundColor3=Color3.fromRGB(38,38,38)
DiscordPopup.BorderSizePixel=0
DiscordPopup.Visible=false
DiscordPopup.Active=true
DiscordPopup.ZIndex=20
Instance.new("UICorner",DiscordPopup).CornerRadius=UDim.new(0,9)
local DiscordPopupStroke=Instance.new("UIStroke",DiscordPopup)
DiscordPopupStroke.Thickness=2
DiscordPopupStroke.Transparency=.45

local DiscordPopupTitle=Instance.new("TextLabel")
DiscordPopupTitle.Parent=DiscordPopup
DiscordPopupTitle.Size=UDim2.new(1,-24,0,55)
DiscordPopupTitle.Position=UDim2.new(0,12,0,12)
DiscordPopupTitle.BackgroundTransparency=1
DiscordPopupTitle.Font=Enum.Font.Arcade
DiscordPopupTitle.Text="Please join the discord server!"
DiscordPopupTitle.TextColor3=Color3.new(1,1,1)
DiscordPopupTitle.TextScaled=true
DiscordPopupTitle.TextWrapped=true
DiscordPopupTitle.ZIndex=21

local DiscordCopyButton=Instance.new("TextButton")
DiscordCopyButton.Parent=DiscordPopup
DiscordCopyButton.Size=UDim2.new(1,-24,0,48)
DiscordCopyButton.Position=UDim2.new(0,12,0,76)
DiscordCopyButton.BackgroundColor3=Color3.fromRGB(64,64,64)
DiscordCopyButton.BorderSizePixel=0
DiscordCopyButton.Font=Enum.Font.Gotham
DiscordCopyButton.Text=DISCORD_INVITE.."\nTap to copy"
DiscordCopyButton.TextColor3=Color3.new(1,1,1)
DiscordCopyButton.TextSize=14
DiscordCopyButton.TextWrapped=true
DiscordCopyButton.ZIndex=21
Instance.new("UICorner",DiscordCopyButton).CornerRadius=UDim.new(0,7)

local DiscordCloseButton=Instance.new("TextButton")
DiscordCloseButton.Parent=DiscordPopup
DiscordCloseButton.Size=UDim2.new(1,-24,0,42)
DiscordCloseButton.Position=UDim2.new(0,12,1,-54)
DiscordCloseButton.BackgroundColor3=Color3.fromRGB(55,55,55)
DiscordCloseButton.BorderSizePixel=0
DiscordCloseButton.Font=Enum.Font.Arcade
DiscordCloseButton.Text="CLOSE"
DiscordCloseButton.TextColor3=Color3.new(1,1,1)
DiscordCloseButton.TextScaled=true
DiscordCloseButton.ZIndex=21
Instance.new("UICorner",DiscordCloseButton).CornerRadius=UDim.new(0,7)

local function CopyDiscordInvite()
local copyFunction=setclipboard or toclipboard
if type(copyFunction)=="function" then
local ok=pcall(copyFunction,DISCORD_INVITE)
if ok then
DiscordCopyButton.Text="COPIED!"
task.delay(1.25,function()
if DiscordCopyButton and DiscordCopyButton.Parent then
DiscordCopyButton.Text=DISCORD_INVITE.."\nTap to copy"
end
end)
return
end
end
DiscordCopyButton.Text="Clipboard unsupported\n"..DISCORD_INVITE
end

DiscordCopyButton.MouseButton1Click:Connect(CopyDiscordInvite)

DiscordCloseButton.MouseButton1Click:Connect(function()
DiscordPopup.Visible=false
DiscordPromptDismissed=true
end)

SuggestionButton.MouseButton1Click:Connect(function()
if not DiscordPromptDismissed then
SuggestionFrame.Visible=false
DiscordPopup.Visible=true
return
end

DiscordPopup.Visible=false
SuggestionFrame.Visible=not SuggestionFrame.Visible
if SuggestionFrame.Visible then
SuggestionStatus.Text=""
end
end)

SuggestionClose.MouseButton1Click:Connect(function()
SuggestionFrame.Visible=false
end)

local Language="English"
local JapaneseText={
["REANIMATE"]="再アニメート",["Run"]="実行",["Disable"]="無効",["Enable"]="有効",
["CONTROLS"]="操作一覧",["DANCE CONTROLS  |  RIGHT CLICK = FAV"]="ダンス操作  |  右クリックでお気に入り",
["Search dance, page, or key"]="ダンス・ページ・キーを検索",["PREDOWNLOAD ALL"]="すべて事前ダウンロード",
["SUGGEST"]="提案",["SEND A SUGGESTION"]="提案を送信",["Your username, send time and device type are included."]="ユーザー名、送信時刻、端末情報が含まれます。",
["Type your suggestion here..."]="ここに提案を入力してください...",["SEND"]="送信",["CHECKING"]="確認中",["SENDING"]="送信中",
["CLOSE"]="閉じる",["Please join the discord server!"]="Discordサーバーに参加してください！",
["COPIED!"]="コピーしました！",["Write a suggestion first."]="先に提案を入力してください。",
["Your executor does not support HTTP requests."]="この実行環境はHTTPリクエストに対応していません。",
["Checking suggestion permissions..."]="提案の送信権限を確認しています...",
["Could not verify suggestion permissions. Try again later."]="送信権限を確認できませんでした。後でもう一度お試しください。",
["You are blacklisted from sending suggestions."]="提案の送信が禁止されています。",
["Sending suggestion..."]="提案を送信しています...",["Suggestion sent successfully."]="提案を送信しました。",
["Failed to send. Try again."]="送信に失敗しました。もう一度お試しください。",
["PAGE "]="ページ ",["Favourites"]="お気に入り",["DOWNLOADING "]="ダウンロード中 ",
["Tap to copy"]="タップしてコピー",["Clipboard unsupported"]="クリップボード非対応",
["Modded By Xyris"]="Xyrisによる改造版",["DANCE CONTROLS"]="ダンス操作"
}
local EnglishText=setmetatable({}, {__mode="k"})
local UpdatingLanguage=false
local function TranslateUIValue(value)
if JapaneseText[value] then return JapaneseText[value] end
if value:match("^PAGE %d+") then
return (value:gsub("^PAGE ","ページ "):gsub("Favourites","お気に入り"))
end
if value:match("^DOWNLOADING ") then return value:gsub("^DOWNLOADING ","ダウンロード中 ") end
if value:match("^PAGE ") or value:match("^★ FAV ") then
return value:gsub("PAGE ","ページ "):gsub("FAV ","お気に入り ")
end
if value:find("\nTap to copy",1,true) then return value:gsub("Tap to copy","タップしてコピー") end
if value:find("Clipboard unsupported",1,true) then return value:gsub("Clipboard unsupported","クリップボード非対応") end
return value
end
local function LocalizeObject(obj)
if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then return end
for _,prop in ipairs({"Text","PlaceholderText"}) do
if prop=="Text" or obj:IsA("TextBox") then
local ok,value=pcall(function() return obj[prop] end)
if ok then
local values=EnglishText[obj]
if not values then values={} EnglishText[obj]=values end
if values[prop]==nil then values[prop]=value end
local function update()
if UpdatingLanguage then return end
local current=obj[prop]
local values=EnglishText[obj]
if values then
if Language=="English" then
values[prop]=current
elseif current~=TranslateUIValue(values[prop] or "") then
values[prop]=current
end
end
if Language=="Japanese" then
local translated=TranslateUIValue(current)
if translated~=current then
UpdatingLanguage=true
obj[prop]=translated
UpdatingLanguage=false
end
end
end
obj:GetPropertyChangedSignal(prop):Connect(update)
end
end
end
end
local function SetLanguage(lang)
Language=lang
UpdatingLanguage=true
for _,obj in ipairs(ScreenGui:GetDescendants()) do
if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
for _,prop in ipairs({"Text","PlaceholderText"}) do
if prop=="Text" or obj:IsA("TextBox") then
local values=EnglishText[obj]
if not values then values={} EnglishText[obj]=values end
local current=obj[prop]
if lang=="Japanese" then
if values[prop]==nil then values[prop]=current end
obj[prop]=TranslateUIValue(values[prop])
else
if values[prop]~=nil then obj[prop]=values[prop] end
end
end
end
end
end
UpdatingLanguage=false
SuggestionBox.Text=""
SuggestionStatus.Text=lang=="Japanese" and "日本語に変更しました。" or "Switched to English."
end
for _,obj in ipairs(ScreenGui:GetDescendants()) do LocalizeObject(obj) end
ScreenGui.DescendantAdded:Connect(LocalizeObject)
local function HandleLanguageCommand()
local command=SuggestionBox.Text:match("^%s*(.-)%s*$"):lower()
if command=="!japanese" then SetLanguage("Japanese") return true end
if command=="!english" then SetLanguage("English") return true end
return false
end
SuggestionBox.FocusLost:Connect(function()
HandleLanguageCommand()
end)

SendSuggestion.MouseButton1Click:Connect(function()
if HandleLanguageCommand() then return end
if SendingSuggestion then
return
end

local suggestion=TrimSuggestion(SuggestionBox.Text)
if suggestion=="" then
SuggestionStatus.Text="Write a suggestion first."
return
end

if #suggestion>1000 then
suggestion=suggestion:sub(1,1000)
end

local requestFunction=GetSuggestionRequest()
if type(requestFunction)~="function" then
SuggestionStatus.Text="Your executor does not support HTTP requests."
return
end

SendingSuggestion=true
SendSuggestion.Text="CHECKING"
SuggestionStatus.Text="Checking suggestion permissions..."

task.spawn(function()
local player=game:GetService("Players").LocalPlayer
local blacklistOk,blacklistResponse=pcall(function()
return requestFunction({
Url=KDV_RAW.."kdv3/deps/suggestionblacklist",
Method="GET",
Headers={}
})
end)
local blacklistText=nil
if blacklistOk and type(blacklistResponse)=="table" then
local code=tonumber(blacklistResponse.StatusCode or blacklistResponse.Status or 0) or 0
if code>=200 and code<300 then
blacklistText=blacklistResponse.Body or blacklistResponse.body
end
end
if type(blacklistText)~="string" then
SuggestionStatus.Text="Could not verify suggestion permissions. Try again later."
SendSuggestion.Text="SEND"
SendingSuggestion=false
return
end
local user=string.lower(player.Name)
for line in blacklistText:gmatch("[^\r\n]+") do
local name=line:match("^%s*([^,%s]+)")
if name and string.lower(name)==user then
SuggestionStatus.Text="You are blacklisted from sending suggestions."
SendSuggestion.Text="SEND"
SendingSuggestion=false
return
end
end
SendSuggestion.Text="SENDING"
SuggestionStatus.Text="Sending suggestion..."

local sentTime=os.date("%Y-%m-%d %H:%M:%S")
local placeId=game.PlaceId
local jobId=game.JobId
local joinScript=string.format(
[[game:GetService("TeleportService"):TeleportToPlaceInstance(%d, %q, game:GetService("Players").LocalPlayer)]],
placeId,
jobId
)

local payload={
embeds={{
title="Krystal Dance Suggestion",
color=0x404040,
fields={
{name="Username",value=tostring(player.Name),inline=true},
{name="Time",value=sentTime,inline=true},
{name="Device",value=GetDeviceType(),inline=true},
{name="Suggestion",value=suggestion,inline=false},
{name="Join Server Script",value="```lua\n"..joinScript.."\n```",inline=false}
},
footer={text="Krystal Dance V3"}
}}
}

task.spawn(function()
local ok,response=pcall(function()
return requestFunction({
Url=SUGGESTION_WEBHOOK,
Method="POST",
Headers={["Content-Type"]="application/json"},
Body=SuggestionHttpService:JSONEncode(payload)
})
end)

local success=false
if ok then
if type(response)=="table" then
local code=response.StatusCode or response.Status or 0
success=code>=200 and code<300
else
success=true
end
end

if success then
SuggestionBox.Text=""
SuggestionStatus.Text="Suggestion sent successfully."
task.wait(.8)
SuggestionFrame.Visible=false
notify("Suggestion sent")
else
SuggestionStatus.Text="Failed to send. Try again."
notify("Suggestion failed")
end

SendSuggestion.Text="SEND"
SendingSuggestion=false
end)
end)
end)
end)()

local Predownloading=false
Predownload.MouseButton1Click:Connect(function()
if Predownloading then return end
Predownloading=true
task.spawn(function()
local uniqueAudio={}
local uniqueDance={}
local jobs=0
for _,entry in ipairs(ImportedTableOfDances) do
if entry.Music and entry.Music~="None" and not uniqueAudio[entry.Music] then uniqueAudio[entry.Music]=true jobs+=1 end
if entry.IntroLoop then
local p=entry.IntroLoop
if not uniqueAudio[p.LoopMusic] then uniqueAudio[p.LoopMusic]=true jobs+=1 end
if not uniqueDance[p.LoopDance] then uniqueDance[p.LoopDance]=p.LoopUrl jobs+=1 end
end
if entry.Url and entry.Url~="None" and entry.DanceName and entry.DanceName~="None" and not uniqueDance[entry.DanceName] then uniqueDance[entry.DanceName]=entry.Url jobs+=1 end
end
local done=0
local failed=0
local function status() Predownload.Text="DOWNLOADING "..done.."/"..jobs end
status()
for file in pairs(uniqueAudio) do
local filePath="KDV3/"..file
local valid=false
if isfile(filePath) then pcall(function() valid=#readfile(filePath)>1 end) end
if not valid then
local data=DownloadAudioData(file)
if data then
local wrote=pcall(function() writefile(filePath,data) end)
if not wrote then failed+=1 end
else failed+=1 end
end
done+=1 status() task.wait()
end
for danceName,url in pairs(uniqueDance) do
local ok,result=pcall(function() return LoadDance(danceName,url) end)
if not ok or not result then failed+=1 end
done+=1 status() task.wait()
end
Predownload.Text=failed==0 and "DOWNLOAD COMPLETE" or "DONE - "..failed.." FAILED"
notify("Predownload finished: "..done.." files, "..failed.." failed")
task.wait(4)
Predownload.Text="PREDOWNLOAD ALL"
Predownloading=false
end)
end)

local ran=math.random(1,8)
if ran==1 then
Playsound.SoundId = DanceAsset("Sphere.mp3")
elseif ran==2 then
Playsound.SoundId = DanceAsset("Shiawase.mp3")
elseif ran==3 then
Playsound.SoundId = DanceAsset("TANOC.mp3")
elseif ran==4 then
Playsound.SoundId = DanceAsset("Tf2.mp3")
elseif ran==5 then
Playsound.SoundId = DanceAsset("Slash.mp3")
elseif ran==6 then
Playsound.SoundId = DanceAsset("God only knows.mp3")
elseif ran==7 then
Playsound.SoundId = DanceAsset("Matchmaker.mp3")
elseif ran==8 then
Playsound.SoundId = DanceAsset("Spooky 2.mp3")
end
Playsound.TimePosition =0
Playsound.Volume = .75
Playsound:Play()








local SimpleDances={[1]={
['e']={name='Boogie',display='E',audio='FunkedUp.mp3',id=122471664395501},
['r']={name='Assumptions',display='R',audio='Assumptions.mp3',anim='Assumptions',url=KDV_RAW..'Assumptions.lua'},
['t']={name='Egypt',display='T',audio='Egypt.mp3',anim='Egypt',url=KDV_RAW..'Egypt.lua'},
['y']={name='Flop',display='Y',audio='DO THE FLOP.mp3',anim='Flop',url=KDV_RAW..'Flop.lua'},
['u']={name='Caramell',display='U',audio='caramell.mp3',id=114964447248296},
}}
local function PlaySimpleDance(page,key)
local entry=SimpleDances[page] and SimpleDances[page][key]
if not entry then return end
if dancing then
stopanim()
sound69.PlaybackSpeed=1
return
end
stopanim()
dancing=true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId=DanceAsset(entry.audio)
sound69.PlaybackSpeed=1
timeposcur=sound69.TimePosition
local sequence=entry.id or LoadDance(entry.anim,entry.url)
sound69:Play()
Info(entry.name,entry.display)
if sequence then playanim(sequence) end
end
local function KDVHandleDancePage1(k)
local dance
if k == "q" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
local meh=mrandom(1,2)
if meh==2 then
sound69.SoundId = DanceAsset("Matchmaker.mp3")
else
sound69.SoundId = DanceAsset("rat.mp3")
end
timeposcur = sound69.TimePosition
dance=LoadDance("Rat1", KDV_RAW.."Rat1.lua")
Info("Rat 1","Q")
sound69:Play()
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "e" then
PlaySimpleDance(mode,k)
elseif k == "r" then
PlaySimpleDance(mode,k)
elseif k == "t" then
PlaySimpleDance(mode,k)
elseif k == "y" then
PlaySimpleDance(mode,k)
elseif k == "u" then
PlaySimpleDance(mode,k)
elseif k == "f" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Heel.mp3")
char.Humanoid.WalkSpeed = 4*char:GetScale()
timeposcur = sound69.TimePosition
dance=LoadDance("HeelToeHop", KDV_RAW.."HeelToeHop.lua")
sound69:Play()
Info("Heel Toe Hop","F")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "g" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("gangnamm.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Gangnam","G")
playanim(133530633475679)
else
stopanim()

end
elseif k == "p" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
if isfile and not isfile("KDV3/Monkey.mp3") then
writefile("KDV3/Monkey.mp3",game:HttpGet(KDV_RAW.."Monkey.mp3"))
end
sound69.SoundId = getcustomasset("KDV3/Monkey.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("BombMonkey", KDV_RAW.."Bomb%20Monkey.lua")
Info("Bomb Monkey","P")
sound69:Play()
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "j" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("dancingin.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Starlit","J")
playanim(136139381223407)
else
stopanim()

end
elseif k == "k" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("dr.wav")
char.Humanoid.WalkSpeed = 4*char:GetScale()
timeposcur = sound69.TimePosition
sound69:Play()
Info("DR","K")
playanim(110403709064010,2)
else
char.Humanoid.WalkSpeed = 14*char:GetScale()
stopanim()

end
elseif k == "l" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("griddy.mp3")
char.Humanoid.WalkSpeed = 4*char:GetScale()
timeposcur = sound69.TimePosition
sound69:Play()
Info("Griddy","L")
playanim(114928062507098)
else
char.Humanoid.WalkSpeed = 14*char:GetScale()
stopanim()

end
elseif k == "z" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("lux.ogg")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Luxurious","Z")
playanim(94534967284996)
else

stopanim()

end
elseif k == "x" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("kazot.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Kazot","X")
playanim(86634257330162,1)
else
stopanim()

end
elseif k == "h" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Domino.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Domino", KDV_RAW.."Domino.lua")
sound69:Play()
Info("Domino","H")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "v" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Liar.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Liar", KDV_RAW.."Liar.lua")
sound69:Play()
Info("Liar","V")
if dance then
playanim(dance)
end
else
stopanim()

end

elseif k == "c" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Mesmerizer.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Mesmerizer", KDV_RAW.."Mesmerizer.lua")
sound69:Play()
Info("Mesmerizer","C")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "n" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Box.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("BoxSwing", KDV_RAW.."Box%20Swing.lua")
sound69:Play()
Info("Box Swing","N")
if dance then
playanim("BoxSwing")
end
else
stopanim()

end

elseif k == "comma" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Static.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Static", KDV_RAW.."Static.lua")
sound69:Play()
Info("Static",",")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "leftbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Prism.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Prism", KDV_RAW.."Prism%20Shuffle.lua")
sound69:Play()
Info("Prism","[")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "rightbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Headlock.mp3")
sound69.TimePosition=0
dance=LoadDance("Headlock", KDV_RAW.."Headlock.lua")
sound69:Play()
Info("Headlock","]")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "b" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("TUCA DONKA.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Hakari", KDV_RAW.."Hakari.lua")
sound69:Play()
Info("Hakari","B")
if dance then
 playanim(dance)
end
else
stopanim()

end
elseif k == "minus" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Break.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Commercial", KDV_RAW.."Commercial.lua")
sound69:Play()
Info("Commercial","-")
if dance then
playanim("Commercial")
end
else
stopanim()

end
end
end

local function KDVHandleDancePage2(k)
local dance
if k == "q" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("XO.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("XO","Q")
playanim(89807443968447)
else
stopanim()

end
elseif k == "e" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Soda.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Soda", KDV_RAW.."Soda%20Pop.lua")
sound69:Play()
Info("Soda","E")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "r" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("LoveForU.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("L4U", KDV_RAW.."Love4U.lua")
sound69:Play()
Info("L4U","R")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "t" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("assum.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Assumptions Shuffle","T")
playanim(129275138998868)
else
stopanim()

end
elseif k == "y" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("balls.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Peashooter","Y")
playanim(124616782933406)
else
stopanim()

end
elseif k == "h" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Distraction.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Distraction", KDV_RAW.."Distraction.lua")
sound69:Play()
Info("Distraction","H")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "g" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("ItBurns.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("ItBurns", KDV_RAW.."It%20Burns.lua")
sound69:Play()
Info("ItBurns","G")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == [[f]] then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("chronoshift.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Chronoshift", KDV_RAW.."Chronoshift.lua")
sound69:Play()
Info("Chronoshift","F")
if dance then
playanim(dance)
end
else
stopanim()

end
elseif k == "j" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("KeepUp.mp3")
sound69.PlaybackSpeed = 1
timeposcur = sound69.TimePosition
dance=LoadDance("Keep Up", KDV_RAW.."Keep%20Up.lua")
sound69:Play()
Info("Keep Up","J")
coolparticles.Parent = char.Torso
if dance then
playanim(dance)
end
else
stopanim()
sound69.PlaybackSpeed = 1

end
elseif k == "k" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Boombox.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Boombox","K")
playanim(92629504992703)
else
stopanim()

end
elseif k == "u" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("bloodpop.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Bloodpop","U")
playanim(82472212108809)
else
stopanim()

end
elseif k == "n" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
sound69.SoundId = DanceAsset("Sit.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Sit", KDV_RAW.."Sit.lua")
sound69:Play()
char.Humanoid.WalkSpeed = 0*char:GetScale()
Info("Sit","N")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "z" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("leftright.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Two","Z")
playanim(107261816578577)
else
stopanim()

end
elseif k == "x" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("heavylove.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Heavylove","X")
playanim(101332118847458)
else
stopanim()

end
elseif k == "c" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Million.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Million","C")
playanim(109123683211464)
else
stopanim()
end
elseif k == "v" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Bjean.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("BillieJean", KDV_RAW.."BillieJean.lua")
sound69:Play()
Info("BJ","V")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "b" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Savor.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Savor", KDV_RAW.."Savor.lua")
sound69:Play()
Info("Savor","B")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "p" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Yamero.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Yamero", KDV_RAW.."Yamero.lua")
sound69:Play()
Info("Yamero","P")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "comma" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("InternetAngel.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Angel", KDV_RAW.."Angel.lua")
sound69:Play()
Info("Angel",",")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "minus" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("CLUB PENGUIN DANCE.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("ClubPenguin", KDV_RAW.."Club%20Penguin.lua")
sound69:Play()
Info("Club","-")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "leftbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Runaway.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Runaway", KDV_RAW.."Runaway.lua")
sound69:Play()
Info("Runaway","[")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "rightbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("MioHonda.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Miohonda", KDV_RAW.."Miohonda.lua")
sound69:Play()
Info("MioHonda","]")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "l" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Firework.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Firework", KDV_RAW.."Firework.lua")
sound69:Play()
Info("Firework","L")
if dance then
playanim(dance)
end
else
stopanim()
end
end
end

local function KDVHandleDancePage3(k)
local dance
if k == "q" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("C14.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("C14", KDV_RAW.."C14.lua")
sound69:Play()
Info("C14","Q")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "e" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Slickback.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Slickback", KDV_RAW.."Slickback.lua")
sound69:Play()
Info("Slickback","E")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "r" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Doodle.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Doodle", KDV_RAW.."Doodle.lua")
sound69:Play()
Info("Doodle","R")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "t" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Goat.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Goat", KDV_RAW.."Goat.lua")
sound69:Play()
Info("Goat","T")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "y" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Bumblebee.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Bumblebee", KDV_RAW.."Bumblebee.lua")
sound69:Play()
Info("Bumblebee","Y")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "u" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Stock.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Stock", KDV_RAW.."Stock%20Shuffle.lua")
sound69:Play()
Info("Stock","U")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "p" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
local meh=mrandom(1,2)
if meh==2 then
sound69.SoundId = DanceAsset("Matchmaker.mp3")
else
sound69.SoundId = DanceAsset("rat.mp3")
end
timeposcur = sound69.TimePosition
dance=LoadDance("Rat2", KDV_RAW.."Rat2.lua")
sound69:Play()
Info("Rat 2","P")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "f" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Shuba Duck.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Shuba",
KDV_RAW.."Shuba%20Duck.lua")
sound69:Play()
Info("Shuba Duck","F")
 if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "g" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Lemon.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Lemon","G")
playanim(138510336377177,.8)
else
stopanim()
end
elseif k == "h" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Birdbrain2.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Birdbrain", KDV_RAW.."Birdbrain.lua")
Info("Birdbrain","H")
sound69:Play()
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "j" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Fein.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Fein", KDV_RAW.."Fein.lua")
sound69:Play()
Info("Fein","J")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "k" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Popipo.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Popipo", KDV_RAW.."Popipo.lua")
sound69:Play()
Info("Popipo","K")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "l" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Pickup.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Pickup", KDV_RAW.."Pickup.lua")
sound69:Play()
Info("Pickup","L")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "z" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Billy.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Billy", KDV_RAW.."Billy.lua")
sound69:Play()
Info("Yourself","Z")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "x" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("rotten.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Sinful","X")
playanim(89457637802764,2)
else
stopanim()
end
elseif k == "c" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Spooky.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Spooky", KDV_RAW.."Spooky.lua")
sound69:Play()
Info("Spooky","C")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "v" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("JK.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Limited", KDV_RAW.."Limited.lua")
sound69:Play()
Info("JK","V")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "b" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Flexworks.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Flexworks", KDV_RAW.."Flexworks.lua")
sound69:Play()
Info("KJ","B")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "n" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("CrissCross.mp3")
sound69.PlaybackSpeed = 1
timeposcur = sound69.TimePosition
sound69:Play()
Info("CrissCross","N")
playanim(109275255555630)
else
stopanim()
end
elseif k == "comma" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("brain.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Brain",",")
char.Humanoid.WalkSpeed = 4*char:GetScale()
playanim(93547721311170)
else
char.Humanoid.WalkSpeed = 4*char:GetScale()
stopanim()
end
elseif k == "leftbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("espresso.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Espresso","[")
playanim(87342159331194)
else
stopanim()
end
elseif k == "rightbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("rakuten.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Rakuten","]")
playanim(121967347012647)
else
stopanim()
end
elseif k == "minus" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("tort.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Torture","-")
playanim(99811468921857)
else
stopanim()
end
end
end

local function KDVHandleDancePage4(k)
local dance
if k == "q" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Unlockit.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Unlockit", KDV_RAW.."Unlockit.lua")
sound69:Play()
Info("Unlockit","Q")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "e" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("SmoothMoves.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("SmoothMoves", KDV_RAW.."SmoothMoves.lua")
sound69:Play()
Info("Smooth Moves","E")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "r" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Lagtrain.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Lagtrain", KDV_RAW.."Lagtrain.lua")
sound69:Play()
Info("Lagtrain","R")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "t" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Suki.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Suki", KDV_RAW.."Suki.lua")
sound69:Play()
Info("Suki","T")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "y" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Cafeteria.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Cafeteria", KDV_RAW.."Cafeteria.lua")
sound69:Play()
Info("Cafeteria","Y")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "u" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Dare.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Dare", KDV_RAW.."Dare.lua")
sound69:Play()
Info("Dare","U")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "p" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Tenna.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Tenna", KDV_RAW.."Tenna.lua")
sound69:Play()
Info("Tenna 1","P")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "f" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Insanity.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Insanity", KDV_RAW.."Insanity.lua")
sound69:Play()
Info("Insanity","F")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "g" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Tenna.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Tenna2", KDV_RAW.."Tenna%202.lua")
sound69:Play()
Info("Tenna 2","G")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "h" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Rambunctious.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Rambunctious", KDV_RAW.."Rambunctious.lua")
sound69:Play()
Info("Rambunctious","H")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "j" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Side Shuffle.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Sideshuffle", KDV_RAW.."Side%20Shuffle.lua")
sound69:Play()
Info("Side Shuffle","J")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "k" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Electro Swing.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Electro", KDV_RAW.."Electro%20Swing.lua")
sound69:Play()
Info("Electo","K")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "l" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("MioHonda.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Step", KDV_RAW.."Step.lua")
sound69:Play()
Info("Step","L")
char.Humanoid.WalkSpeed = 4*char:GetScale()
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "z" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Apple Pen.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Applepen", KDV_RAW.."Apple%20Pen.lua")
sound69:Play()
Info("Apple Pen","Z")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "x" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Crank.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Crankthat", KDV_RAW.."Crank%20That.lua")
sound69:Play()
Info("Crank That","X")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "c" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("TakeDown.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Takedown", KDV_RAW.."Takedown.lua")
Info("TakeDown","C")
sound69:Play()
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "v" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Down.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Down", KDV_RAW.."Going%20Down.lua")
sound69:Play()
Info("Going Down","V")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "b" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Spamton.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Spamton", KDV_RAW.."Spamton.lua")
sound69:Play()
Info("Spamton","B")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "n" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Kemusan.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Kemusan", KDV_RAW.."Kemusan.lua")
sound69:Play()
Info("Kemusan","N")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "comma" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("ImOk.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("ImOk", KDV_RAW.."ImOk.lua")
sound69:Play()
Info("Im Ok",",")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "minus" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Igaku2.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Igaku", KDV_RAW.."Igaku.lua")
sound69:Play()
Info("Igaku","-")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "leftbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.TimePosition = 0
sound69.SoundId = DanceAsset("Headlock.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Headlock3", KDV_RAW.."Headlock3.lua")
Info("Headlock 2","[")
sound69:Play()
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "rightbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Guli.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Guli", KDV_RAW.."Guli.lua")
sound69:Play()
Info("Guli Guli","]")
if dance then
playanim(dance)
end
else
stopanim()
end
end
end

local function KDVHandleDancePage5(k)
local dance
 if k == "q" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Results.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Results", KDV_RAW.."Results.lua")
sound69:Play()
Info("Results","Q")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "e" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Static.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Static2", KDV_RAW.."Static2.lua")
sound69:Play()
Info("Static 2","E")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "r" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Billy.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Billy2", KDV_RAW.."Billy2.lua")
sound69:Play()
Info("Billy 2","R")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "t" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Yell.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Yell", KDV_RAW.."Yell.lua")
sound69:Play()
Info("Yell 2","T")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "y" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Yell1.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Yell1", KDV_RAW.."Yell1.lua")
sound69:Play()
Info("Yell 3","Y")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "u" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Yell2.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Yell2", KDV_RAW.."Yell2.lua")
sound69:Play()
Info("Yell 1","U")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "p" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Touch.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Touch", KDV_RAW.."Touch.lua")
sound69:Play()
Info("Touch","P")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "f" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Lonely.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Hakari", KDV_RAW.."Hakari.lua")
sound69:Play()
Info("Lonely","F")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "g" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
local meh=mrandom(1,2)
if meh==2 then
sound69.SoundId = DanceAsset("Matchmaker.mp3")
else
sound69.SoundId = DanceAsset("rat.mp3")
end
timeposcur = sound69.TimePosition
sound69:Play()
Info("Rat 3","G")
playanim(117971041844492)
else
stopanim()
end
 elseif k == "h" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("whateverlike.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
Info("Uh","H")
playanim(99152023738830)
else
stopanim()
end
 elseif k == "j" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("CyberBop.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("CyberBop", KDV_RAW.."CyberBop.lua")
sound69:Play()
Info("CyberBop","J")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "k" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Invincible.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("Invincible", KDV_RAW.."Invincible.lua")
sound69:Play()
Info("Invincible","K")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "l" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Jumpstyle.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("Jumpstyle3", KDV_RAW.."Jumsptyle3.lua")
sound69:Play()
Info("Jumpstyle","L")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "z" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("BreakDance.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("BreakDance", KDV_RAW.."BreakDance.lua")
sound69:Play()
Info("BreakDance","Z")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "x" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("BreakDance2005.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("BreakDance2005", KDV_RAW.."BreakDance2005.lua")
sound69:Play()
Info("BreakDance 2005","X")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "c" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("faster.ogg")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("Requiem", KDV_RAW.."Requiem.lua")
sound69:Play()
Info("Requiem","C")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "v" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Metro.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("Metro", KDV_RAW.."Metro.lua")
sound69:Play()
Info("Metro Man","V")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "b" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("CrackDown.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("CrackDown", KDV_RAW.."CrackDown.lua")
sound69:Play()
Info("Crack Down","B")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "n" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Smug.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("Smug", KDV_RAW.."Smug.lua")
sound69:Play()
Info("Smug Dance","N")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "rightbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Wait2.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("Wait", KDV_RAW.."Wait.lua")
sound69:Play()
Info("Wait","]")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "leftbracket" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Jumpstyle.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("Jumpstyle4", KDV_RAW.."Jumpstyle4.lua")
sound69:Play()
Info("Jumpstyle 1","[")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "minus" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("KeepUp.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
dance=LoadDance("Keep Up1", KDV_RAW.."Keep%20Up1.lua")
sound69:Play()
Info("Keep Up 1","-")
if dance then
playanim(dance)
end
else
stopanim()
end
 elseif k == "comma" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Livesey.mp3")
timeposcur = sound69.TimePosition
sound69:Play()
char.Humanoid.WalkSpeed = 4*char:GetScale()
dance=LoadDance("Livesey", KDV_RAW.."Livesey.lua")
sound69:Play()
Info("Livesey",",")
if dance then
playanim(dance)
end
else
char.Humanoid.WalkSpeed = 14*char:GetScale()
stopanim()
end
 end
end

local function KDVHandleDancePage6(k)
local dance
if k == "q" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Mesmerizer.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Mesmerizer1", KDV_RAW.."Mesmerizer.lua")
sound69:Play()
Info("Mesmerizer 1","Q")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "e" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Pokedance.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Pokedance", KDV_RAW.."Pokedance.lua")
sound69:Play()
Info("Pokedance","E")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "r" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
if isfile and not isfile("KDV3/Takino.mp3") then
writefile("KDV3/Takino.mp3",game:HttpGet(KDV_RAW.."Takino.mp3"))
end
sound69.SoundId = getcustomasset("KDV3/Takino.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Takino", KDV_RAW.."Takino.lua")
sound69:Play()
Info("Takino","R")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "t" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("SpokenFor.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("SpokenFor", KDV_RAW.."Spoken%20For.lua")
sound69:Play()
Info("Spoken For","T")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "y" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("GetDown.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("GetDown", KDV_RAW.."Get%20Down.lua")
sound69:Play()
Info("Get Down","Y")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "u" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("EVG.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("EverybodyGangnam", KDV_RAW.."EverybodyGangnam.lua")
sound69:Play()
Info("GEverybody Gangnam","U")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "p" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("cortisol.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("cortisol", KDV_RAW.."cortisol.lua")
sound69:Play()
Info("low cortisol","P")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "f" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("RetryNow.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Retry", KDV_RAW.."Retry.lua")
sound69:Play()
Info("retry niw","f")
if dance then
playanim(dance)
end
else
stopanim()
end


elseif k == "g" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Cry For Me.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Cry For Me", KDV_RAW.."Cry%20For%20Me.lua")
sound69:Play()
Info("Cry For Me","G")
if dance then
playanim(dance)
end
else
stopanim()
end
elseif k == "h" then
if dancing == false then
stopanim()
dancing = true
Playsound.Volume=0
task.wait(.005)
sound69.SoundId = DanceAsset("Looping.mp3")
timeposcur = sound69.TimePosition
dance=LoadDance("Looping 3", KDV_RAW.."Looping%203.lua")
sound69:Play()
Info("looping the rooms 3","h")
if dance then
playanim(dance)
end
else
stopanim()
end
end
end

local KDVPageHandlers={KDVHandleDancePage1,KDVHandleDancePage2,KDVHandleDancePage3,KDVHandleDancePage4,KDVHandleDancePage5,KDVHandleDancePage6}
INPUTLOOP = uis.InputBegan:Connect(function(k,chatting)
local dance
if char.Humanoid.Sit == true then return end
if chatting then return end
local k = string.lower(string.gsub(tostring(k.KeyCode),"Enum.KeyCode.",""))

local numberPages = {
["one"] = 1, ["two"] = 2, ["three"] = 3, ["four"] = 4, ["five"] = 5,
["six"] = 6, ["seven"] = 7, ["eight"] = 8, ["nine"] = 9, ["zero"] = 10
}
local directPage = numberPages[k]
if directPage then
if directPage <= FAVORITES_PAGE then
mode = directPage
Page.Text = tostring(mode)
game:GetService("StarterGui"):SetCore("SendNotification",{
Title="Krystal Dance V3";
Duration=2;
Text=mode==FAVORITES_PAGE and ("Page "..tostring(mode).." - Favourites") or ("Page "..tostring(mode))
})
end
return
end

if mode==FAVORITES_PAGE and k~="m" and k~="equals" and k~="leftcontrol" then
local favorite=FavoriteBindings[k]
if favorite then
local displayKey=k
for _,keyData in ipairs(ImportedKeyOrder) do
if keyData.Name==k then
displayKey=keyData.Display
break
end
end

if favorite.Data then
PlayImportedDance(favorite.Data,displayKey)
else
ReplayControlEntry(favorite)
end
return
end
end

if mode>=ImportedStartPage and mode<=MAX_DANCE_PAGE and k~="m" and k~="equals" and k~="leftcontrol" then
local pageBindings=ImportedBindings[mode]
local danceData=pageBindings and pageBindings[k]
if danceData then
local displayKey=k
for _,keyData in ipairs(ImportedKeyOrder) do
if keyData.Name==k then displayKey=keyData.Display break end
end
PlayImportedDance(danceData,displayKey)
return
end
end
local pageHandler=KDVPageHandlers[mode]
if pageHandler then pageHandler(k) end
if k == "equals" then
switch=not switch
if dancing==false then
if switch then
Playsound.Volume=.75
else
Playsound.Volume=0
end
end
end
if k == "leftcontrol" then
sprinting = not sprinting
end
if k == "m" then
mode=mode+1
if mode>FAVORITES_PAGE then
mode=1
end
Page.Text=tostring(mode)
game:GetService("StarterGui"):SetCore("SendNotification",{
Title="Krystal Dance V3";
Duration=5;
Text=mode==FAVORITES_PAGE and ("Page "..tostring(mode).." - Favourites") or ("Page "..tostring(mode))
})
end
end)








local uh=math.random(1,2)
local airborneAnimation = false
local airborneToken = 0
local lastJumpStarted = 0

STATES=char.Humanoid:GetPropertyChangedSignal("MoveDirection"):Connect(function()
if char.Humanoid.Sit == false and not airborneAnimation then
if char.Humanoid.MoveDirection == Vector3.new(0,0,0) and dancing == false and idle == false then
walking = false
idle = true
stopanim()
fwait(1/500)
if idle == true and walking == false and char.Humanoid.MoveDirection == Vector3.new(0,0,0) and dancing == false and playanother==true then

if uh==1 then
dance=LoadDance("Pixelation", KDV_RAW.."Pixelation.lua")
 if dance then
playanim(dance,2.2,false)
 end
elseif uh==2 then
 dance=LoadDance("Pixelation", KDV_RAW.."Pixelation.lua")
if dance then
playanim(dance,2.2,false)
end
end
end
elseif char.Humanoid.MoveDirection ~= Vector3.new(0,0,0) and dancing == false and walking == false then
char.Humanoid.WalkSpeed = 14*char:GetScale()
walking = true
idle = false
stopanim()
fwait(1/500)
if sprinting == false then
char.Humanoid.WalkSpeed = 14*char:GetScale()
if walking == true and idle == false and char.Humanoid.MoveDirection ~= Vector3.new(0,0,0) and dancing == false and playanother==true then
playanim(130213485744288,1,false,walkanim)
end
else
char.Humanoid.WalkSpeed = 24*char:GetScale()
if walking == true and idle == false and char.Humanoid.MoveDirection ~= Vector3.new(0,0,0) and dancing == false and playanother==true then
 dance=LoadDance("Sprint", KDV_RAW.."Sprint.lua")
 if dance then
playanim(dance,2.2,false)
end
end
end
end
end
end)
SITTING=char.Humanoid:GetPropertyChangedSignal("Sit"):Connect(function()
print("sit")
if char.Humanoid.Sit == true then
stopanim()

math.randomseed(os.clock())
if math.random(1,2) == 1 then
playanim(133312100962627,1,false)
else
playanim(122775909441631,1,false)
end
else
stopanim()
task.wait(.05)
stopanim()
char.Humanoid:Move(Vector3.new(0,0,-1),true)
char.Humanoid:Move(Vector3.new(0,0,-1),true)
char.Humanoid:Move(Vector3.new(0,0,-1),true)
end
end)

local function ResumeGroundAnimation()
if dancing or char.Humanoid.Sit then
return
end

if char.Humanoid.MoveDirection == Vector3.new(0,0,0) then
walking = false
idle = true

local idleDance = LoadDance(
"Pixelation",
KDV_RAW.."Pixelation.lua"
)

if idleDance then
playanim(idleDance, 2.2, false)
end
else
walking = true
idle = false

if sprinting then
char.Humanoid.WalkSpeed = 24 * char:GetScale()

local sprintDance = LoadDance(
"Sprint",
KDV_RAW.."Sprint.lua"
)

if sprintDance then
playanim(sprintDance, 2.2, false)
end
else
char.Humanoid.WalkSpeed = 14 * char:GetScale()
playanim(130213485744288, 1, false, walkanim)
end
end
end

JUMP_FALL_STATES = char.Humanoid.StateChanged:Connect(function(_, newState)
if dancing then
airborneAnimation = false
return
end

if newState == Enum.HumanoidStateType.Jumping then
airborneToken += 1
local token = airborneToken
airborneAnimation = true
lastJumpStarted = os.clock()

local jumpDance = GetJumpAnimation()
if jumpDance and token == airborneToken then
playanim(jumpDance, 1, false, nil, false)
end

elseif newState == Enum.HumanoidStateType.Freefall then
airborneAnimation = true
airborneToken += 1
local token = airborneToken

local elapsed = os.clock() - lastJumpStarted
local delayTime = 0

if lastJumpStarted > 0 and elapsed < 0.32 then
delayTime = 0.32 - elapsed
end

task.delay(delayTime, function()
if token ~= airborneToken or dancing then
return
end

if char.Humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
return
end

local fallDance = GetFallAnimation()
if fallDance then
playanim(fallDance, 1, false, nil, true)
end
end)

elseif newState == Enum.HumanoidStateType.Landed
or newState == Enum.HumanoidStateType.Running
or newState == Enum.HumanoidStateType.RunningNoPhysics then

if airborneAnimation then
airborneToken += 1
airborneAnimation = false
lastJumpStarted = 0
task.defer(ResumeGroundAnimation)
end
end
end)

StartKDVVisualizer(char, hrp, h, sound69, Playsound, techc, imgl2, imgl2b, ned, CurrentFrame)
else
notify("Wait for the health to be 0")
Run1.Visible = true
 return end
end)

Stop1.MouseButton1Click:Connect(function()
if RUNNING then
RUNNING = false
local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tween = game:GetService("TweenService"):Create(CurrentFrame, tweenInfo, {Position = UDim2.new(0, 15, 1.15, 0)})
CurrentFrame.BackgroundColor3=Color3.fromRGB(50,50,50)
CurrentFrame.BackgroundTransparency=.55
 tween:Play()
 local player = game.Players.LocalPlayer.PlayerGui
if player then
 local Gui=player:FindFirstChild("VISgui")
 if Gui then
 Gui:Destroy()
 end
 end
end
Forcestop()
Playsound:Stop()
Run1.Visible = true










if UPDATE then
UPDATE:Disconnect()
UPDATE = nil
end

if STATES then
STATES:Disconnect()
STATES = nil
end

if SITTING then
SITTING:Disconnect()
SITTING = nil
end

if INPUTLOOP then
INPUTLOOP:Disconnect()
INPUTLOOP = nil
end

if sprinting then
sprinting = false
end
if currentanim then
currentanim:Stop()
currentanim = nil
end
if Place == 17574618959 or Place == 88308889239232 or Place==123974602339071 then
StopScript()
game.ReplicatedStorage["01_server"]:FireServer("cmd", "-rs ")
else
wait(1)

wait(1)

end
end)
loadstring(game:HttpGet(KDV_RAW.."kdv3/deps/namertag"))()