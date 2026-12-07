DEADEYE NAMETAG SOURCE SCAN
VERSION: 2.1
PLACE ID: 10324346056
UNIVERSE ID: 3647333358
PLAYER: PTRTEST7777
DECOMPILER: true


==================================================
FULL SOURCE: ReplicatedStorage.Objects.Game.Character.Client.Generics.Nametags
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 8947
==================================================
00001 | -- Decompiled with Opiumware
00002 | 
00003 | local t = {}
00004 | local Players = game:GetService("Players")
00005 | local ReplicatedStorage = game:GetService("ReplicatedStorage")
00006 | local RigService = require(ReplicatedStorage.Services.Asset.RigService)
00007 | require(ReplicatedStorage.Services.Items.ClientItemService)
00008 | local Signal = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Generics"):WaitForChild("Signal"))
00009 | local TagHandler = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Misc"):WaitForChild("TagHandler"))
00010 | local ServerStateRegistryService = require(ReplicatedStorage:WaitForChild("Services"):WaitForChild("Data"):WaitForChild("ServerStateRegistryService"))
00011 | local Gamemodes = ReplicatedStorage:WaitForChild("Info"):WaitForChild("Gamemodes")
00012 | t.__index = t
00013 | function t.new(arg1)
00014 | 	--[[ line: 16 | upvalues: (ref) Signal, (ref) t]]
00015 | 	local t2 = {
00016 | 		Character = arg1,
00017 | 		PlayerInfo = nil,
00018 | 		LastTested = 0,
00019 | 		Target = nil,
00020 | 		TargetChanged = Signal.new(),
00021 | 		TargetConnections = {},
00022 | 		CurrentTag = nil,
00023 | 		CurrentTagModule = nil,
00024 | 		RaycastFilter = {},
00025 | 		RaycastParams = RaycastParams.new()
00026 | 	}
00027 | 	t2.RaycastParams.FilterType = Enum.RaycastFilterType.Exclude
00028 | 	return (setmetatable(t2, t))
00029 | end
00030 | function t.SetTarget(arg1: {[any]: any}, arg2: userdata?)
00031 | 	--[[ line: 34 | upvalues: none]]
00032 | 	if arg2 ~= arg1.Target then
00033 | 		arg1.Target = arg2
00034 | 		arg1.TargetChanged:Fire()
00035 | 	end
00036 | end
00037 | function t.GetTarget(arg1)
00038 | 	--[[ line: 41 | upvalues: none]]
00039 | 	return arg1.Target
00040 | end
00041 | local function currentGamemode()
00042 | 	--[[ line: 46 | upvalues: (ref) ServerStateRegistryService, (ref) Gamemodes]]
00043 | 	local Gamemode = ServerStateRegistryService:Get("Gamemode")
00044 | 	if typeof(Gamemode) ~= "string" then return nil end
00045 | 	local Child = Gamemodes:FindFirstChild(Gamemode, true)
00046 | 	if not (Child and Child:IsA("ModuleScript")) then return nil end
00047 | 	local ok, result = pcall(require, Child)
00048 | 	if ok and typeof(result) == "table" then return result end
00049 | 	return nil
00050 | end
00051 | function t.TargetIsSelectable(arg1: {[any]: any}, arg2: userdata)
00052 | 	--[[ line: 61 | upvalues: (ref) currentGamemode]]
00053 | 	if arg2 == nil then return false end
00054 | 	local Team = arg2:GetAttribute("Team")
00055 | 	local result = currentGamemode()
00056 | 	if not (result and result.TeamSettings) or result.TeamSettings.GlobalNametags ~= true then
00057 | 		if Team ~= arg1.Character:GetAttribute("Team") then return false end
00058 | 		local Team2 = result and (result.Teams and result.Teams[Team])
00059 | 		local NametagTraits = Team2 and (Team2.CharacterSettings and Team2.CharacterSettings.NametagTraits)
00060 | 		if NametagTraits and NametagTraits.Enabled == false then
00061 | 			return false
00062 | 		end
00063 | 	end
00064 | 	local Humanoid = arg2:FindFirstChildOfClass("Humanoid")
00065 | 	local flag
00066 | 	if Humanoid == nil then
00067 | 		flag = false
00068 | 	else
00069 | 		flag = Humanoid.Health > 0
00070 | 	end
00071 | 	return flag
00072 | end
00073 | function t.FindPlayerFromInstance(arg1: userdata)
00074 | 	--[[ line: 84 | upvalues: none]]
00075 | 	local Players2 = workspace:FindFirstChild("Players")
00076 | 	if Players2 == nil then return nil end
00077 | 	while arg1 ~= nil and arg1.Parent ~= Players2 do
00078 | 		arg1 = arg1.Parent
00079 | 	end
00080 | 	if arg1 ~= nil and arg1:IsA("Model") then return arg1 end
00081 | 	return nil
00082 | end
00083 | function t.Update(arg1, _)
00084 | 	--[[ line: 104 | upvalues: (ref) t]]
00085 | 	local Character = arg1.Character
00086 | 	local Humanoid = Character:FindFirstChildOfClass("Humanoid")
00087 | 	if Character.PrimaryPart == nil or (Humanoid == nil or (Humanoid.Health <= 0 or Character:GetAttribute("Carrying") == true)) then
00088 | 		arg1:SetTarget(nil)
00089 | 		return
00090 | 	else
00091 | 		local now = os.clock()
00092 | 		if now - arg1.LastTested < 0.05 then
00093 | 			return
00094 | 		else
00095 | 			arg1.LastTested = now
00096 | 			local CurrentCamera = workspace.CurrentCamera
00097 | 			if CurrentCamera ~= nil then
00098 | 				local RaycastFilter = arg1.RaycastFilter
00099 | 				table.clear(RaycastFilter)
00100 | 				table.insert(RaycastFilter, CurrentCamera)
00101 | 				table.insert(RaycastFilter, Character)
00102 | 				local Effects = workspace:FindFirstChild("Effects")
00103 | 				if Effects ~= nil then
00104 | 					table.insert(RaycastFilter, Effects)
00105 | 				end
00106 | 				local Map = workspace:FindFirstChild("Map")
00107 | 				local Ignore
00108 | 				if Map == nil then
00109 | 					Ignore = nil
00110 | 				else
00111 | 					Ignore = Map:FindFirstChild("Ignore")
00112 | 				end
00113 | 				if Ignore ~= nil then
00114 | 					table.insert(RaycastFilter, Ignore)
00115 | 				end
00116 | 				local Players2 = workspace:FindFirstChild("Players")
00117 | 				if Players2 ~= nil then
00118 | 					for _2, Child in Players2:GetChildren() do
00119 | 						if Child:GetAttribute("Invisible") then
00120 | 							table.insert(RaycastFilter, Child)
00121 | 						end
00122 | 					end
00123 | 				end
00124 | 				arg1.RaycastParams.FilterDescendantsInstances = RaycastFilter
00125 | 				local Raycast = workspace:Raycast(CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector * 60, arg1.RaycastParams)
00126 | 				local Instance2
00127 | 				if Raycast == nil or (Players2 == nil or not Raycast.Instance:IsDescendantOf(Players2)) then
00128 | 					Instance2 = nil
00129 | 				else
00130 | 					Instance2 = t.FindPlayerFromInstance(Raycast.Instance)
00131 | 				end
00132 | 				if Instance2 ~= nil and not arg1:TargetIsSelectable(Instance2) then
00133 | 					Instance2 = nil
00134 | 				end
00135 | 				arg1:SetTarget(Instance2)
00136 | 			end
00137 | 		end
00138 | 	end
00139 | end
00140 | function t.Initialize(arg1)
00141 | 	--[[ line: 167 | upvalues: none]]
00142 | 	arg1.TargetChangedConnection = arg1.TargetChanged:Connect(function()
00143 | 		--[[ line: 168 | upvalues: (copy) arg1]]
00144 | 		arg1:UpdateTarget()
00145 | 	end)
00146 | 	arg1:UpdateTarget()
00147 | end
00148 | function t.DestroyTag(arg1)
00149 | 	--[[ line: 175 | upvalues: none]]
00150 | 	if arg1.CurrentTag then
00151 | 		arg1.CurrentTag:Destroy()
00152 | 		arg1.CurrentTag = nil
00153 | 		arg1.CurrentTagModule = nil
00154 | 	end
00155 | end
00156 | function t.DisconnectTarget(arg1)
00157 | 	--[[ line: 183 | upvalues: none]]
00158 | 	for _, v1 in arg1.TargetConnections do
00159 | 		v1:Disconnect()
00160 | 	end
00161 | 	table.clear(arg1.TargetConnections)
00162 | end
00163 | function t.UpdateTarget(arg1)
00164 | 	--[[ line: 191 | upvalues: (ref) RigService]]
00165 | 	arg1:DisconnectTarget()
00166 | 	local Target = arg1:GetTarget()
00167 | 	if Target == nil then
00168 | 		script.Highlight.Adornee = nil
00169 | 		if arg1.PlayerInfo ~= nil then
00170 | 			arg1.PlayerInfo.Enabled = false
00171 | 			if arg1.CurrentTag ~= nil and not arg1.CurrentTag.Destroyed then
00172 | 				arg1.CurrentTag:SetInstancesEnabled(false)
00173 | 			end
00174 | 		end
00175 | 	else
00176 | 		local RigService2 = RigService
00177 | 		local RigFromTag = RigService2:GetRigFromTag(Target:GetAttribute("Tag"))
00178 | 		if RigFromTag then
00179 | 			script.Highlight.Adornee = RigFromTag.Model
00180 | 		else
00181 | 			script.Highlight.Adornee = Target
00182 | 		end
00183 | 		if arg1.PlayerInfo == nil or arg1.PlayerInfo.Parent == nil then
00184 | 			arg1:DestroyTag()
00185 | 			arg1.PlayerInfo = script.PlayerInfo:Clone()
00186 | 			arg1.PlayerInfo.Parent = arg1.Character
00187 | 		end
00188 | 		arg1.PlayerInfo.Enabled = true
00189 | 		arg1.PlayerInfo.Adornee = Target.PrimaryPart
00190 | 		table.insert(arg1.TargetConnections, Target:GetAttributeChangedSignal("Nametag"):Connect(function()
00191 | 			--[[ line: 228 | upvalues: (copy) arg1]]
00192 | 			arg1:RefreshText()
00193 | 		end))
00194 | 		table.insert(arg1.TargetConnections, Target:GetAttributeChangedSignal("DisplayName"):Connect(function()
00195 | 			--[[ line: 232 | upvalues: (copy) arg1]]
00196 | 			arg1:RefreshText()
00197 | 		end))
00198 | 		arg1:RefreshText()
00199 | 	end
00200 | end
00201 | function t.RefreshText(arg1)
00202 | 	--[[ line: 239 | upvalues: (ref) Players]]
00203 | 	local Target = arg1:GetTarget()
00204 | 	if Target ~= nil and arg1.PlayerInfo ~= nil then
00205 | 		local Name = Target.Name
00206 | 		local PlayerFromCharacter = Players:GetPlayerFromCharacter(Target)
00207 | 		if PlayerFromCharacter then
00208 | 			Name = PlayerFromCharacter.DisplayName
00209 | 		end
00210 | 		if Target:GetAttribute("DisplayName") then
00211 | 			Name = Target:GetAttribute("DisplayName")
00212 | 		end
00213 | 		arg1:SetText(Name, Target:GetAttribute("AI"), Target)
00214 | 	end
00215 | end
00216 | function t.SetText(arg1: {[any]: any}, arg2: string, arg3: boolean, arg4: userdata)
00217 | 	--[[ line: 261 | upvalues: (ref) TagHandler]]
00218 | 	local result = nil
00219 | 	if arg3 ~= true then
00220 | 		local Nametag = arg4:GetAttribute("Nametag")
00221 | 		if Nametag ~= nil then
00222 | 			result = TagHandler.TryGetTagModuleByID(Nametag)
00223 | 		end
00224 | 	end
00225 | 	if result == nil then
00226 | 		arg1:DestroyTag()
00227 | 		arg1.PlayerInfo.Nametag.Visible = true
00228 | 		arg1.PlayerInfo.Nametag.Text = arg2
00229 | 	else
00230 | 		if arg1.CurrentTag == nil or (arg1.CurrentTag.Destroyed or arg1.CurrentTagModule ~= result) then
00231 | 			arg1:DestroyTag()
00232 | 			local tagHandler = TagHandler.new({
00233 | 				Module = result,
00234 | 				ScaleType = TagHandler.ScaleTypes.XY,
00235 | 				InitialBind = true,
00236 | 				GlobalTransparency = false,
00237 | 				InitialInstancesEnabled = true,
00238 | 				ZIndexMode = TagHandler.ZIndexModes.Sibling,
00239 | 				PadShortText = true
00240 | 			})
00241 | 			local ok, result2 = pcall(tagHandler.Initialize, tagHandler)
00242 | 			if not ok then
00243 | 				warn((("[Nametags] %* failed to build, showing the plain name: %*"):format(result:GetFullName(), result2)))
00244 | 				tagHandler:Destroy()
00245 | 				arg1.PlayerInfo.Nametag.Visible = true
00246 | 				arg1.PlayerInfo.Nametag.Text = arg2
00247 | 				return
00248 | 			end
00249 | 			arg1.CurrentTag = tagHandler
00250 | 			arg1.CurrentTagModule = result
00251 | 			tagHandler.Frame.Size = UDim2.new(1, 0, 1, 0)
00252 | 			tagHandler.Frame.Parent = arg1.PlayerInfo
00253 | 		else
00254 | 			arg1.CurrentTag:SetInstancesEnabled(true)
00255 | 		end
00256 | 		arg1.PlayerInfo.Nametag.Visible = false
00257 | 		arg1.CurrentTag:SetText(arg2)
00258 | 	end
00259 | end
00260 | function t.Destroy(arg1)
00261 | 	--[[ line: 314 | upvalues: none]]
00262 | 	arg1:DisconnectTarget()
00263 | 	if arg1.TargetChangedConnection then
00264 | 		arg1.TargetChangedConnection:Disconnect()
00265 | 		arg1.TargetChangedConnection = nil
00266 | 	end
00267 | 	arg1:DestroyTag()
00268 | end
00269 | return t


==================================================
GLOBAL SOURCE SEARCH
SCRIPTS FOUND: 42220
==================================================


==================================================
MATCH #1
PATH: Players.PTRTEST7777.PlayerGui.Shared.Popups.Leaderboard.Center.LeaderboardSet.PlayerTeam.Frame.Frame.ScrollingFrame.Frame.shblllood.Frame.Gold.Script
CLASS: Script
SOURCE TYPE: Decompile
SOURCE SIZE: 637
MATCHING LINES: 2
==================================================

--- LINES 1-13 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | function tween(arg1, arg2, arg3, arg4, arg5, arg6)
00004 | 	--[[ line: 1 | upvalues: none]]
00005 | 	local tweenInfo = TweenInfo.new(arg3, arg4, arg5, 0, arg6, 0)
00006 | 	game:GetService("TweenService"):Create(arg1, tweenInfo, arg2):Play()
00007 | end
00008 | while script ~= nil and (script.Parent ~= nil and script.Parent.Parent ~= nil) do
00009 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, -1) }, 1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00010 | 	wait(3)
00011 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, 1) }, 1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00012 | 	wait(3)
00013 | end


==================================================
MATCH #2
PATH: Players.PTRTEST7777.PlayerGui.Shared.Popups.Leaderboard.Center.LeaderboardSet.PlayerTeam.Frame.Frame.ScrollingFrame.Frame.KimSunoo_bog.Frame.Gold.Script
CLASS: Script
SOURCE TYPE: Decompile
SOURCE SIZE: 637
MATCHING LINES: 2
==================================================

--- LINES 1-13 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | function tween(arg1, arg2, arg3, arg4, arg5, arg6)
00004 | 	--[[ line: 1 | upvalues: none]]
00005 | 	local tweenInfo = TweenInfo.new(arg3, arg4, arg5, 0, arg6, 0)
00006 | 	game:GetService("TweenService"):Create(arg1, tweenInfo, arg2):Play()
00007 | end
00008 | while script ~= nil and (script.Parent ~= nil and script.Parent.Parent ~= nil) do
00009 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, -1) }, 1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00010 | 	wait(3)
00011 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, 1) }, 1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00012 | 	wait(3)
00013 | end


==================================================
MATCH #3
PATH: TextChatService.ChatUI.ChatMessage
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 20442
MATCHING LINES: 65
==================================================

--- LINES 4-24 ---
00004 | t.__index = t
00005 | t.VisualizeQuadtrees = false
00006 | local ReplicatedStorage = game:GetService("ReplicatedStorage")
00007 | local Players = game:GetService("Players")
00008 | local TextChatService = game:GetService("TextChatService")
00009 | game:GetService("LocalizationService")
00010 | local ElementText = require(ReplicatedStorage.Shared.Misc.ElementText)
00011 | local LocalizationTable = require(TextChatService.LocalizationTable)
00012 | local TagHandler = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Misc"):WaitForChild("TagHandler"))
00013 | local AnyValue = require(ReplicatedStorage.Shared.Generics.AnyValue)
00014 | local UserData = require(ReplicatedStorage.Shared.Misc.UserData)
00015 | local UserServiceInfoBatch = require(ReplicatedStorage.Shared.Misc.UserServiceInfoBatch)
00016 | local CharacterService = require(ReplicatedStorage.Services.Asset.CharacterService)
00017 | local t2 = {
00018 | 	Color3.new(0.9921568627450981, 0.1607843137254902, 0.2627450980392157),
00019 | 	Color3.new(0.00392156862745098, 0.6352941176470588, 1),
00020 | 	Color3.new(0.00784313725490196, 0.7215686274509804, 0.3411764705882353),
00021 | 	BrickColor.new("Bright violet").Color,
00022 | 	BrickColor.new("Bright orange").Color,
00023 | 	BrickColor.new("Bright yellow").Color,
00024 | 	BrickColor.new("Light reddish violet").Color,

--- LINES 82-125 ---
00082 | 				arg1.HasVerifiedBadge = Source.HasVerifiedBadge
00083 | 			end
00084 | 		end
00085 | 	else
00086 | 		local _ = Sender.HasVerifiedBadge
00087 | 		local DisplayName = Sender.DisplayName
00088 | 		local Name = Sender.Name
00089 | 		local UserId = Sender.UserId
00090 | 		local NametagType = arg1.NametagType or "Default"
00091 | 		if Sender.Character then
00092 | 			if Sender.Character:GetAttribute("HasVerifiedBadge") then
00093 | 				Sender.Character:GetAttribute("HasVerifiedBadge")
00094 | 			end
00095 | 			if Sender.Character:GetAttribute("DisplayName") then
00096 | 				DisplayName = Sender.Character:GetAttribute("DisplayName")
00097 | 			end
00098 | 			if Sender.Character:GetAttribute("Username") then
00099 | 				Name = Sender.Character:GetAttribute("Username")
00100 | 			end
00101 | 			if Sender.Character:GetAttribute("UserId") then
00102 | 				UserId = Sender.Character:GetAttribute("UserId")
00103 | 			end
00104 | 			local CharacterService2 = CharacterService
00105 | 			local CharacterFromTag = CharacterService2:GetCharacterFromTag(Sender.Character:GetAttribute("Tag"))
00106 | 			if CharacterFromTag and CharacterFromTag.DataRegistry:Get("Nametag") then
00107 | 				NametagType = CharacterFromTag.DataRegistry:Get("Nametag")
00108 | 			end
00109 | 		end
00110 | 		arg1.SenderDisplayName = DisplayName
00111 | 		arg1.SenderUsername = Name
00112 | 		arg1.SenderUserId = UserId
00113 | 		arg1.NametagType = NametagType
00114 | 	end
00115 | 	if arg1.SenderDisplayName and arg1.HasVerifiedBadge then
00116 | 		arg1.SenderDisplayName = arg1.SenderDisplayName .. utf8.char(57344)
00117 | 	end
00118 | 	if arg1.SenderUserId then
00119 | 		local Icon = UserData.GetIcon({ UserId = arg1.SenderUserId })
00120 | 		if Icon then
00121 | 			if Icon.Image then
00122 | 				arg1.IconRenderType = "Image"
00123 | 				arg1.IconImage = Icon.Image
00124 | 				return
00125 | 			elseif Icon.Type == "ContentCreator" then

--- LINES 171-233 ---
00171 | 		return "[From " .. arg1.Channel:GetRecipientsText() .. "] "
00172 | 	end
00173 | 	return ""
00174 | end
00175 | function t.GetPrefix(arg1)
00176 | 	--[[ line: 212 | upvalues: none]]
00177 | 	return arg1:GetWhisperContents((arg1:GetSender()))
00178 | end
00179 | function t.GetNametag(arg1)
00180 | 	--[[ line: 217 | upvalues: (ref) t2, (ref) GetNameValue, (ref) TagHandler]]
00181 | 	arg1:GetSender()
00182 | 	if arg1.SenderDisplayName then
00183 | 		local SenderUsername = arg1.SenderUsername
00184 | 		local t3 = t2
00185 | 		local value = t3[(GetNameValue(SenderUsername) + 0) % #t2 + 1]
00186 | 		if value == nil then
00187 | 			value = Color3.fromRGB(255, 255, 255)
00188 | 		end
00189 | 		local Hex = value:ToHex()
00190 | 		local NametagType
00191 | 		if arg1.TagHandler == nil and (arg1.NametagType and arg1.NametagType ~= "Default") then
00192 | 			NametagType = TagHandler.TryGetTagModuleByID(arg1.NametagType)
00193 | 		else
00194 | 			NametagType = nil
00195 | 		end
00196 | 		if arg1.TagHandler ~= nil or NametagType ~= nil then
00197 | 			if arg1.TagHandler == nil then
00198 | 				local new = TagHandler.new
00199 | 				local t4 = {
00200 | 					Module = NametagType,
00201 | 					ScaleType = TagHandler.ScaleTypes.Y,
00202 | 					ZIndexMode = TagHandler.ZIndexModes.Sibling,
00203 | 					GlobalTransparency = true,
00204 | 					InitialBind = false,
00205 | 					InitialInstancesEnabled = 0
00206 | 				}
00207 | 				local Value
00208 | 				if arg1.InstancesActive == nil then
00209 | 					Value = false
00210 | 				else
00211 | 					Value = arg1.InstancesActive.Value
00212 | 				end
00213 | 				t4.InitialInstancesEnabled = Value
00214 | 				arg1.TagHandler = new(t4)
00215 | 				arg1.TagHandler:Initialize()
00216 | 				arg1.TagHandler:SetText(arg1.SenderDisplayName)
00217 | 				local TextSize = arg1.TagHandler:GetTextBounds(arg1.TextLabel.TextSize)
00218 | 				arg1.TagHandler.Frame.Size = UDim2.new(0, TextSize.X, 0, TextSize.Y)
00219 | 				arg1.TagHandler:SetBinded(arg1.Active.Value)
00220 | 			end
00221 | 			return arg1.TagHandler, "<font color=\"#" .. Hex .. "\">: </font>"
00222 | 		end
00223 | 		return "<font color=\"#" .. Hex .. "\">" .. arg1.SenderDisplayName .. ": </font>"
00224 | 	end
00225 | 	return "unknown: "
00226 | end
00227 | function t.SetParent(arg1, arg2)
00228 | 	--[[ line: 266 | upvalues: none]]
00229 | 	if not arg1.Rendered then
00230 | 		error("Trying to parent an unrendered message.")
00231 | 	end
00232 | 	arg1.Frame.Parent = arg2
00233 | end

--- LINES 348-431 ---
00348 | 		end
00349 | 	end
00350 | 	return arg1.RoleIconFrame
00351 | end
00352 | function t.InvalidSender(arg1: userdata?)
00353 | 	--[[ line: 396 | upvalues: (ref) Players]]
00354 | 	return arg1 == nil or arg1 == Players.LocalPlayer
00355 | end
00356 | function t.CleanNametagConnections(arg1)
00357 | 	--[[ line: 400 | upvalues: none]]
00358 | 	if arg1.PreviousNametagConnections then
00359 | 		for _, PreviousNametagConnection in ipairs(arg1.PreviousNametagConnections) do
00360 | 			PreviousNametagConnection:Disconnect()
00361 | 		end
00362 | 		arg1.PreviousNametagConnections = nil
00363 | 	end
00364 | 	if arg1.PreviousNametagButtons then
00365 | 		for _, PreviousNametagButton in ipairs(arg1.PreviousNametagButtons) do
00366 | 			PreviousNametagButton:Destroy()
00367 | 		end
00368 | 		arg1.PreviousNametagButtons = nil
00369 | 	end
00370 | end
00371 | function t.CreateNametagButton(arg1, arg2)
00372 | 	--[[ line: 416 | upvalues: (ref) t]]
00373 | 	local TextButton = Instance.new("TextButton")
00374 | 	TextButton.Position = arg2.Position
00375 | 	TextButton.Size = arg2.Size
00376 | 	TextButton.BackgroundTransparency = 1
00377 | 	TextButton.Active = true
00378 | 	TextButton.Text = ""
00379 | 	TextButton.Name = "NametagButton"
00380 | 	TextButton.Parent = arg1.Frame
00381 | 	table.insert(arg1.PreviousNametagButtons, TextButton)
00382 | 	table.insert(arg1.PreviousNametagConnections, TextButton.InputBegan:Connect(function(arg3)
00383 | 		--[[ line: 426 | upvalues: (copy) arg1, (ref) t]]
00384 | 		if arg3.UserInputState == Enum.UserInputState.End and (arg3.UserInputType == Enum.UserInputType.MouseButton1 or (arg3.UserInputType == Enum.UserInputType.Touch or arg3.KeyCode == Enum.KeyCode.ButtonA)) then
00385 | 			local Sender = arg1:GetSender()
00386 | 			if not t.InvalidSender(Sender) then
00387 | 				arg1.ChatUI:ShorthandWhisper(Sender.UserId)
00388 | 			end
00389 | 		end
00390 | 	end))
00391 | end
00392 | function t.UpdateNametag(arg1)
00393 | 	--[[ line: 438 | upvalues: none]]
00394 | 	arg1:CleanNametagConnections()
00395 | 	local NametagID = arg1.TextLabel:GetElementByID(arg1.NametagID)
00396 | 	if NametagID then
00397 | 		arg1.PreviousNametagButtons = {}
00398 | 		arg1.PreviousNametagConnections = {}
00399 | 		if NametagID.Class == "BaseTextClass" then


==================================================
MATCH #4
PATH: CorePackages.Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.User
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 8499
MATCHING LINES: 2
==================================================

--- LINES 102-125 ---
00102 | 		end
00103 | 	end
00104 | 	AppStorageService:Flush()
00105 | end
00106 | function t.setToLocalPlayer(arg1)
00107 | 	--[[ line: 136 | upvalues: (ref) FFlagEnableBlackbirdCheck, (ref) Players]]
00108 | 	if FFlagEnableBlackbirdCheck and arg1.hasRobloxSubscription ~= nil then
00109 | 		local Players2 = Players
00110 | 		Players2:SetLocalPlayerInfo(arg1.userId, arg1.username, arg1.displayName or "", arg1.membershipType, arg1.isUnder13, arg1.hasRobloxSubscription)
00111 | 	else
00112 | 		local Players2 = Players
00113 | 		Players2:SetLocalPlayerInfo(arg1.userId, arg1.username, arg1.displayName or "", arg1.membershipType, arg1.isUnder13)
00114 | 	end
00115 | end
00116 | function t.setToLocalStorage(arg1)
00117 | 	--[[ line: 157 | upvalues: (ref) AppStorageService, (ref) AuthLocalStorageKeys, (ref) FFlagEnableBlackbirdCheck, (ref) HasRobloxSubscriptionStorageKey, (ref) Logger]]
00118 | 	local AppStorageService2 = AppStorageService
00119 | 	AppStorageService2:SetItem(AuthLocalStorageKeys.UserId, (tostring(arg1.userId)))
00120 | 	local AppStorageService3 = AppStorageService
00121 | 	AppStorageService3:SetItem(AuthLocalStorageKeys.Username, arg1.username)
00122 | 	local AppStorageService4 = AppStorageService
00123 | 	AppStorageService4:SetItem(AuthLocalStorageKeys.Membership, (tostring(arg1.membershipType)))
00124 | 	local AppStorageService5 = AppStorageService
00125 | 	AppStorageService5:SetItem(AuthLocalStorageKeys.IsUnder13, (tostring(arg1.isUnder13)))


==================================================
MATCH #5
PATH: CorePackages.Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.mutePlayer
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3336
MATCHING LINES: 3
==================================================

--- LINES 29-52 ---
00029 | 			ChatMute.mutePlayer({ userId = arg1.userId })
00030 | 			return {
00031 | 				key = Constants.SuccessfulMuteKey,
00032 | 				args = { RBX_NAME = arg1.displayName },
00033 | 				metadata = arg3 and "Roblox.GlobalMute.Info.Success" or "Roblox.Mute.Info.Success"
00034 | 			}
00035 | 		end
00036 | 		local resolveMuteTarget = ChatMute.resolveMuteTarget(arg1.displayName, (tostring(arg2.UserId)))
00037 | 		if resolveMuteTarget.playerInfo then
00038 | 			ChatMute.mutePlayer(resolveMuteTarget.playerInfo)
00039 | 		end
00040 | 		return { key = resolveMuteTarget.key, args = resolveMuteTarget.args, metadata = resolveMuteTarget.playerInfo and "Roblox.Mute.Info.Success" or "Roblox.Mute.Error.Unknown" }
00041 | 	end
00042 | 	local context = ExpChatShared.context
00043 | 	local v1 = nil
00044 | 	if arg3 then
00045 | 		if tonumber(arg1.userId) then
00046 | 			if context.globalMutedUsersStore then
00047 | 				context.globalMutedUsersStore.muteGlobalUserId(arg1.userId)
00048 | 				return {
00049 | 					key = Constants.SuccessfulMuteKey,
00050 | 					args = { RBX_NAME = arg1.displayName },
00051 | 					metadata = "Roblox.GlobalMute.Info.Success"
00052 | 				}


==================================================
MATCH #6
PATH: CorePackages.Workspace.Packages._Index.ChatMute.ChatMute.resolvePlayerTarget
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1109
MATCHING LINES: 1
==================================================

--- LINES 33-44 ---
00033 | 	if string.sub(string.lower(arg1), 1, 1) == "@" then
00034 | 		str = "@" .. value.username
00035 | 	else
00036 | 		str = value.displayName
00037 | 	end
00038 | 	return {
00039 | 		key = arg3,
00040 | 		args = { RBX_NAME = str },
00041 | 		playerInfo = value
00042 | 	}
00043 | end
00044 | return resolvePlayerTarget


==================================================
MATCH #7
PATH: CorePackages.Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Discussion.DiscussionTopLine
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1434
MATCHING LINES: 1
==================================================

--- LINES 14-33 ---
00014 | local function DiscussionTopLine(arg1: {[any]: any})
00015 | 	--[[ line: 26 | upvalues: (ref) SignalsReact, (ref) React, (ref) toDisplayName, (ref) Foundation, (ref) MessageTimestamp]]
00016 | 	local getIdentity = SignalsReact.useSignalBinding(arg1.getIdentity)
00017 | 	local useMemo = React.useMemo(function()
00018 | 		--[[ line: 28 | upvalues: (ref) getIdentity, (ref) toDisplayName]]
00019 | 		return getIdentity:map(toDisplayName)
00020 | 	end, { getIdentity })
00021 | 	return React.createElement(Foundation.View, { tag = arg1.tag, LayoutOrder = arg1.LayoutOrder, testId = arg1.testId }, { Name = React.createElement(Foundation.Text, {
00022 | 			tag = arg1.nameTag,
00023 | 			Text = useMemo,
00024 | 			LayoutOrder = 1,
00025 | 			testId = "discussion-name"
00026 | 		}), Timestamp = React.createElement(MessageTimestamp, {
00027 | 			getSentAtUnixMilliseconds = arg1.getSentAtUnixMilliseconds,
00028 | 			tag = arg1.timestampTag,
00029 | 			LayoutOrder = 2,
00030 | 			testId = "discussion-timestamp"
00031 | 		}) })
00032 | end
00033 | return React.memo(DiscussionTopLine)


==================================================
MATCH #8
PATH: CorePackages.Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Discussion.MessageDiscussionItem
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3070
MATCHING LINES: 1
==================================================

--- LINES 23-43 ---
00023 | 	local NextOrder = createNextOrder()
00024 | 	local NextOrder2 = createNextOrder()
00025 | 	local t2 = {}
00026 | 	if itemSignal.showIdentity then
00027 | 		t2.TopLine = React.createElement(DiscussionTopLine, {
00028 | 			getIdentity = itemSignal.getIdentity,
00029 | 			getSentAtUnixMilliseconds = itemSignal.getSentAtUnixMilliseconds,
00030 | 			tag = discussion.topLineTag,
00031 | 			nameTag = discussion.nameTag,
00032 | 			timestampTag = discussion.timestampTag,
00033 | 			LayoutOrder = NextOrder2(),
00034 | 			testId = "discussion-top-line"
00035 | 		})
00036 | 	end
00037 | 	for v1, v2 in itemSignal.contents do
00038 | 		local t3 = t
00039 | 		local value = t3[v2.kind]
00040 | 		if value then
00041 | 			t2["content" .. v1] = React.createElement(value, { getContent = v2.getContent, LayoutOrder = NextOrder2() })
00042 | 		end
00043 | 	end


==================================================
MATCH #9
PATH: CorePackages.Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Sizing
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 7600
MATCHING LINES: 1
==================================================

--- LINES 130-150 ---
00130 | 	local t6 = {
00131 | 		frameTag = flag and "col size-full-0 auto-y padding-x-small" or "col size-full-0 auto-y padding-x-medium",
00132 | 		headRowTag = flag and "row align-x-left align-y-top size-full-0 auto-y gap-small padding-top-medium" or "row align-x-left align-y-top size-full-0 auto-y gap-medium padding-top-large",
00133 | 		continuationRowTag = flag and "row align-x-left align-y-top size-full-0 auto-y gap-small padding-top-xxsmall" or "row align-x-left align-y-top size-full-0 auto-y gap-medium padding-top-xxsmall",
00134 | 		gutterTag = flag and "size-600-0" or "size-800-0",
00135 | 		avatarTag = flag and "size-600-600" or "size-800-800",
00136 | 		columnTag = "col grow size-0 auto-y gap-xsmall",
00137 | 		topLineTag = "row align-y-center size-full-0 auto-y gap-xsmall",
00138 | 		nameTag = flag and "auto-xy text-align-x-left text-caption-small content-default" or "auto-xy text-align-x-left text-caption-large content-default",
00139 | 		timestampTag = flag and "auto-xy padding-x-xsmall text-caption-small content-muted" or "auto-xy padding-x-xsmall text-body-small content-muted",
00140 | 		estimatedRowHeight = 0
00141 | 	}
00142 | 	local Medium
00143 | 	if flag then
00144 | 		Medium = arg3.Padding.Medium
00145 | 	else
00146 | 		Medium = arg3.Padding.Large
00147 | 	end
00148 | 	local CaptionSmall2
00149 | 	if flag then
00150 | 		CaptionSmall2 = arg3.Typography.CaptionSmall


==================================================
MATCH #10
PATH: CorePackages.Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.TakeCapture
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 7225
MATCHING LINES: 6
==================================================

--- LINES 89-111 ---
00089 | 			if not ScreenshotHud or ScreenshotHud.HideCoreGuiForCaptures then
00090 | 				result = removeCoreUI()
00091 | 				flag = true
00092 | 			end
00093 | 			local CustomBillboards = Enum.GuiType.CustomBillboards
00094 | 			if GuiService:GetGuiIsVisible(CustomBillboards) then
00095 | 				GuiService:ToggleGuiIsVisibleForCaptures(CustomBillboards)
00096 | 			end
00097 | 			local PlayerNameplates = Enum.GuiType.PlayerNameplates
00098 | 			if GuiService:GetGuiIsVisible(PlayerNameplates) then
00099 | 				GuiService:ToggleGuiIsVisibleForCaptures(PlayerNameplates)
00100 | 			end
00101 | 		end
00102 | 		arg2:dispatch(OverlayActivated())
00103 | 		CaptureService:OnCaptureBegan()
00104 | 		task.wait(0.1)
00105 | 		local AvatarAssets = getAvatarAssets()
00106 | 		local UserMetadata = getUserMetadata()
00107 | 		if next(AvatarAssets) == nil and next(UserMetadata) == nil then
00108 | 			CaptureService:SaveScreenshotCapture()
00109 | 		else
00110 | 			local t = { avatarItems = 0, userMetadata = 0 }
00111 | 			if next(AvatarAssets) == nil then

--- LINES 135-152 ---
00135 | 		end
00136 | 		if flag then
00137 | 			result()
00138 | 		end
00139 | 		local CustomBillboards = Enum.GuiType.CustomBillboards
00140 | 		if not GuiService:GetGuiIsVisible(CustomBillboards) then
00141 | 			GuiService:ToggleGuiIsVisibleForCaptures(CustomBillboards)
00142 | 		end
00143 | 		local PlayerNameplates = Enum.GuiType.PlayerNameplates
00144 | 		if not GuiService:GetGuiIsVisible(PlayerNameplates) then
00145 | 			GuiService:ToggleGuiIsVisibleForCaptures(PlayerNameplates)
00146 | 		end
00147 | 		IXPServiceWrapper:LogUserLayerExposure(FStringSocialCaptureTakenIXPLayer)
00148 | 		if FFlagMomentsCaptureEndIxpEnabled and isEligibleForMoments(arg2:getState()[Constants.RoduxKey].MomentsEligibility) then
00149 | 			logCaptureEndLayerExposure()
00150 | 		end
00151 | 	end
00152 | end


==================================================
MATCH #11
PATH: CorePackages.Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.RBXMuteCommand
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2645
MATCHING LINES: 2
==================================================

--- LINES 13-34 ---
00013 | require(script.Parent.types)
00014 | return {
00015 | 	name = script.Name,
00016 | 	alias = { "/mute", "/m" },
00017 | 	clientRun = function(arg1, arg2, arg3, arg4)
00018 | 		--[[ line: 20 | upvalues: (ref) FFlagExpChatUseChatMuteStore, (ref) ChatMute, (ref) t, (ref) getPlayersFromString]]
00019 | 		if FFlagExpChatUseChatMuteStore then
00020 | 			local resolveMuteTarget = ChatMute.resolveMuteTarget(string.split(arg3, " ")[2], (tostring(arg2)))
00021 | 			if resolveMuteTarget.playerInfo then
00022 | 				ChatMute.mutePlayer(resolveMuteTarget.playerInfo)
00023 | 			end
00024 | 			local t2 = { key = resolveMuteTarget.key, args = resolveMuteTarget.args, metadata = 0 }
00025 | 			local t3 = t
00026 | 			t2.metadata = t3[resolveMuteTarget.key]
00027 | 			return t2
00028 | 		end
00029 | 		local value = string.split(arg3, " ")[2]
00030 | 		if not value then
00031 | 			return {
00032 | 				key = "CoreScripts.TextChat.Mute.Error.TargetDoesNotExist",
00033 | 				args = { RBX_NAME = "" },
00034 | 				metadata = "Roblox.Mute.Error.PlayerNotFound"


==================================================
MATCH #12
PATH: CorePackages.Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.RBXUnmuteCommand
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2690
MATCHING LINES: 2
==================================================

--- LINES 13-34 ---
00013 | require(script.Parent.types)
00014 | return {
00015 | 	name = script.Name,
00016 | 	alias = { "/unmute", "/um" },
00017 | 	clientRun = function(arg1, arg2, arg3, arg4)
00018 | 		--[[ line: 20 | upvalues: (ref) FFlagExpChatUseChatMuteStore, (ref) ChatMute, (ref) t, (ref) getPlayersFromString]]
00019 | 		if FFlagExpChatUseChatMuteStore then
00020 | 			local resolveUnmuteTarget = ChatMute.resolveUnmuteTarget(string.split(arg3, " ")[2], (tostring(arg2)))
00021 | 			if resolveUnmuteTarget.playerInfo then
00022 | 				ChatMute.unmutePlayer(resolveUnmuteTarget.playerInfo)
00023 | 			end
00024 | 			local t2 = { key = resolveUnmuteTarget.key, args = resolveUnmuteTarget.args, metadata = 0 }
00025 | 			local t3 = t
00026 | 			t2.metadata = t3[resolveUnmuteTarget.key]
00027 | 			return t2
00028 | 		end
00029 | 		local value = string.split(arg3, " ")[2]
00030 | 		if not value then
00031 | 			return {
00032 | 				key = "CoreScripts.TextChat.Mute.Error.TargetDoesNotExist",
00033 | 				args = { RBX_NAME = "" },
00034 | 				metadata = "Roblox.Unmute.Error.PlayerNotFound"


==================================================
MATCH #13
PATH: CorePackages.Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.Commands.MuteCommand
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 555
MATCHING LINES: 2
==================================================

--- LINES 3-16 ---
00003 | local Parent = script:FindFirstAncestor("TextChannelWindow").Parent
00004 | local ChatMute = require(Parent.ChatMute)
00005 | return {
00006 | 	aliases = { "/mute", "/m" },
00007 | 	run = function(arg1: string, arg2: string)
00008 | 		--[[ line: 13 | upvalues: (ref) ChatMute]]
00009 | 		local value = string.split(arg1, " ")[2]
00010 | 		local resolveMuteTarget = ChatMute.resolveMuteTarget(value, arg2)
00011 | 		if resolveMuteTarget.playerInfo then
00012 | 			ChatMute.mutePlayer(resolveMuteTarget.playerInfo)
00013 | 		end
00014 | 		return { key = resolveMuteTarget.key, args = resolveMuteTarget.args }
00015 | 	end
00016 | }


==================================================
MATCH #14
PATH: CorePackages.Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.Commands.UnmuteCommand
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 571
MATCHING LINES: 2
==================================================

--- LINES 3-16 ---
00003 | local Parent = script:FindFirstAncestor("TextChannelWindow").Parent
00004 | local ChatMute = require(Parent.ChatMute)
00005 | return {
00006 | 	aliases = { "/unmute", "/um" },
00007 | 	run = function(arg1: string, arg2: string)
00008 | 		--[[ line: 8 | upvalues: (ref) ChatMute]]
00009 | 		local value = string.split(arg1, " ")[2]
00010 | 		local resolveUnmuteTarget = ChatMute.resolveUnmuteTarget(value, arg2)
00011 | 		if resolveUnmuteTarget.playerInfo then
00012 | 			ChatMute.unmutePlayer(resolveUnmuteTarget.playerInfo)
00013 | 		end
00014 | 		return { key = resolveUnmuteTarget.key, args = resolveUnmuteTarget.args }
00015 | 	end
00016 | }


==================================================
MATCH #15
PATH: CoreGui.RobloxGui.Modules.AvatarContextMenu.ContextMenuGui
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 11136
MATCHING LINES: 9
==================================================

--- LINES 160-182 ---
00160 | 	UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
00161 | 	UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Top
00162 | 	UIListLayout2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
00163 | 		--[[ line: 166 | upvalues: (copy) ScrollingFrame, (copy) UIListLayout2]]
00164 | 		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout2.AbsoluteContentSize.Y)
00165 | 	end)
00166 | 	UIListLayout2.Parent = ScrollingFrame
00167 | 	local TextButton = Instance.new("TextButton")
00168 | 	TextButton.Name = "NameTag"
00169 | 	TextButton.AnchorPoint = Vector2.new(0.5, 1)
00170 | 	TextButton.BackgroundColor3 = arg2.NameTagColor
00171 | 	TextButton.AutoButtonColor = false
00172 | 	TextButton.BorderSizePixel = 0
00173 | 	TextButton.LayoutOrder = 1
00174 | 	TextButton.Size = UDim2.new(1, -12, 0.16, 0)
00175 | 	TextButton.Font = arg2.Font
00176 | 	TextButton.TextColor3 = arg2.TextColor
00177 | 	TextButton.TextSize = 24 * arg2.TextScale
00178 | 	TextButton.Text = ""
00179 | 	TextButton.TextXAlignment = Enum.TextXAlignment.Center
00180 | 	TextButton.TextYAlignment = Enum.TextYAlignment.Center
00181 | 	TextButton.Selectable = false
00182 | 	TextButton.Parent = Frame

--- LINES 204-248 ---
00204 | 	arg1.ContextMenuFrame.SliceCenter = arg2.BackgroundImageSliceCenter
00205 | 	arg1.ContextMenuFrame.CloseMenuButton.Image = arg2.LeaveMenuImage
00206 | 	arg1.ContextMenuFrame.MenuSizeConstraint.MaxSize = arg2.MaxSize
00207 | 	arg1.ContextMenuFrame.MenuSizeConstraint.MinSize = arg2.MinSize
00208 | 	arg1.ContextMenuFrame.MenuAspectRatio.AspectRatio = arg2.AspectRatio
00209 | 	local Content = arg1.ContextMenuFrame.Content
00210 | 	Content.ContextActionList.BackgroundColor3 = arg2.ButtonFrameColor
00211 | 	Content.ContextActionList.BackgroundTransparency = arg2.ButtonFrameTransparency
00212 | 	Content.NameTag.BackgroundColor3 = arg2.NameTagColor
00213 | 	Content.NameTag.Font = arg2.Font
00214 | 	Content.NameTag.TextColor3 = arg2.TextColor
00215 | 	Content.NameTag.TextSize = 24 * arg2.TextScale
00216 | 	Content.NameTag.Underline.BackgroundColor3 = arg2.NameUnderlineColor
00217 | 	if result then
00218 | 		result:UpdateGuiTheme(arg2)
00219 | 	end
00220 | end
00221 | function t.BuildPlayerCarousel(arg1, arg2, arg3)
00222 | 	--[[ line: 239 | upvalues: (ref) result, (ref) AvatarContextMenu, (ref) BindableEvent]]
00223 | 	if not result then
00224 | 		result = require(AvatarContextMenu.PlayerCarousel).new(arg3)
00225 | 		result.rbxGui.Parent = arg1.ContextMenuFrame.Content
00226 | 	end
00227 | 	result:ClearPlayerEntries()
00228 | 	if arg1.PlayerChangedConnection then
00229 | 		arg1.PlayerChangedConnection:Disconnect()
00230 | 	end
00231 | 	arg1.PlayerChangedConnection = result.PlayerChanged:Connect(function(arg4)
00232 | 		--[[ line: 251 | upvalues: (copy) arg1, (ref) BindableEvent]]
00233 | 		if arg4 then
00234 | 			arg1.ContextMenuFrame.Content.NameTag.Text = arg4.Name
00235 | 		else
00236 | 			arg1.ContextMenuFrame.Content.NameTag.Text = ""
00237 | 		end
00238 | 		BindableEvent:Fire(arg4)
00239 | 	end)
00240 | 	for i = 1, #arg2 do
00241 | 		local result2 = result
00242 | 		result2:CreatePlayerEntry(arg2[i][1], arg2[i][2])
00243 | 	end
00244 | 	result:FadeTowardsEdges()
00245 | 	result:AddCarouselDivider()
00246 | end
00247 | function t.RemovePlayerEntry(_, arg1)
00248 | 	--[[ line: 267 | upvalues: (ref) result]]


==================================================
MATCH #16
PATH: CoreGui.RobloxGui.Modules.AvatarContextMenu.ThemeHandler
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2803
MATCHING LINES: 1
==================================================

--- LINES 4-24 ---
00004 | local StarterGui = game:GetService("StarterGui")
00005 | local t = {
00006 | 	BackgroundImage = "rbxasset://textures/blackBkg_round.png",
00007 | 	BackgroundImageScaleType = Enum.ScaleType.Slice,
00008 | 	BackgroundImageSliceCenter = Rect.new(12, 12, 12, 12),
00009 | 	BackgroundImageTransparency = 0,
00010 | 	BackgroundTransparency = 1,
00011 | 	BackgroundColor = Color3.fromRGB(31, 31, 31),
00012 | 	NameTagColor = Color3.fromRGB(79, 79, 79),
00013 | 	NameUnderlineColor = Color3.fromRGB(255, 255, 255),
00014 | 	ButtonFrameColor = Color3.fromRGB(79, 79, 79),
00015 | 	ButtonFrameTransparency = 0,
00016 | 	ButtonImage = "",
00017 | 	ButtonImageScaleType = Enum.ScaleType.Slice,
00018 | 	ButtonImageSliceCenter = Rect.new(8, 6, 46, 44),
00019 | 	ButtonColor = Color3.fromRGB(79, 79, 79),
00020 | 	ButtonTransparency = 1,
00021 | 	ButtonHoverColor = Color3.fromRGB(163, 162, 165),
00022 | 	ButtonHoverTransparency = 0.5,
00023 | 	ButtonUnderlineColor = Color3.fromRGB(137, 137, 137),
00024 | 	Font = Enum.Font.SourceSansBold,


==================================================
MATCH #17
PATH: CoreGui.RobloxGui.Modules.PlayerList.Components.Connection.PlayerServiceConnector
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 4530
MATCHING LINES: 10
==================================================

--- LINES 3-66 ---
00003 | local CorePackages = game:GetService("CorePackages")
00004 | local Players = game:GetService("Players")
00005 | local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
00006 | local Roact = require(CorePackages.Packages.Roact)
00007 | local RoactRodux = require(CorePackages.Packages.RoactRodux)
00008 | local Parent = script.Parent.Parent.Parent
00009 | local AddPlayer = require(Parent.Actions.AddPlayer)
00010 | local RemovePlayer = require(Parent.Actions.RemovePlayer)
00011 | local MakePlayerInfoRequests = require(Parent.Thunks.MakePlayerInfoRequests)
00012 | local EventConnection = require(script.Parent.EventConnection)
00013 | local FFlagBadgeVisibilitySettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBadgeVisibilitySettingEnabled
00014 | local FFlagReplacePlayerIconRoduxWithSignal = require(CorePackages.Workspace.Packages.SharedFlags).FFlagReplacePlayerIconRoduxWithSignal
00015 | local DefineFastFlag = game:DefineFastFlag("DeferPlayerInfoRequests", false)
00016 | local PlayerIconInfoStore = require(CorePackages.Workspace.Packages.PlayerIconInfoStore).PlayerIconInfoStore
00017 | local PlayerServiceConnector = Roact.PureComponent:extend("PlayerServiceConnector")
00018 | function PlayerServiceConnector.didMount(arg1)
00019 | 	--[[ line: 23 | upvalues: (ref) Players, (ref) FFlagBadgeVisibilitySettingEnabled, (ref) RobloxReplicatedStorage, (ref) DefineFastFlag]]
00020 | 	local Players2 = Players:GetPlayers()
00021 | 	for _, Player in ipairs(Players2) do
00022 | 		arg1.props.addPlayer(Player)
00023 | 		arg1.props.makePlayerInfoRequests(Player)
00024 | 	end
00025 | 	if FFlagBadgeVisibilitySettingEnabled then
00026 | 		spawn(function()
00027 | 			--[[ line: 31 | upvalues: (ref) RobloxReplicatedStorage, (copy) arg1, (ref) Players, (ref) DefineFastFlag]]
00028 | 			arg1.sendPlayerProfileSettingsConnection = RobloxReplicatedStorage:WaitForChild("SendPlayerProfileSettings", 1 / 0).OnClientEvent:Connect(function(arg2: string)
00029 | 				--[[ line: 33 | upvalues: (ref) Players, (ref) DefineFastFlag, (copy) arg1]]
00030 | 				local PlayerByUserId = Players:GetPlayerByUserId((tonumber(arg2)))
00031 | 				if PlayerByUserId then
00032 | 					if DefineFastFlag then
00033 | 						task.defer(function()
00034 | 							--[[ line: 38 | upvalues: (copy) arg1, (ref) PlayerByUserId]]
00035 | 							arg1.props.makePlayerInfoRequests(PlayerByUserId)
00036 | 						end)
00037 | 						return
00038 | 					end
00039 | 					arg1.props.makePlayerInfoRequests(PlayerByUserId)
00040 | 				end
00041 | 			end)
00042 | 		end)
00043 | 	end
00044 | end
00045 | function PlayerServiceConnector.render(arg1)
00046 | 	--[[ line: 50 | upvalues: (ref) Roact, (ref) EventConnection, (ref) Players]]
00047 | 	local createFragment = Roact.createFragment
00048 | 	local t = { PlayerAddedConnection = 0, PlayerRemovingConnection = 0 }
00049 | 	local createElement = Roact.createElement
00050 | 	local EventConnection2 = EventConnection
00051 | 	local t2 = { event = Players.PlayerAdded, callback = function(arg2)
00052 | 			--[[ line: 54 | upvalues: (copy) arg1]]
00053 | 			arg1.props.addPlayer(arg2)
00054 | 			arg1.props.makePlayerInfoRequests(arg2)
00055 | 		end }
00056 | 	t.PlayerAddedConnection = createElement(EventConnection2, t2)
00057 | 	local createElement2 = Roact.createElement
00058 | 	local EventConnection3 = EventConnection
00059 | 	local t3 = { event = Players.PlayerRemoving, callback = function(arg2)
00060 | 			--[[ line: 62 | upvalues: (copy) arg1]]
00061 | 			arg1.props.removePlayer(arg2)
00062 | 		end }
00063 | 	t.PlayerRemovingConnection = createElement2(EventConnection3, t3)
00064 | 	return createFragment(t)
00065 | end
00066 | function PlayerServiceConnector.willUnmount(arg1)

--- LINES 69-92 ---
00069 | 	for _, Player in ipairs(Players2) do
00070 | 		arg1.props.removePlayer(Player)
00071 | 	end
00072 | 	if FFlagBadgeVisibilitySettingEnabled and arg1.sendPlayerProfileSettingsConnection then
00073 | 		arg1.sendPlayerProfileSettingsConnection:Disconnect()
00074 | 	end
00075 | end
00076 | local function mapDispatchToProps(arg1)
00077 | 	--[[ line: 80 | upvalues: (ref) AddPlayer, (ref) MakePlayerInfoRequests, (ref) FFlagReplacePlayerIconRoduxWithSignal, (ref) PlayerIconInfoStore, (ref) RemovePlayer]]
00078 | 	return { addPlayer = function(arg2)
00079 | 			--[[ line: 82 | upvalues: (copy) arg1, (ref) AddPlayer]]
00080 | 			return arg1(AddPlayer(arg2))
00081 | 		end, makePlayerInfoRequests = function(arg2)
00082 | 			--[[ line: 86 | upvalues: (copy) arg1, (ref) MakePlayerInfoRequests]]
00083 | 			return arg1(MakePlayerInfoRequests(arg2))
00084 | 		end, removePlayer = function(arg2)
00085 | 			--[[ line: 90 | upvalues: (ref) FFlagReplacePlayerIconRoduxWithSignal, (ref) PlayerIconInfoStore, (copy) arg1, (ref) RemovePlayer]]
00086 | 			if FFlagReplacePlayerIconRoduxWithSignal then
00087 | 				PlayerIconInfoStore.removePlayer(arg2.UserId)
00088 | 			end
00089 | 			return arg1(RemovePlayer(arg2))
00090 | 		end }
00091 | end
00092 | return RoactRodux.connect(nil, mapDispatchToProps)(PlayerServiceConnector)


==================================================
MATCH #18
PATH: CoreGui.RobloxGui.Modules.PlayerList.Components.Presentation.PlayerNameTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 7119
MATCHING LINES: 9
==================================================

--- LINES 11-52 ---
00011 | local Connection = Parent.Components.Connection
00012 | local WithLayoutValues = require(Connection.LayoutValues).WithLayoutValues
00013 | local usePlayerCombinedName = require(Parent.Hooks.usePlayerCombinedName)
00014 | local createShallowEqualAndTables = require(Parent.createShallowEqualAndTables)
00015 | local FFlagPlayerListReduceRerenders = require(Parent.Flags.FFlagPlayerListReduceRerenders)
00016 | local useVerifiedBadge = require(CorePackages.Workspace.Packages.UserProfiles).Hooks.useVerifiedBadge
00017 | local FFlagEnableVerifiedBadgeStore = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableVerifiedBadgeStore
00018 | local playerInterface = require(RobloxGui.Modules.Interfaces.playerInterface)
00019 | local PlayerNameTag = React.PureComponent:extend("PlayerNameTag")
00020 | PlayerNameTag.validateProps = t.strictInterface({
00021 | 	player = playerInterface,
00022 | 	isTitleEntry = t.boolean,
00023 | 	isHovered = t.boolean,
00024 | 	layoutOrder = t.integer,
00025 | 	name = t.union(t.string, t.table),
00026 | 	hasVerifiedBadge = t.optional(t.boolean),
00027 | 	textStyle = t.strictInterface({
00028 | 		Color = t.Color3,
00029 | 		Transparency = t.number,
00030 | 		StrokeColor = t.optional(t.Color3),
00031 | 		StrokeTransparency = t.optional(t.number)
00032 | 	}),
00033 | 	textFont = t.strictInterface({
00034 | 		Size = t.number,
00035 | 		MinSize = t.number,
00036 | 		Font = t.enum(Enum.Font),
00037 | 		FontFace = t.optional(t.typeof("Font"))
00038 | 	})
00039 | })
00040 | function PlayerNameTag.render(arg1)
00041 | 	--[[ line: 66 | upvalues: (ref) WithLayoutValues, (ref) FFlagEnableVerifiedBadgeStore, (ref) UserLib, (ref) React, (ref) VerifiedBadges]]
00042 | 	return WithLayoutValues(function(arg2)
00043 | 		--[[ line: 67 | upvalues: (copy) arg1, (ref) FFlagEnableVerifiedBadgeStore, (ref) UserLib, (ref) React, (ref) VerifiedBadges]]
00044 | 		local IconUnSelectedColor = arg2.IconUnSelectedColor
00045 | 		if arg1.props.isHovered then
00046 | 			IconUnSelectedColor = arg2.IconSelectedColor
00047 | 		end
00048 | 		local FontFace = arg1.props.textFont.FontFace
00049 | 		local Size = arg1.props.textFont.Size
00050 | 		local t2 = {}
00051 | 		local PlatformName = arg1.props.player.PlatformName
00052 | 		local hasVerifiedBadge

--- LINES 133-163 ---
00133 | 					TextStrokeTransparency = arg1.props.textStyle.StrokeTransparency,
00134 | 					TextXAlignment = Enum.TextXAlignment.Left,
00135 | 					BackgroundTransparency = 1
00136 | 				}) })
00137 | 		end
00138 | 		return React.createElement("Frame", { LayoutOrder = arg1.props.layoutOrder, Size = arg2.PlayerNameSize, BackgroundTransparency = 1 }, t2)
00139 | 	end)
00140 | end
00141 | local function PlayerNameTagContainer(arg1: {[any]: any})
00142 | 	--[[ line: 185 | upvalues: (ref) usePlayerCombinedName, (ref) FFlagEnableVerifiedBadgeStore, (ref) useVerifiedBadge, (ref) React, (ref) PlayerNameTag, (ref) Cryo]]
00143 | 	local result = usePlayerCombinedName(tostring(arg1.player.UserId), arg1.player.DisplayName)
00144 | 	local player
00145 | 	if FFlagEnableVerifiedBadgeStore then
00146 | 		player = useVerifiedBadge(arg1.player)
00147 | 	else
00148 | 		player = nil
00149 | 	end
00150 | 	local createElement = React.createElement
00151 | 	local PlayerNameTag2 = PlayerNameTag
00152 | 	local join = Cryo.Dictionary.join
00153 | 	local t2 = { name = result, hasVerifiedBadge = 0 }
00154 | 	if not FFlagEnableVerifiedBadgeStore then
00155 | 		player = nil
00156 | 	end
00157 | 	t2.hasVerifiedBadge = player
00158 | 	return createElement(PlayerNameTag2, join(arg1, t2))
00159 | end
00160 | if FFlagPlayerListReduceRerenders then
00161 | 	return (React.memo(PlayerNameTagContainer, createShallowEqualAndTables({ "textFont" })))
00162 | end
00163 | return PlayerNameTagContainer


==================================================
MATCH #19
PATH: CoreGui.RobloxGui.Modules.PlayerList.Components.PresentationCommon.PlayerEntryView
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 25504
MATCHING LINES: 3
==================================================

--- LINES 25-71 ---
00025 | local ControlState = Foundation.Enums.ControlState
00026 | local View = Foundation.View
00027 | local normalizeFontFace = Foundation.Utility.normalizeFontFace
00028 | local useTokens = Foundation.Hooks.useTokens
00029 | local EntryFrameView = PlayerList.Presentation.EntryFrameView
00030 | local StatEntryContainer = require(Parent3.Components.Container.StatEntryContainer)
00031 | local CellExtender = require(Parent2.Presentation.CellExtender)
00032 | local PlayerIcon = require(Parent.PlayerIcon)
00033 | local PlayerNameTag = require(Parent2.Presentation.PlayerNameTag)
00034 | local Constants = PlayerList.Common.Constants
00035 | local GetFFlagGateLeaderboardPlayerDropdownViaGUAC = require(SharedFlags).GetFFlagGateLeaderboardPlayerDropdownViaGUAC
00036 | local FFlagAddNewPlayerListFocusNav = PlayerList.Flags.FFlagAddNewPlayerListFocusNav
00037 | local FFlagAddNewPlayerListMobileFocusNav = PlayerList.Flags.FFlagAddNewPlayerListMobileFocusNav
00038 | local FFlagRemoveNewPlayerListOverlay = PlayerList.Flags.FFlagRemoveNewPlayerListOverlay
00039 | local FFlagEnableMobilePlayerListOnConsole = PlayerList.Flags.FFlagEnableMobilePlayerListOnConsole
00040 | local FFlagPlayerListFixLeaderstatsStacking = require(SharedFlags).FFlagPlayerListFixLeaderstatsStacking
00041 | local FFlagPlayerListUseFocusNavHook = PlayerList.Flags.FFlagPlayerListUseFocusNavHook
00042 | local t = { Transparency = 1, Color = Color3.new(1, 1, 1) }
00043 | local function IconAndName(arg1: {[any]: any})
00044 | 	--[[ line: 120 | upvalues: (ref) React, (ref) PlayerIcon, (ref) PlayerNameTag]]
00045 | 	return React.createElement(React.Fragment, {}, {
00046 | 		Layout = React.createElement("UIListLayout", {
00047 | 			SortOrder = Enum.SortOrder.LayoutOrder,
00048 | 			FillDirection = Enum.FillDirection.Horizontal,
00049 | 			VerticalAlignment = Enum.VerticalAlignment.Center,
00050 | 			Padding = UDim.new(0, arg1.layoutValues.InitalPlayerEntryPadding)
00051 | 		}),
00052 | 		InitalPadding = React.createElement("UIPadding", { PaddingLeft = UDim.new(0, arg1.layoutValues.InitalPlayerEntryPadding) }),
00053 | 		PlayerIcon = React.createElement(PlayerIcon, {
00054 | 			player = arg1.player,
00055 | 			playerIconInfo = arg1.playerIconInfo,
00056 | 			playerRelationship = arg1.playerRelationship,
00057 | 			layoutOrder = 1
00058 | 		}),
00059 | 		PlayerName = React.createElement(PlayerNameTag, {
00060 | 			player = arg1.player,
00061 | 			isTitleEntry = arg1.titlePlayerEntry,
00062 | 			isHovered = arg1.isHovered,
00063 | 			textStyle = arg1.textStyle,
00064 | 			textFont = arg1.playerNameFont,
00065 | 			layoutOrder = 3
00066 | 		})
00067 | 	})
00068 | end
00069 | local memo = React.memo(IconAndName)
00070 | local function PlayerEntryChildren(arg1: {[any]: any})
00071 | 	--[[ line: 175 | upvalues: (ref) React, (ref) memo, (ref) EntryFrameView, (ref) FFlagRemoveNewPlayerListOverlay, (ref) FFlagPlayerListFixLeaderstatsStacking, (ref) SignalsReact, (ref) Signals, (ref) StatEntryContainer, (ref) Cryo, (ref) CellExtender]]


==================================================
MATCH #20
PATH: CoreGui.RobloxGui.Modules.PlayerList.PlayerListController
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 48437
MATCHING LINES: 15
==================================================

--- LINES 26-46 ---
00026 | local ApolloClient = require(CoreGui.RobloxGui.Modules.ApolloClient)
00027 | local ApolloProvider = require(CorePackages.Packages.ApolloClient).ApolloProvider
00028 | local Parent = script.Parent
00029 | local Signals = require(CorePackages.Packages.Signals)
00030 | local InExperienceTopBar = require(CorePackages.Workspace.Packages.InExperienceTopBar)
00031 | local Reducer = require(Parent.Reducers.Reducer)
00032 | local GlobalConfig = require(Parent.GlobalConfig)
00033 | local PlayerListSwitcher = require(Parent.PlayerListSwitcher)
00034 | local MakePlayerInfoRequests = require(Parent.Thunks.MakePlayerInfoRequests)
00035 | local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
00036 | local PlatformLeaderboardsClient = require(CorePackages.Workspace.Packages.PlatformLeaderboardsClient)
00037 | local PlayerIconInfoStore = require(CorePackages.Workspace.Packages.PlayerIconInfoStore)
00038 | local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
00039 | local Constants2 = PlayerList.Common.Constants
00040 | local PlayerRelationshipStore = PlayerList.PlayerRelationshipStore
00041 | local PlayerListPanel = PlayerList.Presentation.PlayerListPanel
00042 | local PlayerContextualMenuView = PlayerList.Presentation.PlayerContextualMenuView
00043 | local LeaderboardScrim = PlayerList.Presentation.LeaderboardScrim
00044 | local SetPlayerListEnabled = require(Parent.Actions.SetPlayerListEnabled)
00045 | local SetPlayerListVisibility = require(Parent.Actions.SetPlayerListVisibility)
00046 | local SetTempHideKey = require(Parent.Actions.SetTempHideKey)

--- LINES 369-389 ---
00369 | 		preferences = { preferredTransparency = PreferredTransparency2 }
00370 | 	}, t3)
00371 | end
00372 | local function createReskinElement(arg1)
00373 | 	--[[ line: 403 | upvalues: (ref) React, (ref) ReskinElement]]
00374 | 	return React.createElement(ReskinElement, arg1)
00375 | end
00376 | function t._setupReskin(arg1)
00377 | 	--[[ line: 408 | upvalues: (ref) CorePackages, (ref) RobloxGui, (ref) Parent, (ref) UserInputService, (ref) isReskinConsoleMobileRoute, (ref) GuiService, (ref) FFlagEnableMobilePlayerListOnConsole, (ref) TenFootInterface, (ref) FFlagPlayerListUseMobileOnSmallDisplay, (ref) Utility, (ref) FFlagLuaSupportMicroGamepadPreferredInput, (ref) FStringPlayerListOverrideType, (ref) PlayerContextualMenuStore, (ref) PlayerListVisibilityStore, (ref) FFlagPlatformLeaderboardPersistStoreOnRemount, (ref) PlatformLeaderboardsClient, (ref) FFlagPlayerListPersistVisibility, (ref) Signals, (ref) Constants2, (ref) UserGameSettings, (ref) LeaderboardScrim, (ref) PlayerListContainer, (ref) LeaderboardStoreInstanceManager, (ref) PlayerListPanel, (ref) PlayerContextualMenuView, (ref) Players, (ref) PlayerRelationshipStore, (ref) MakePlayerInfoRequests, (ref) PlayerIconInfoStore2, (ref) BlockingUtility, (ref) FFlagBadgeVisibilitySettingEnabled, (ref) RobloxReplicatedStorage, (ref) CoreGui, (ref) FFlagPlayerListContrastingTeamText, (ref) React, (ref) ReskinElement, (ref) StarterGui, (ref) FFlagEnableMobilePlayerListOnGamepad, (ref) ContextActionService, (ref) FFlagTopBarSignalizeSetCores, (ref) InExperienceTopBar]]
00378 | 	local React2 = require(CorePackages.Packages.React)
00379 | 	local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
00380 | 	local Constants3 = require(RobloxGui.Modules.TopBar.Constants)
00381 | 	local Foundation2 = require(CorePackages.Packages.Foundation)
00382 | 	local FoundationProvider2 = Foundation2.FoundationProvider
00383 | 	local ColorMode2 = Foundation2.Enums.ColorMode
00384 | 	local Device = Foundation2.Enums.Device
00385 | 	local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
00386 | 	local ContextMenuController = require(Parent.ContextMenuController)
00387 | 	local function translate(arg2, arg3)
00388 | 		--[[ line: 419 | upvalues: (ref) RobloxTranslator]]
00389 | 		local ok, result = pcall(function()

--- LINES 544-586 ---
00544 | 	local function buildReskinElement()
00545 | 		--[[ line: 542 | upvalues: (ref) React2, (ref) FoundationProvider2, (ref) ColorMode2, (ref) Console, (ref) UserGameSettings, (ref) LeaderboardScrim, (ref) IsSmallTouchScreen, (ref) Foundation2, (ref) resolveContainerProps, (ref) PlayerListContainer, (ref) LeaderboardStoreInstanceManager, (ref) Constants3, (ref) IsEnabled3, (ref) PlayerListPanel, (copy) result2, (ref) PlayerContextualMenuView]]
00546 | 		return React2.createElement(FoundationProvider2, {
00547 | 			colorMode = ColorMode2.Dark,
00548 | 			device = Console,
00549 | 			preferences = { preferredTransparency = UserGameSettings.PreferredTransparency }
00550 | 		}, { Scrim = React2.createElement(LeaderboardScrim, { isSmallTouchDevice = IsSmallTouchScreen }), Container = React2.createElement(Foundation2.View, resolveContainerProps(), { ReskinContainer = React2.createElement(PlayerListContainer, { leaderboardStore = LeaderboardStoreInstanceManager.getLeaderboardStoreInstance, TopBarConstants = Constants3, isTenFoot = IsEnabled3 }, { PlayerListPanel = React2.createElement(PlayerListPanel, { isSmallTouchDevice = IsSmallTouchScreen, title = result2 }) }) }), ContextMenu = React2.createElement(PlayerContextualMenuView, { isSmallTouchDevice = IsSmallTouchScreen }) })
00551 | 	end
00552 | 	local function setupPlayerInfoRequests()
00553 | 		--[[ line: 577 | upvalues: (ref) Players, (ref) PlayerRelationshipStore, (ref) MakePlayerInfoRequests, (copy) arg1, (ref) PlayerIconInfoStore2, (ref) PlayerContextualMenuStore, (ref) BlockingUtility, (ref) FFlagBadgeVisibilitySettingEnabled, (ref) RobloxReplicatedStorage]]
00554 | 		local t2 = { getState = function()
00555 | 				--[[ line: 579 | upvalues: (ref) Players]]
00556 | 				return { players = Players:GetPlayers() }
00557 | 			end, dispatch = function(_, arg2)
00558 | 				--[[ line: 582 | upvalues: (ref) PlayerRelationshipStore]]
00559 | 				if type(arg2) == "table" then
00560 | 					if arg2.type == "SetPlayerIsBlocked" and arg2.userId then
00561 | 						PlayerRelationshipStore.patchPlayerRelationship(arg2.userId, { isBlocked = arg2.isBlocked })
00562 | 					elseif arg2.type == "SetPlayerFriendStatus" and arg2.userId then
00563 | 						PlayerRelationshipStore.patchPlayerRelationship(arg2.userId, { friendStatus = arg2.friendStatus })
00564 | 					end
00565 | 				else
00566 | 					return
00567 | 				end
00568 | 			end }
00569 | 		local function request(arg2)
00570 | 			--[[ line: 597 | upvalues: (ref) MakePlayerInfoRequests, (copy) t2]]
00571 | 			MakePlayerInfoRequests(arg2)(t2)
00572 | 		end
00573 | 		for _, Player in ipairs(Players:GetPlayers()) do
00574 | 			MakePlayerInfoRequests(Player)(t2)
00575 | 		end
00576 | 		arg1._reskinPlayerAddedConn = Players.PlayerAdded:Connect(request)
00577 | 		arg1._reskinPlayerRemovingConn = Players.PlayerRemoving:Connect(function(arg2)
00578 | 			--[[ line: 604 | upvalues: (ref) PlayerIconInfoStore2, (ref) PlayerRelationshipStore]]
00579 | 			PlayerIconInfoStore2.removePlayer(arg2.UserId)
00580 | 			PlayerRelationshipStore.removePlayer(arg2.UserId)
00581 | 		end)
00582 | 		local function refreshOpenMenuForPlayer(arg2, arg3)
00583 | 			--[[ line: 608 | upvalues: (ref) PlayerContextualMenuStore]]
00584 | 			local MenuData = PlayerContextualMenuStore.getMenuData(false)
00585 | 			if MenuData ~= nil and MenuData.player == arg2 then
00586 | 				PlayerContextualMenuStore.openContextMenu(arg2, MenuData.anchorPosition, arg3)

--- LINES 598-630 ---
00598 | 			PlayerRelationshipStore.patchPlayerRelationship(arg2.UserId, { friendStatus = arg3 })
00599 | 			local MenuData = PlayerContextualMenuStore.getMenuData(false)
00600 | 			if MenuData ~= nil and MenuData.player == arg2 then
00601 | 				PlayerContextualMenuStore.openContextMenu(arg2, MenuData.anchorPosition, arg3)
00602 | 			end
00603 | 		end)
00604 | 		if FFlagBadgeVisibilitySettingEnabled then
00605 | 			task.spawn(function()
00606 | 				--[[ line: 629 | upvalues: (ref) RobloxReplicatedStorage, (copy) arg1, (ref) Players, (ref) MakePlayerInfoRequests, (copy) t2]]
00607 | 				arg1._reskinProfileSettingsConn = RobloxReplicatedStorage:WaitForChild("SendPlayerProfileSettings", 1 / 0).OnClientEvent:Connect(function(arg2)
00608 | 					--[[ line: 632 | upvalues: (ref) Players, (ref) MakePlayerInfoRequests, (copy) t2]]
00609 | 					local Players2 = Players
00610 | 					local PlayerByUserId = Players2:GetPlayerByUserId((tonumber(arg2)))
00611 | 					if PlayerByUserId then
00612 | 						MakePlayerInfoRequests(PlayerByUserId)(t2)
00613 | 					end
00614 | 				end)
00615 | 			end)
00616 | 		end
00617 | 	end
00618 | 	local function teardownPlayerInfoRequests()
00619 | 		--[[ line: 642 | upvalues: (copy) arg1, (ref) PlayerRelationshipStore]]
00620 | 		if arg1._reskinPlayerAddedConn then
00621 | 			arg1._reskinPlayerAddedConn:Disconnect()
00622 | 			arg1._reskinPlayerAddedConn = nil
00623 | 		end
00624 | 		if arg1._reskinPlayerRemovingConn then
00625 | 			arg1._reskinPlayerRemovingConn:Disconnect()
00626 | 			arg1._reskinPlayerRemovingConn = nil
00627 | 		end
00628 | 		if arg1._reskinBlockedStatusConn then
00629 | 			arg1._reskinBlockedStatusConn:Disconnect()
00630 | 			arg1._reskinBlockedStatusConn = nil

--- LINES 636-656 ---
00636 | 		if arg1._reskinProfileSettingsConn then
00637 | 			arg1._reskinProfileSettingsConn:Disconnect()
00638 | 			arg1._reskinProfileSettingsConn = nil
00639 | 		end
00640 | 		PlayerRelationshipStore.cleanUp()
00641 | 	end
00642 | 	local IsEnabled4 = IsEnabled
00643 | 	local function mountReskin()
00644 | 		--[[ line: 666 | upvalues: (ref) PlayerListVisibilityStore, (ref) FFlagPlayerListPersistVisibility, (ref) IsSmallTouchScreen, (ref) IsEnabled4, (ref) CoreGui, (ref) ReactRoblox, (ref) FFlagPlayerListContrastingTeamText, (ref) Console, (copy) result2, (ref) Constants3, (ref) resolveContainerProps, (ref) React, (ref) ReskinElement, (ref) buildReskinElement, (copy) arg1, (ref) v1, (ref) computeMobilePosition, (ref) setupPlayerInfoRequests]]
00645 | 		PlayerListVisibilityStore.setShouldPersistVisibility(FFlagPlayerListPersistVisibility and not (IsSmallTouchScreen or IsEnabled4))
00646 | 		local ScreenGui = Instance.new("ScreenGui")
00647 | 		ScreenGui.Name = "PlayerListReskin"
00648 | 		ScreenGui.AutoLocalize = false
00649 | 		ScreenGui.IgnoreGuiInset = true
00650 | 		ScreenGui.DisplayOrder = _G.__TESTEZ_RUNNING_TEST__ == true and -1 or 1
00651 | 		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
00652 | 		ScreenGui.Parent = CoreGui
00653 | 		local Root = ReactRoblox.createRoot(ScreenGui)
00654 | 		local Element
00655 | 		if FFlagPlayerListContrastingTeamText then
00656 | 			local t2 = {

--- LINES 688-713 ---
00688 | 			local t2 = {}
00689 | 			arg1._reskinCameraConn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
00690 | 				--[[ line: 705 | upvalues: (copy) connectViewport, (ref) t2]]
00691 | 				if t2[0] then return end
00692 | 				connectViewport(workspace.CurrentCamera)
00693 | 			end)
00694 | 			connectViewport(workspace.CurrentCamera)
00695 | 		end
00696 | 		setupPlayerInfoRequests()
00697 | 	end
00698 | 	local function unmountReskin()
00699 | 		--[[ line: 713 | upvalues: (ref) PlayerListVisibilityStore, (ref) teardownPlayerInfoRequests, (copy) arg1]]
00700 | 		PlayerListVisibilityStore.setShouldPersistVisibility(false)
00701 | 		teardownPlayerInfoRequests()
00702 | 		if arg1._reskinCameraConn then
00703 | 			arg1._reskinCameraConn:Disconnect()
00704 | 			arg1._reskinCameraConn = nil
00705 | 		end
00706 | 		if arg1._reskinViewportConn then
00707 | 			arg1._reskinViewportConn:Disconnect()
00708 | 			arg1._reskinViewportConn = nil
00709 | 		end
00710 | 		if arg1._reskinRoot then
00711 | 			arg1._reskinRoot:unmount()
00712 | 			arg1._reskinRoot = nil
00713 | 		end


==================================================
MATCH #21
PATH: CoreGui.RobloxGui.Modules.PlayerList.Thunks.MakePlayerInfoRequests
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 9800
MATCHING LINES: 2
==================================================

--- LINES 132-152 ---
00132 | 	end
00133 | end
00134 | local function getPlayerFriendStatus(arg1, arg2)
00135 | 	--[[ line: 189 | upvalues: (ref) Players, (ref) dispatchIfPlayerExists, (ref) SetPlayerFriendStatus]]
00136 | 	if arg2 ~= Players.LocalPlayer and (arg2.Parent == Players and Players.LocalPlayer.Parent == Players) then
00137 | 		dispatchIfPlayerExists(arg1, arg2, SetPlayerFriendStatus(arg2, Players.LocalPlayer:GetFriendStatus(arg2)))
00138 | 	end
00139 | end
00140 | local function MakePlayerInfoRequests(arg1)
00141 | 	--[[ line: 199 | upvalues: (ref) FFlagReplacePlayerIconRoduxWithSignal, (ref) FFlagInExperienceUserProfileSettingsEnabled, (ref) PlayerPermissionsModule, (ref) PlayerIconInfoStore, (ref) getGroupsPermissionsInfo, (ref) getGameCreator, (ref) getPlayerAvatarIcon, (ref) getPlayerIsBlocked, (ref) getPlayerFriendStatus]]
00142 | 	return function(arg2)
00143 | 		--[[ line: 200 | upvalues: (ref) FFlagReplacePlayerIconRoduxWithSignal, (copy) arg1, (ref) FFlagInExperienceUserProfileSettingsEnabled, (ref) PlayerPermissionsModule, (ref) PlayerIconInfoStore, (ref) getGroupsPermissionsInfo, (ref) getGameCreator, (ref) getPlayerAvatarIcon, (ref) getPlayerIsBlocked, (ref) getPlayerFriendStatus]]
00144 | 		if FFlagReplacePlayerIconRoduxWithSignal then
00145 | 			coroutine.wrap(function()
00146 | 				--[[ line: 202 | upvalues: (copy) arg1, (ref) FFlagInExperienceUserProfileSettingsEnabled, (ref) PlayerPermissionsModule, (ref) PlayerIconInfoStore, (ref) getGroupsPermissionsInfo, (copy) arg2, (ref) getGameCreator, (ref) getPlayerAvatarIcon]]
00147 | 				local arg3 = arg1
00148 | 				if FFlagInExperienceUserProfileSettingsEnabled and PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(arg3) and true or false then
00149 | 					PlayerIconInfoStore.setPlayerIconInfo(arg1.UserId, { isPlaceOwner = false, avatarIcon = nil, specialGroupIcon = nil })
00150 | 				else
00151 | 					coroutine.wrap(getGroupsPermissionsInfo)(arg2, arg1)
00152 | 					coroutine.wrap(getGameCreator)(arg2, arg1)

--- LINES 157-165 ---
00157 | 			coroutine.wrap(getGroupsPermissionsInfo)(arg2, arg1)
00158 | 			coroutine.wrap(getGameCreator)(arg2, arg1)
00159 | 			coroutine.wrap(getPlayerAvatarIcon)(arg2, arg1)
00160 | 		end
00161 | 		coroutine.wrap(getPlayerIsBlocked)(arg2, arg1)
00162 | 		coroutine.wrap(getPlayerFriendStatus)(arg2, arg1)
00163 | 	end
00164 | end
00165 | return MakePlayerInfoRequests


==================================================
MATCH #22
PATH: CoreGui.RobloxGui.Modules.PlayerPermissionsModule
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 14091
MATCHING LINES: 1
==================================================

--- LINES 102-122 ---
00102 | 	end
00103 | 	if FFlagInExperienceUserProfileSettingsEnabled then
00104 | 		for _2, pendingProfileSetting in pairs(arg1.pendingProfileSettings) do
00105 | 			coroutine.resume(pendingProfileSetting)
00106 | 		end
00107 | 	end
00108 | end
00109 | local t3 = {}
00110 | local function getPlayerInfo(arg1: userdata)
00111 | 	--[[ line: 118 | upvalues: (ref) t3, (ref) t2]]
00112 | 	local value = t3[arg1]
00113 | 	if not value and arg1.Parent ~= nil then
00114 | 		value = t2.new(arg1)
00115 | 		t3[arg1] = value
00116 | 	end
00117 | 	return value
00118 | end
00119 | spawn(function()
00120 | 	--[[ line: 127 | upvalues: (ref) Players, (ref) t3, (ref) t2]]
00121 | 	game:GetService("RobloxReplicatedStorage"):WaitForChild("NewPlayerGroupDetails", 1 / 0).OnClientEvent:Connect(function(...)
00122 | 		--[[ line: 131 | upvalues: (ref) Players, (ref) t3, (ref) t2]]


==================================================
MATCH #23
PATH: CoreGui.RobloxGui.Modules.Server.ClientChat.ChannelsBar
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 12639
MATCHING LINES: 1
==================================================

--- LINES 170-190 ---
00170 | 		error("Channel tab '" .. arg2 .. "'already exists!")
00171 | 	end
00172 | 	local channelsTab = ChannelsTab.new(arg2)
00173 | 	channelsTab.GuiObject.Parent = arg1.GuiObjects.ScrollerFrame
00174 | 	arg1.ChannelTabs[arg2:lower()] = channelsTab
00175 | 	arg1.NumTabs = arg1.NumTabs + 1
00176 | 	arg1:OrganizeChannelTabs()
00177 | 	if ChatSettings.RightClickToLeaveChannelEnabled then
00178 | 		channelsTab.NameTag.MouseButton2Click:connect(function()
00179 | 			--[[ line: 217 | upvalues: (copy) arg1, (copy) channelsTab]]
00180 | 			arg1.LeaveConfirmationNotice.Text = string.format("Leave channel %s?", channelsTab.ChannelName)
00181 | 			arg1.LeaveConfirmationFrame.LeaveTarget.Value = channelsTab.ChannelName
00182 | 			arg1.LeaveConfirmationFrame:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.2, true)
00183 | 		end)
00184 | 	end
00185 | 	return channelsTab
00186 | end
00187 | function t2.RemoveChannelTab(arg1, arg2)
00188 | 	--[[ line: 227 | upvalues: none]]
00189 | 	if not arg1:GetChannelTab(arg2) then
00190 | 		error("Channel tab '" .. arg2 .. "'does not exist!")


==================================================
MATCH #24
PATH: CoreGui.RobloxGui.Modules.Server.ClientChat.ChannelsTab
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 10587
MATCHING LINES: 15
==================================================

--- LINES 129-156 ---
00129 | function t2.SetActive(arg1, arg2)
00130 | 	--[[ line: 168 | upvalues: none]]
00131 | 	arg1.Active = arg2
00132 | 	arg1.UnselectedFrame.Visible = not arg2
00133 | 	arg1.SelectedFrame.Visible = arg2
00134 | 	if arg2 then
00135 | 		arg1.UnreadMessageCount = 0
00136 | 		arg1.NewMessageIcon.Visible = false
00137 | 		arg1.NameTag.Font = Enum.Font.SourceSansBold
00138 | 	else
00139 | 		arg1.NameTag.Font = Enum.Font.SourceSans
00140 | 	end
00141 | end
00142 | function t2.SetTextSize(arg1, arg2)
00143 | 	--[[ line: 184 | upvalues: none]]
00144 | 	arg1.NameTag.TextSize = arg2
00145 | end
00146 | function t2.FadeOutBackground(arg1, arg2)
00147 | 	--[[ line: 188 | upvalues: (ref) CurveUtil]]
00148 | 	arg1.AnimParams.Background_TargetTransparency = 1
00149 | 	arg1.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(arg2)
00150 | end
00151 | function t2.FadeInBackground(arg1, arg2)
00152 | 	--[[ line: 193 | upvalues: (ref) CurveUtil]]
00153 | 	arg1.AnimParams.Background_TargetTransparency = 0.6
00154 | 	arg1.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(arg2)
00155 | end
00156 | function t2.FadeOutText(arg1, arg2)

--- LINES 168-196 ---
00168 | 	arg1.AnimParams.TextStroke_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(arg2)
00169 | end
00170 | function t2.AnimGuiObjects(arg1)
00171 | 	--[[ line: 212 | upvalues: none]]
00172 | 	arg1.UnselectedFrame.BackgroundTransparency = arg1.AnimParams.Background_CurrentTransparency
00173 | 	arg1.SelectedFrame.BackgroundImage.BackgroundTransparency = arg1.AnimParams.Background_CurrentTransparency
00174 | 	arg1.SelectedFrame.BlueBarLeft.ImageTransparency = arg1.AnimParams.Background_CurrentTransparency
00175 | 	arg1.SelectedFrame.BlueBarRight.ImageTransparency = arg1.AnimParams.Background_CurrentTransparency
00176 | 	arg1.NameTagNonSelect.TextTransparency = arg1.AnimParams.Background_CurrentTransparency
00177 | 	arg1.NameTagNonSelect.TextStrokeTransparency = arg1.AnimParams.Background_CurrentTransparency
00178 | 	arg1.NameTag.TextTransparency = arg1.AnimParams.Text_CurrentTransparency
00179 | 	arg1.NewMessageIcon.ImageTransparency = arg1.AnimParams.Text_CurrentTransparency
00180 | 	arg1.WhiteTextNewMessageNotification.TextTransparency = arg1.AnimParams.Text_CurrentTransparency
00181 | 	arg1.NameTagSelect.TextTransparency = arg1.AnimParams.Text_CurrentTransparency
00182 | 	arg1.NameTag.TextStrokeTransparency = arg1.AnimParams.TextStroke_CurrentTransparency
00183 | 	arg1.WhiteTextNewMessageNotification.TextStrokeTransparency = arg1.AnimParams.TextStroke_CurrentTransparency
00184 | 	arg1.NameTagSelect.TextStrokeTransparency = arg1.AnimParams.TextStroke_CurrentTransparency
00185 | end
00186 | function t2.InitializeAnimParams(arg1)
00187 | 	--[[ line: 230 | upvalues: (ref) CurveUtil]]
00188 | 	arg1.AnimParams.Text_TargetTransparency = 0
00189 | 	arg1.AnimParams.Text_CurrentTransparency = 0
00190 | 	arg1.AnimParams.Text_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(0)
00191 | 	arg1.AnimParams.TextStroke_TargetTransparency = 0.75
00192 | 	arg1.AnimParams.TextStroke_CurrentTransparency = 0.75
00193 | 	arg1.AnimParams.TextStroke_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(0)
00194 | 	arg1.AnimParams.Background_TargetTransparency = 0.6
00195 | 	arg1.AnimParams.Background_CurrentTransparency = 0.6
00196 | 	arg1.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(0)

--- LINES 208-242 ---
00208 | 	AnimParams3.TextStroke_CurrentTransparency = CurveUtil4:Expt(arg1.AnimParams.TextStroke_CurrentTransparency, arg1.AnimParams.TextStroke_TargetTransparency, arg1.AnimParams.TextStroke_NormalizedExptValue, arg2)
00209 | 	arg1:AnimGuiObjects()
00210 | end
00211 | function t.new(arg1)
00212 | 	--[[ line: 270 | upvalues: (ref) t2, (ref) CreateGuiObjects, (ref) ChatSettings]]
00213 | 	local object = setmetatable({}, t2)
00214 | 	local GuiObjects, v1, v2, v3, v4, v5, v6 = CreateGuiObjects()
00215 | 	object.GuiObject = GuiObjects
00216 | 	object.NameTag = v1
00217 | 	object.NameTagNonSelect = v2
00218 | 	object.NameTagSelect = v3
00219 | 	object.NewMessageIcon = v4
00220 | 	object.UnselectedFrame = v5
00221 | 	object.SelectedFrame = v6
00222 | 	object.BlueBarLeft = v6.BlueBarLeft
00223 | 	object.BlueBarRight = v6.BlueBarRight
00224 | 	object.BackgroundImage = v6.BackgroundImage
00225 | 	object.WhiteTextNewMessageNotification = object.NewMessageIcon.TextLabel
00226 | 	object.ChannelName = arg1
00227 | 	object.UnreadMessageCount = 0
00228 | 	object.Active = false
00229 | 	object.GuiObject.Name = "Frame_" .. object.ChannelName
00230 | 	if string.len(arg1) > ChatSettings.MaxChannelNameLength then
00231 | 		arg1 = string.sub(arg1, 1, ChatSettings.MaxChannelNameLength - 3) .. "..."
00232 | 	end
00233 | 	object.NameTag.Text = ""
00234 | 	object.NameTagNonSelect.Text = arg1
00235 | 	object.NameTagSelect.Text = arg1
00236 | 	object.AnimParams = {}
00237 | 	object:InitializeAnimParams()
00238 | 	object:AnimGuiObjects()
00239 | 	object:SetActive(false)
00240 | 	return object
00241 | end
00242 | return t


==================================================
MATCH #25
PATH: CoreGui.RobloxGui.Modules.Server.ClientChat.ChatWindow
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 21744
MATCHING LINES: 1
==================================================

--- LINES 417-437 ---
00417 | end
00418 | function t2.AddChannel(arg1, arg2)
00419 | 	--[[ line: 439 | upvalues: (ref) ChatChannel]]
00420 | 	if not arg1:GetChannel(arg2) then
00421 | 		local chatChannel = ChatChannel.new(arg2, arg1.MessageLogDisplay)
00422 | 		arg1.Channels[arg2:lower()] = chatChannel
00423 | 		chatChannel:SetActive(false)
00424 | 		local AddChannelTab = arg1.ChannelsBar:AddChannelTab(arg2)
00425 | 		AddChannelTab.NameTag.MouseButton1Click:connect(function()
00426 | 			--[[ line: 451 | upvalues: (copy) arg1, (copy) arg2]]
00427 | 			arg1:SwitchCurrentChannel(arg2)
00428 | 		end)
00429 | 		chatChannel:RegisterChannelTab(AddChannelTab)
00430 | 		return chatChannel
00431 | 	end
00432 | 	error("Channel '" .. arg2 .. "' already exists!")
00433 | end
00434 | function t2.GetFirstChannel(arg1)
00435 | 	--[[ line: 460 | upvalues: none]]
00436 | 	for _, Channel in pairs(arg1.Channels) do
00437 | 		return Channel


==================================================
MATCH #26
PATH: CoreGui.RobloxGui.Modules.Settings.Pages.GameSettings
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 255706
MATCHING LINES: 4
==================================================

--- LINES 3278-3298 ---
03278 | 		end
03279 | 	end
03280 | 	local function createUiToggleOptions()
03281 | 		--[[ line: 3304 | upvalues: (ref) DefineFastFlag18, (ref) DefineFastFlag17, (ref) RobloxTranslator, (ref) NewPage, (ref) Utility, (ref) SETTINGS_MENU_LAYOUT_ORDER, (ref) GuiService, (ref) LocalPlayer]]
03282 | 		if DefineFastFlag18 or DefineFastFlag17 then
03283 | 			local t10 = {
03284 | 				{ label = "Custom", type = Enum.GuiType.Custom, layoutOrderKey = "UiToggleRowCustom" },
03285 | 				{ label = "CustomBillboards", type = Enum.GuiType.CustomBillboards, layoutOrderKey = "UiToggleRowBillboards" },
03286 | 				{ label = "PlayerNameplates", type = Enum.GuiType.PlayerNameplates, layoutOrderKey = "UiToggleRowNameplates" }
03287 | 			}
03288 | 			local FormatByKey6 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
03289 | 			local FormatByKey7 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")
03290 | 			NewPage.uiToggleSelectors = {}
03291 | 			for _2, v4 in t10 do
03292 | 				local RobloxTranslator2 = RobloxTranslator
03293 | 				local FormatByKey8 = RobloxTranslator2:FormatByKey("Feature.SettingsHub.GameSettings.GuiVisibility.ShowGuiType", { GuiType = v4.label })
03294 | 				local AddNewRow, v5, v6 = Utility:AddNewRow(NewPage, FormatByKey8, "Selector", { FormatByKey6, FormatByKey7 }, 1)
03295 | 				local SETTINGS_MENU_LAYOUT_ORDER2 = SETTINGS_MENU_LAYOUT_ORDER
03296 | 				AddNewRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER2[v4.layoutOrderKey]
03297 | 				v6.IndexChanged:Connect(function(arg1)
03298 | 					--[[ line: 3332 | upvalues: (ref) GuiService, (copy) v4]]

--- LINES 3328-3356 ---
03328 | 				else
03329 | 					warn("Freecam not present")
03330 | 				end
03331 | 			end)
03332 | 		else
03333 | 			local NewPage2 = NewPage
03334 | 			local NewPage3 = NewPage
03335 | 			local NewPage4 = NewPage
03336 | 			local AddNewRow, v4, v5 = Utility:AddNewRow(NewPage, "BillboardGui Visibility", "Selector", { "All visible", "Hide nameplates/bubble chat" }, 1)
03337 | 			NewPage2.uiToggleRow = AddNewRow
03338 | 			NewPage3.uiToggleFrame = v4
03339 | 			NewPage4.uiToggleSelector = v5
03340 | 			NewPage.uiToggleRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UiToggleRow
03341 | 			NewPage.uiToggleSelector.IndexChanged:connect(function(_2)
03342 | 				--[[ line: 3373 | upvalues: (ref) GuiService]]
03343 | 				local GuiService2 = GuiService
03344 | 				GuiService2:ToggleGuiIsVisibleIfAllowed(Enum.GuiType.PlayerNameplates)
03345 | 			end)
03346 | 		end
03347 | 	end
03348 | 	local function updateUiToggleSelection()
03349 | 		--[[ line: 3379 | upvalues: (ref) DefineFastFlag18, (ref) DefineFastFlag17, (ref) NewPage, (ref) GuiService, (ref) LocalPlayer]]
03350 | 		if DefineFastFlag18 or DefineFastFlag17 then
03351 | 			if NewPage.uiToggleSelectors then
03352 | 				for _2, v4 in NewPage.uiToggleSelectors do
03353 | 					local GuiService2 = GuiService
03354 | 					local num = GuiService2:GetGuiIsVisible(v4.type) and 1 or 2
03355 | 					if num ~= v4.selector:GetSelectedIndex() then
03356 | 						v4.selector:SetSelectionIndex(num)

--- LINES 3361-3381 ---
03361 | 					local num = Child:GetAttribute("FreecamEnabled") and 2 or 1
03362 | 					NewPage.freecamSelector:SetSelectionIndex(num)
03363 | 				end
03364 | 			else
03365 | 				return
03366 | 			end
03367 | 		elseif NewPage.uiToggleSelector then
03368 | 			local GuiService2 = GuiService
03369 | 			local num = GuiService2:GetGuiIsVisible(Enum.GuiType.PlayerNameplates) and 1 or 2
03370 | 			if num ~= NewPage.uiToggleSelector:GetSelectedIndex() then
03371 | 				NewPage.uiToggleSelector:SetSelectionIndex(num)
03372 | 			end
03373 | 		else
03374 | 			return
03375 | 		end
03376 | 	end
03377 | 	local function isValidDeviceList(arg1, arg2, arg3)
03378 | 		--[[ line: 3421 | upvalues: none]]
03379 | 		return arg1 and (arg2 and (arg3 and (#arg1 > 0 and (arg3 > 0 and arg3 <= #arg1) and #arg1 == #arg2)))
03380 | 	end
03381 | 	local function SwitchOutputDevice(arg1, arg2)


==================================================
MATCH #27
PATH: CoreGui.RobloxGui.Modules.Settings.Resources.GameSettingsConstants
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 5893
MATCHING LINES: 1
==================================================

--- LINES 172-189 ---
00172 | 	result17 = NextOrder()
00173 | else
00174 | 	result17 = nil
00175 | end
00176 | t.BadgeVisibilityFrame = result17
00177 | t.UiToggleRow = NextOrder()
00178 | t.UiToggleRowCustom = NextOrder()
00179 | t.UiToggleRowBillboards = NextOrder()
00180 | t.UiToggleRowNameplates = NextOrder()
00181 | t.FreecamToggleRow = NextOrder()
00182 | t.InformationFrame = NextOrder()
00183 | if FFlagUIScaleEngineOptions then
00184 | 	local PreferredTransparencyFrame = t.PreferredTransparencyFrame
00185 | 	local PreferredTextSizeFrame = t.PreferredTextSizeFrame
00186 | 	t.PreferredTextSizeFrame = PreferredTransparencyFrame
00187 | 	t.PreferredTransparencyFrame = PreferredTextSizeFrame
00188 | end
00189 | return { SETTINGS_MENU_LAYOUT_ORDER = t }


==================================================
MATCH #28
PATH: CoreGui.RobloxGui.Modules.TrustAndSafety.Components.ReportDialog
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 17149
MATCHING LINES: 2
==================================================

--- LINES 116-136 ---
00116 | 	if not isShowUKOSAIllegalContentReportingLink() then return nil end
00117 | 	return Roact.createElement("Frame", {
00118 | 		BackgroundTransparency = 1,
00119 | 		Size = UDim2.new(1, 0, 0, 40),
00120 | 		Position = UDim2.new(0, 0, 1, -45),
00121 | 		LayoutOrder = 99
00122 | 	}, { OSALink = Roact.createElement(OSAReportLink) })
00123 | end
00124 | function ReportDialog.renderPlayerInfo(arg1)
00125 | 	--[[ line: 176 | upvalues: (ref) Constants, (ref) withStyle, (ref) Cryo, (ref) t3, (ref) Roact, (ref) Provider, (ref) PlayerCell, (ref) isPlayerVerified, (ref) fn, (ref) default, (ref) Constants2]]
00126 | 	local flag = arg1.props.reportCategory == Constants.Category.Voice
00127 | 	return withStyle(function(arg2)
00128 | 		--[[ line: 179 | upvalues: (ref) Cryo, (ref) t3, (ref) flag, (copy) arg1, (ref) Roact, (ref) Provider, (ref) PlayerCell, (ref) isPlayerVerified, (ref) fn, (ref) default, (ref) Constants2]]
00129 | 		local join = Cryo.Dictionary.join(arg2.Theme, t3)
00130 | 		local join2 = Cryo.Dictionary.join(arg2, { Theme = join })
00131 | 		local num = 0
00132 | 		if flag and arg1.props.isReportDialogOpen then
00133 | 			num = num + 1
00134 | 		end
00135 | 		local createElement = Roact.createElement
00136 | 		local Provider2 = Provider

--- LINES 223-243 ---
00223 | end
00224 | function ReportDialog.renderPlayerContents(arg1)
00225 | 	--[[ line: 275 | upvalues: (ref) withLocalization, (ref) isShowUKOSAIllegalContentReportingLink, (ref) Roact, (ref) TextEntryField]]
00226 | 	return withLocalization({ placeHolderText = "CoreScripts.InGameMenu.Report.AbuseDetailsPlaceHolder" })(function(arg2)
00227 | 		--[[ line: 278 | upvalues: (ref) isShowUKOSAIllegalContentReportingLink, (ref) Roact, (copy) arg1, (ref) TextEntryField]]
00228 | 		local num = isShowUKOSAIllegalContentReportingLink() and 118 or 132
00229 | 		local num2 = isShowUKOSAIllegalContentReportingLink() and -150 or -132
00230 | 		return Roact.createFragment({
00231 | 			PlayerInfo = arg1:renderPlayerInfo(),
00232 | 			DropDownMenu = arg1:renderDropDownMenu(),
00233 | 			TextField = Roact.createElement(TextEntryField, {
00234 | 				enabled = arg1.props.isReportDialogOpen,
00235 | 				text = arg1.state.descriptionText,
00236 | 				textChanged = arg1.onTextChanged,
00237 | 				maxTextLength = 160,
00238 | 				autoFocusOnEnabled = false,
00239 | 				PlaceholderText = arg2.placeHolderText,
00240 | 				Position = UDim2.fromOffset(0, num),
00241 | 				Size = UDim2.new(1, 0, 1, num2)
00242 | 			}),
00243 | 			OSALinkFrame = arg1:renderUKOSALink()


==================================================
MATCH #29
PATH: ReplicatedStorage.Info.Gamemodes.Default
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 4464
MATCHING LINES: 5
==================================================

--- LINES 8-28 ---
00008 | 		Icon = 17497613886
00009 | 	},
00010 | 	TeamSettings = {
00011 | 		ShowDeadPlayers = true,
00012 | 		DefaultTeam = "PlayerTeam",
00013 | 		DefaultTeamAfterIntermission = "PlayerTeam",
00014 | 		CanSwitchTeams = false,
00015 | 		CanSwitchTeamsAfterIntermission = false,
00016 | 		GlobalNametags = false,
00017 | 		NewTeamAfterDeath = nil
00018 | 	},
00019 | 	Teams = {
00020 | 		PlayerTeam = {
00021 | 			TeamSettings = {
00022 | 				Name = "Players",
00023 | 				Color = Color3.fromRGB(173, 149, 109),
00024 | 				Cap = nil,
00025 | 				Joinable = false,
00026 | 				QueueForJoin = false,
00027 | 				FriendlyFire = true,
00028 | 				VisibleInLeaderboard = true

--- LINES 64-86 ---
00064 | 					Loadout = {},
00065 | 					Equipped = "Weaponless",
00066 | 					PlayerLoadoutEnabled = true,
00067 | 					DropTools = false
00068 | 				},
00069 | 				CosmeticTraits = {
00070 | 					Cosmetics = {},
00071 | 					PlayerCosmeticsEnabled = true,
00072 | 					NametagsEnabled = true
00073 | 				},
00074 | 				NametagTraits = { Enabled = true },
00075 | 				InteractionTraits = { CanUseVehicles = true, CanBuild = true, CanEmote = true },
00076 | 				ReviveTraits = { Downable = true, RevivePeriod = 60, ReviveTime = 1.4 },
00077 | 				HealthTraits = { Health = 100 }
00078 | 			},
00079 | 			RespawnSettings = {
00080 | 				RandomSpawn = true,
00081 | 				Lives = 1,
00082 | 				Revives = 2,
00083 | 				SpawnForcefieldLength = 4
00084 | 			},
00085 | 			Subteams = {},
00086 | 			RoundStartSettings = { Desc = "SURVIVE FOR 3 MINUTES", Color = Color3.fromRGB(255, 149, 149) }

--- LINES 112-134 ---
00112 | 					Loadout = {},
00113 | 					Equipped = "Weaponless",
00114 | 					PlayerLoadoutEnabled = true,
00115 | 					DropTools = false
00116 | 				},
00117 | 				CosmeticTraits = {
00118 | 					Cosmetics = {},
00119 | 					PlayerCosmeticsEnabled = true,
00120 | 					NametagsEnabled = true
00121 | 				},
00122 | 				NametagTraits = { Enabled = true },
00123 | 				InteractionTraits = { CanUseVehicles = true, CanBuild = true, CanEmote = true },
00124 | 				ReviveTraits = { Downable = true, RevivePeriod = 60, ReviveTime = 1.4 }
00125 | 			},
00126 | 			RespawnSettings = { RandomSpawn = false, Lives = 1, Revives = 2 },
00127 | 			Subteams = {},
00128 | 			RoundStartSettings = { Desc = "KILL ALL PLAYERS", Color = Color3.fromRGB(255, 149, 149) }
00129 | 		}
00130 | 	},
00131 | 	IntermissionSettings = { Period = 30, WaitsFor = "Players", TotalEntitiesRequired = 1 },
00132 | 	RoundSettings = {
00133 | 		Length = 180,
00134 | 		TimerReversed = false,


==================================================
MATCH #30
PATH: ReplicatedStorage.Info.Gamemodes.None
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2803
MATCHING LINES: 3
==================================================

--- LINES 8-28 ---
00008 | 		Icon = 17497613886
00009 | 	},
00010 | 	TeamSettings = {
00011 | 		ShowDeadPlayers = true,
00012 | 		DefaultTeam = "PlayerTeam",
00013 | 		DefaultTeamAfterIntermission = "PlayerTeam",
00014 | 		CanSwitchTeams = false,
00015 | 		CanSwitchTeamsAfterIntermission = false,
00016 | 		GlobalNametags = false,
00017 | 		NewTeamAfterDeath = nil
00018 | 	},
00019 | 	Teams = {
00020 | 		PlayerTeam = {
00021 | 			TeamSettings = {
00022 | 				Name = "Players",
00023 | 				Color = Color3.fromRGB(173, 149, 109),
00024 | 				Cap = nil,
00025 | 				Joinable = false,
00026 | 				QueueForJoin = false,
00027 | 				FriendlyFire = true,
00028 | 				VisibleInLeaderboard = true

--- LINES 64-86 ---
00064 | 					Loadout = {},
00065 | 					Equipped = "Weaponless",
00066 | 					PlayerLoadoutEnabled = true,
00067 | 					DropTools = false
00068 | 				},
00069 | 				CosmeticTraits = {
00070 | 					Cosmetics = {},
00071 | 					PlayerCosmeticsEnabled = true,
00072 | 					NametagsEnabled = true
00073 | 				},
00074 | 				NametagTraits = { Enabled = true },
00075 | 				InteractionTraits = { CanUseVehicles = true, CanBuild = true, CanEmote = true },
00076 | 				ReviveTraits = { Downable = true, RevivePeriod = 60, ReviveTime = 1.4 },
00077 | 				HealthTraits = { Health = 100 }
00078 | 			},
00079 | 			RespawnSettings = {
00080 | 				RandomSpawn = true,
00081 | 				Lives = 1,
00082 | 				Revives = 2,
00083 | 				SpawnForcefieldLength = 4
00084 | 			},
00085 | 			Subteams = {},
00086 | 			RoundStartSettings = { Desc = "", Color = Color3.fromRGB(255, 149, 149) }


==================================================
MATCH #31
PATH: ReplicatedStorage.Info.Gamemodes.SocialSpace
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2874
MATCHING LINES: 3
==================================================

--- LINES 8-28 ---
00008 | 		Icon = 17497613886
00009 | 	},
00010 | 	TeamSettings = {
00011 | 		ShowDeadPlayers = true,
00012 | 		DefaultTeam = "PlayerTeam",
00013 | 		DefaultTeamAfterIntermission = "PlayerTeam",
00014 | 		CanSwitchTeams = false,
00015 | 		CanSwitchTeamsAfterIntermission = false,
00016 | 		GlobalNametags = false,
00017 | 		NewTeamAfterDeath = nil
00018 | 	},
00019 | 	Teams = {
00020 | 		PlayerTeam = {
00021 | 			TeamSettings = {
00022 | 				Name = "Players",
00023 | 				Color = Color3.fromRGB(173, 149, 109),
00024 | 				Cap = nil,
00025 | 				Joinable = false,
00026 | 				QueueForJoin = false,
00027 | 				FriendlyFire = true,
00028 | 				VisibleInLeaderboard = true

--- LINES 64-86 ---
00064 | 					Loadout = {},
00065 | 					Equipped = "Weaponless",
00066 | 					PlayerLoadoutEnabled = true,
00067 | 					DropTools = false
00068 | 				},
00069 | 				CosmeticTraits = {
00070 | 					Cosmetics = {},
00071 | 					PlayerCosmeticsEnabled = true,
00072 | 					NametagsEnabled = true
00073 | 				},
00074 | 				NametagTraits = { Enabled = true },
00075 | 				InteractionTraits = { CanUseVehicles = true, CanBuild = true, CanEmote = true },
00076 | 				ReviveTraits = { Downable = false, RevivePeriod = 60, ReviveTime = 1.4 },
00077 | 				HealthTraits = { Health = 100 }
00078 | 			},
00079 | 			RespawnSettings = {
00080 | 				RandomSpawn = true,
00081 | 				Lives = 999999,
00082 | 				Revives = 2,
00083 | 				SpawnForcefieldLength = 4
00084 | 			},
00085 | 			Subteams = {},
00086 | 			RoundStartSettings = { Desc = "LASTS 5 MINUTES", Color = Color3.fromRGB(255, 149, 149) }


==================================================
MATCH #32
PATH: ReplicatedStorage.Info.Gamemodes.Classic
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 4488
MATCHING LINES: 5
==================================================

--- LINES 8-28 ---
00008 | 		Icon = 17497613886
00009 | 	},
00010 | 	TeamSettings = {
00011 | 		ShowDeadPlayers = true,
00012 | 		DefaultTeam = "PlayerTeam",
00013 | 		DefaultTeamAfterIntermission = "PlayerTeam",
00014 | 		CanSwitchTeams = false,
00015 | 		CanSwitchTeamsAfterIntermission = false,
00016 | 		GlobalNametags = false,
00017 | 		NewTeamAfterDeath = nil
00018 | 	},
00019 | 	Teams = {
00020 | 		PlayerTeam = {
00021 | 			TeamSettings = {
00022 | 				Name = "Players",
00023 | 				Color = Color3.fromRGB(173, 149, 109),
00024 | 				Cap = nil,
00025 | 				Joinable = false,
00026 | 				QueueForJoin = false,
00027 | 				FriendlyFire = true,
00028 | 				VisibleInLeaderboard = true

--- LINES 64-86 ---
00064 | 					Loadout = {},
00065 | 					Equipped = "Weaponless",
00066 | 					PlayerLoadoutEnabled = true,
00067 | 					DropTools = false
00068 | 				},
00069 | 				CosmeticTraits = {
00070 | 					Cosmetics = {},
00071 | 					PlayerCosmeticsEnabled = true,
00072 | 					NametagsEnabled = true
00073 | 				},
00074 | 				NametagTraits = { Enabled = true },
00075 | 				InteractionTraits = { CanUseVehicles = true, CanBuild = true, CanEmote = true },
00076 | 				ReviveTraits = { Downable = false, RevivePeriod = 60, ReviveTime = 1.4 },
00077 | 				HealthTraits = { Health = 100 }
00078 | 			},
00079 | 			RespawnSettings = {
00080 | 				RandomSpawn = true,
00081 | 				Lives = 99999,
00082 | 				Revives = 2,
00083 | 				SpawnForcefieldLength = 4
00084 | 			},
00085 | 			Subteams = {},
00086 | 			RoundStartSettings = { Desc = "SURVIVE FOR 3 MINUTES", Color = Color3.fromRGB(255, 149, 149) }

--- LINES 112-134 ---
00112 | 					Loadout = {},
00113 | 					Equipped = "Weaponless",
00114 | 					PlayerLoadoutEnabled = true,
00115 | 					DropTools = false
00116 | 				},
00117 | 				CosmeticTraits = {
00118 | 					Cosmetics = {},
00119 | 					PlayerCosmeticsEnabled = true,
00120 | 					NametagsEnabled = true
00121 | 				},
00122 | 				NametagTraits = { Enabled = true },
00123 | 				InteractionTraits = { CanUseVehicles = true, CanBuild = true, CanEmote = true },
00124 | 				ReviveTraits = { Downable = true, RevivePeriod = 60, ReviveTime = 1.4 }
00125 | 			},
00126 | 			RespawnSettings = { RandomSpawn = false, Lives = 1, Revives = 2 },
00127 | 			Subteams = {},
00128 | 			RoundStartSettings = { Desc = "KILL ALL PLAYERS", Color = Color3.fromRGB(255, 149, 149) }
00129 | 		}
00130 | 	},
00131 | 	IntermissionSettings = { Period = 30, WaitsFor = "Players", TotalEntitiesRequired = 1 },
00132 | 	RoundSettings = {
00133 | 		Length = 240,
00134 | 		TimerReversed = false,


==================================================
MATCH #33
PATH: ReplicatedStorage.Info.Gamemodes.Pro
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 4439
MATCHING LINES: 5
==================================================

--- LINES 8-28 ---
00008 | 		Icon = 17497613886
00009 | 	},
00010 | 	TeamSettings = {
00011 | 		ShowDeadPlayers = true,
00012 | 		DefaultTeam = "PlayerTeam",
00013 | 		DefaultTeamAfterIntermission = "PlayerTeam",
00014 | 		CanSwitchTeams = false,
00015 | 		CanSwitchTeamsAfterIntermission = false,
00016 | 		GlobalNametags = false,
00017 | 		NewTeamAfterDeath = nil
00018 | 	},
00019 | 	Teams = {
00020 | 		PlayerTeam = {
00021 | 			TeamSettings = {
00022 | 				Name = "Players",
00023 | 				Color = Color3.fromRGB(173, 149, 109),
00024 | 				Cap = nil,
00025 | 				Joinable = false,
00026 | 				QueueForJoin = false,
00027 | 				FriendlyFire = true,
00028 | 				VisibleInLeaderboard = true

--- LINES 64-86 ---
00064 | 					Loadout = {},
00065 | 					Equipped = "Weaponless",
00066 | 					PlayerLoadoutEnabled = true,
00067 | 					DropTools = false
00068 | 				},
00069 | 				CosmeticTraits = {
00070 | 					Cosmetics = {},
00071 | 					PlayerCosmeticsEnabled = true,
00072 | 					NametagsEnabled = true
00073 | 				},
00074 | 				NametagTraits = { Enabled = true },
00075 | 				InteractionTraits = { CanUseVehicles = true, CanBuild = true, CanEmote = true },
00076 | 				ReviveTraits = { Downable = true, RevivePeriod = 60, ReviveTime = 1.4 },
00077 | 				HealthTraits = { Health = 100 }
00078 | 			},
00079 | 			RespawnSettings = {
00080 | 				RandomSpawn = true,
00081 | 				Lives = 1,
00082 | 				Revives = 2,
00083 | 				SpawnForcefieldLength = 4
00084 | 			},
00085 | 			Subteams = {},
00086 | 			RoundStartSettings = { Desc = "SURVIVE FOR 3 MINUTES", Color = Color3.fromRGB(255, 149, 149) }

--- LINES 112-134 ---
00112 | 					Loadout = {},
00113 | 					Equipped = "Weaponless",
00114 | 					PlayerLoadoutEnabled = true,
00115 | 					DropTools = false
00116 | 				},
00117 | 				CosmeticTraits = {
00118 | 					Cosmetics = {},
00119 | 					PlayerCosmeticsEnabled = true,
00120 | 					NametagsEnabled = true
00121 | 				},
00122 | 				NametagTraits = { Enabled = true },
00123 | 				InteractionTraits = { CanUseVehicles = true, CanBuild = true, CanEmote = true },
00124 | 				ReviveTraits = { Downable = true, RevivePeriod = 60, ReviveTime = 1.4 }
00125 | 			},
00126 | 			RespawnSettings = { RandomSpawn = false, Lives = 1, Revives = 2 },
00127 | 			Subteams = {},
00128 | 			RoundStartSettings = { Desc = "KILL ALL PLAYERS", Color = Color3.fromRGB(255, 149, 149) }
00129 | 		}
00130 | 	},
00131 | 	IntermissionSettings = { Period = 30, WaitsFor = "Players", TotalEntitiesRequired = 1 },
00132 | 	RoundSettings = {
00133 | 		Length = 180,
00134 | 		TimerReversed = false,


==================================================
MATCH #34
PATH: ReplicatedStorage.Services.UI.PopupService.Types.Leaderboard.Player
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 9900
MATCHING LINES: 30
==================================================

--- LINES 1-20 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | local t = {}
00004 | t.__index = t
00005 | local Players = game:GetService("Players")
00006 | local ReplicatedStorage = game:GetService("ReplicatedStorage")
00007 | local TimeFormatter = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Misc"):WaitForChild("TimeFormatter"))
00008 | local TagHandler = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Misc"):WaitForChild("TagHandler"))
00009 | local CharacterService = require(ReplicatedStorage:WaitForChild("Services"):WaitForChild("Asset"):WaitForChild("CharacterService"))
00010 | function t.new(arg1, arg2: userdata, arg3: userdata)
00011 | 	--[[ line: 11 | upvalues: (ref) t]]
00012 | 	return (setmetatable({
00013 | 		Team = arg1,
00014 | 		Character = arg2,
00015 | 		Player = arg3,
00016 | 		UI = script.Player:Clone(),
00017 | 		Connections = {},
00018 | 		CurrentCharacterConnections = {}
00019 | 	}, t))
00020 | end

--- LINES 56-77 ---
00056 | 		--[[ line: 68 | upvalues: (copy) arg1]]
00057 | 		arg1:UpdateVisible()
00058 | 	end))
00059 | 	arg1.UI.Parent = arg1.Team.UI.Frame.Frame.ScrollingFrame.Frame
00060 | 	arg1:Update()
00061 | end
00062 | function t.UpdateVisible(arg1)
00063 | 	--[[ line: 76 | upvalues: none]]
00064 | 	if arg1.CurrentTagHandler then
00065 | 		arg1.CurrentTagHandler:SetBinded(arg1.Team:GetVisible())
00066 | 	end
00067 | end
00068 | function t.GetStatValue(arg1)
00069 | 	--[[ line: 82 | upvalues: (ref) CharacterService]]
00070 | 	local CharacterService2 = CharacterService
00071 | 	local Player = CharacterService2:GetCharacterFromPlayer(arg1.Player)
00072 | 	local StatisticToShow = arg1.Team.StatisticToShow
00073 | 	if Player then
00074 | 		local Streak
00075 | 		if StatisticToShow == "Streak" then
00076 | 			Streak = Player.DataRegistry:Get("Streak") or 0
00077 | 		elseif StatisticToShow == "Time" then

--- LINES 81-115 ---
00081 | 		end
00082 | 		arg1[StatisticToShow] = Streak
00083 | 		return arg1[StatisticToShow]
00084 | 	end
00085 | 	return arg1[StatisticToShow] or 0
00086 | end
00087 | function t.RescaleTag(arg1)
00088 | 	--[[ line: 100 | upvalues: none]]
00089 | 	if arg1.CurrentTagHandler then
00090 | 		arg1.CurrentTagHandler.Frame.Size = UDim2.new(0, arg1.CurrentTagHandler:GetTextBounds(arg1.UI.PlayerName.AbsoluteSize.Y).X, 0, arg1.UI.PlayerName.AbsoluteSize.Y)
00091 | 	end
00092 | end
00093 | function t.DestroyTag(arg1)
00094 | 	--[[ line: 106 | upvalues: none]]
00095 | 	if arg1.CurrentTagHandler then
00096 | 		arg1.CurrentTagHandler:Destroy()
00097 | 		arg1.CurrentTagHandlerRescaleConnection:Disconnect()
00098 | 		arg1.CurrentTagHandler = nil
00099 | 		arg1.CurrentTagHandlerRescaleConnection = nil
00100 | 	end
00101 | end
00102 | function t.Update(arg1)
00103 | 	--[[ line: 115 | upvalues: (ref) CharacterService, (ref) TagHandler, (ref) TimeFormatter]]
00104 | 	if arg1.CurrentCharacter ~= arg1.Character then
00105 | 		for _, CurrentCharacterConnection in ipairs(arg1.CurrentCharacterConnections) do
00106 | 			CurrentCharacterConnection:Disconnect()
00107 | 		end
00108 | 		table.clear(arg1.CurrentCharacterConnections)
00109 | 		if arg1.CurrentHumanoidConnection then
00110 | 			arg1.CurrentHumanoidConnection:Disconnect()
00111 | 			arg1.CurrentHumanoidConnection = nil
00112 | 		end
00113 | 		arg1.CurrentCharacter = arg1.Character
00114 | 		if arg1.Character then
00115 | 			table.insert(arg1.CurrentCharacterConnections, arg1.Character:GetPropertyChangedSignal("Parent"):Connect(function()

--- LINES 176-255 ---
00176 | 		local Player = CharacterService2:GetCharacterFromPlayer(arg1.Player)
00177 | 		if Player then
00178 | 			arg1.Level = Player.DataRegistry:Get("Level") or 0
00179 | 			arg1.UI.Level.Text = arg1.Level
00180 | 		else
00181 | 			arg1.UI.Level.Text = arg1.Level or 0
00182 | 		end
00183 | 	end
00184 | 	local Nametag
00185 | 	if arg1.Character and arg1.Player then
00186 | 		local CharacterService2 = CharacterService
00187 | 		local Player = CharacterService2:GetCharacterFromPlayer(arg1.Player)
00188 | 		if Player then
00189 | 			Nametag = Player.DataRegistry:Get("Nametag")
00190 | 			arg1.Nametag = Nametag
00191 | 		else
00192 | 			Nametag = arg1.Nametag
00193 | 		end
00194 | 	else
00195 | 		Nametag = nil
00196 | 	end
00197 | 	if Nametag ~= arg1.CurrentNametag then
00198 | 		arg1.CurrentNametag = Nametag
00199 | 		arg1:DestroyTag()
00200 | 		local result
00201 | 		if Nametag then
00202 | 			result = TagHandler.TryGetTagModuleByID(Nametag)
00203 | 		else
00204 | 			result = nil
00205 | 		end
00206 | 		if result then
00207 | 			arg1.UI.PlayerName.Visible = false
00208 | 			arg1.CurrentTagHandler = TagHandler.new({
00209 | 				Module = result,
00210 | 				ScaleType = TagHandler.ScaleTypes.Y,
00211 | 				InitialBind = true,
00212 | 				InitialInstancesEnabled = true,
00213 | 				GlobalTransparency = false,
00214 | 				ZIndexMode = TagHandler.ZIndexModes.Global
00215 | 			})
00216 | 			arg1.CurrentTagHandler:Initialize()
00217 | 			arg1.CurrentTagHandler.Frame.Position = arg1.UI.PlayerName.Position
00218 | 			arg1.CurrentTagHandler.Frame.AnchorPoint = Vector2.new(0, 0.5)
00219 | 			arg1.CurrentTagHandler.Frame.Parent = arg1.UI
00220 | 			arg1.CurrentTagHandlerRescaleConnection = arg1.CurrentTagHandler.OnRescale:Connect(function()
00221 | 				--[[ line: 239 | upvalues: (copy) arg1]]
00222 | 				arg1:RescaleTag()
00223 | 			end)
00224 | 			arg1:RescaleTag()
00225 | 		else
00226 | 			arg1.UI.PlayerName.Visible = true
00227 | 		end
00228 | 	end
00229 | 	local Name
00230 | 	if arg1.Character == nil then
00231 | 		Name = nil
00232 | 	else
00233 | 		Name = arg1.Character.Name
00234 | 	end
00235 | 	if arg1.Player then
00236 | 		Name = arg1.Player.DisplayName
00237 | 	end
00238 | 	if arg1.Character and arg1.Character:GetAttribute("DisplayName") then
00239 | 		Name = arg1.Character:GetAttribute("DisplayName")
00240 | 	end
00241 | 	if Name then
00242 | 		if arg1.CurrentTagHandler then
00243 | 			arg1.CurrentTagHandler:SetText(Name)
00244 | 		else
00245 | 			arg1.UI.PlayerName.Text = Name
00246 | 		end
00247 | 	end
00248 | 	if arg1.Player then
00249 | 		local StatValue = arg1:GetStatValue()
00250 | 		if arg1.CurrentStatValue ~= StatValue then
00251 | 			arg1.CurrentStatValue = StatValue
00252 | 			arg1.Team:QueueSort()
00253 | 		end
00254 | 		if arg1.Team.StatisticToShow == "Time" then
00255 | 			arg1.UI.Time.Text = TimeFormatter.Auto(arg1:GetStatValue())


==================================================
MATCH #35
PATH: ReplicatedStorage.Services.Other.BroadcastCameraService.BroadcastCamera
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 6777
MATCHING LINES: 1
==================================================

--- LINES 31-51 ---
00031 | 				arg1:UpdateFieldOfView()
00032 | 			end)
00033 | 			arg1.FieldOfViewChangedConnection = arg1.State:GetChangedSignal({ "FieldOfView" }):Connect(function()
00034 | 				--[[ line: 48 | upvalues: (copy) arg1]]
00035 | 				arg1:UpdateFieldOfView()
00036 | 			end)
00037 | 			arg1.Appearance = BroadcastCameraAppearance:Clone()
00038 | 			arg1.Appearance.Name = arg1.Player.Name
00039 | 			arg1.Appearance.Nameplate.TextLabel.Text = arg1.Player.DisplayName
00040 | 			arg1.Appearance.Color = arg1.State.Data.Color
00041 | 			arg1.Appearance.CFrame = arg1:GetCFrame()
00042 | 			arg1.FieldOfViewBox = Instance.new("Part")
00043 | 			arg1.FieldOfViewBox.Transparency = 1
00044 | 			arg1.FieldOfViewBox.CanCollide = false
00045 | 			arg1.FieldOfViewBox.CanQuery = false
00046 | 			arg1.FieldOfViewBox.AudioCanCollide = false
00047 | 			arg1.FieldOfViewBox.CanTouch = false
00048 | 			arg1.FieldOfViewBox.CastShadow = false
00049 | 			arg1.FieldOfViewBox.Parent = arg1.Appearance
00050 | 			arg1.FieldOfViewBoxWeld = Instance.new("Weld")
00051 | 			arg1.FieldOfViewBoxWeld.Part0 = arg1.Appearance


==================================================
MATCH #36
PATH: ReplicatedStorage.Services.Items.ClientItemService
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 14174
MATCHING LINES: 18
==================================================

--- LINES 8-28 ---
00008 | if RunService:IsServer() then
00009 | 	return require(ServerScriptService.Services.Items.ItemService)
00010 | end
00011 | local Services = ReplicatedStorage:WaitForChild("Services")
00012 | local Shared = ReplicatedStorage:WaitForChild("Shared")
00013 | local Items = ReplicatedStorage:WaitForChild("Items")
00014 | local EmoteService = require(Services:WaitForChild("Items"):WaitForChild("EmoteService"))
00015 | require(Services:WaitForChild("Items"):WaitForChild("CarryService"))
00016 | local TagHandler = require(Shared:WaitForChild("Misc"):WaitForChild("TagHandler"))
00017 | local Registry = require(Items.Registry)
00018 | local Content = require(Items:WaitForChild("Content"))
00019 | local AddCosmetics = require(Services:WaitForChild("Asset"):WaitForChild("RigService"):WaitForChild("AddCosmetics"))
00020 | local CarryPair = require(Services:WaitForChild("Items"):WaitForChild("CarryPair"))
00021 | local Items2 = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Items")
00022 | local Mannequin = Items2:WaitForChild("Mannequin")
00023 | local MannequinClassic = Items2:WaitForChild("MannequinClassic")
00024 | ReplicatedStorage:WaitForChild("Items")
00025 | local t = {
00026 | 	IDs = {},
00027 | 	Names = {}
00028 | }

--- LINES 120-141 ---
00120 | 		return (LookModule:FindFirstChild("Original") or Content.Has(LookModule, "Client")) and "ItemSkin" or (LookModule2.CosmeticInfo and LookModule2.CosmeticInfo.Unusual and "Unusual" or (LookModule2.CosmeticInfo and LookModule2.CosmeticInfo.Character and "Character" or "Cosmetic"))
00121 | 	end
00122 | 	if table.find(ById.Categories, "Emotes") then
00123 | 		return "Emote"
00124 | 	end
00125 | 	if table.find(ById.Categories, "Loadout") then
00126 | 		return LookModule2.ServerInfo and LookModule2.ServerInfo.Deployable and "Deployable" or (Content.Has(LookModule, "Headgear") and "Headgear" or "Loadout")
00127 | 	end
00128 | 	if table.find(ById.Categories, "Nametags") then
00129 | 		return "Nametag"
00130 | 	end
00131 | 	if table.find(ById.Categories, "Perks") then
00132 | 		return "Perk"
00133 | 	end
00134 | 	if table.find(ById.Categories, "Boomboxes") then
00135 | 		return "Boombox"
00136 | 	end
00137 | 	if table.find(ById.Categories, "Collectables") then
00138 | 		return "Collectable"
00139 | 	end
00140 | end
00141 | function t.DressMannequin(_, arg1, arg2)

--- LINES 165-185 ---
00165 | 	end
00166 | 	return Clone
00167 | end
00168 | function t.GetName(_, arg1)
00169 | 	--[[ line: 188 | upvalues: none]]
00170 | 	return require(arg1).AppearanceInfo.Name
00171 | end
00172 | function t.GetVisualModel(_, arg1, arg2, arg3)
00173 | 	--[[ line: 192 | upvalues: (ref) t, (ref) ReplicatedStorage, (copy) EmoteService, (ref) CarryPair, (ref) Content, (ref) attachAura, (ref) ItemLinks, (copy) TagHandler]]
00174 | 	local LookModule = t:GetLookModule(arg1)
00175 | 	local IsPlayerR15
00176 | 	if arg3 == nil then
00177 | 		IsPlayerR15 = t:IsPlayerR15()
00178 | 	else
00179 | 		IsPlayerR15 = arg3 == Enum.HumanoidRigType.R15
00180 | 	end
00181 | 	local ItemType = t:GetItemType(LookModule)
00182 | 	local Clone = nil
00183 | 	if ItemType == "Emote" then
00184 | 		if IsPlayerR15 then
00185 | 			Clone = ReplicatedStorage.Assets.Items.VisualRigR15Emote:Clone()

--- LINES 270-319 ---
00270 | 		Weld.Part0 = Part
00271 | 		Weld.Part1 = Clone.Handle
00272 | 		Weld.Parent = Clone.Handle
00273 | 	elseif ItemType == "Perk" then
00274 | 		Clone = Content.Clone(LookModule, IsPlayerR15 and "Character" or "CharacterClassic")
00275 | 		if not Clone.PrimaryPart then
00276 | 			Clone.PrimaryPart = Clone:FindFirstChild("HumanoidRootPart")
00277 | 		end
00278 | 	elseif ItemType == "Nametag" then
00279 | 		local tagHandler = TagHandler.new({
00280 | 			Module = LookModule,
00281 | 			ScaleType = TagHandler.ScaleTypes.XY,
00282 | 			ZIndexMode = TagHandler.ZIndexModes.Global,
00283 | 			GlobalTransparency = false,
00284 | 			InitialBind = true,
00285 | 			InitialInstancesEnabled = true,
00286 | 			PadShortText = true
00287 | 		})
00288 | 		tagHandler:Initialize()
00289 | 		tagHandler:SetText(game.Players.LocalPlayer.DisplayName)
00290 | 		tagHandler.Frame.Size = UDim2.new(1, 0, 1, 0)
00291 | 		if arg2 then
00292 | 			if IsPlayerR15 then
00293 | 				Clone = ReplicatedStorage.Assets.Items.VisualRig:Clone()
00294 | 			else
00295 | 				Clone = ReplicatedStorage.Assets.Items.VisualRigClassic:Clone()
00296 | 			end
00297 | 			local Clone2 = script.PlayerInfo:Clone()
00298 | 			Clone2.Parent = Clone
00299 | 			Clone2.Adornee = Clone
00300 | 			Clone2.Enabled = true
00301 | 			tagHandler.Frame.Size = UDim2.new(1, 0, 1, 0)
00302 | 			tagHandler.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
00303 | 			tagHandler.Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
00304 | 			tagHandler.Frame.Parent = Clone2
00305 | 		else
00306 | 			tagHandler.Frame.ZIndex = 40
00307 | 			Clone = tagHandler
00308 | 		end
00309 | 	end
00310 | 	return Clone
00311 | end
00312 | function t.ClearViewport(_, arg1)
00313 | 	--[[ line: 335 | upvalues: none]]
00314 | 	local WorldModel = arg1:FindFirstChildOfClass("WorldModel")
00315 | 	if WorldModel then
00316 | 		WorldModel:Destroy()
00317 | 	end
00318 | 	local Frame = arg1:FindFirstChild("Frame")
00319 | 	if Frame then


==================================================
MATCH #37
PATH: ReplicatedStorage.Objects.Game.Character.Rig
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 11971
MATCHING LINES: 2
==================================================

--- LINES 226-248 ---
00226 | 		arg1:BuildRig()
00227 | 		return
00228 | 	end
00229 | 	if arg2 == "Boombox" then
00230 | 		arg1.Boombox = arg1.DataRegistry:Get("Boombox")
00231 | 		arg1:BuildRig()
00232 | 		return
00233 | 	end
00234 | 	if arg2 == "Nametag" then
00235 | 		if arg1.Character then
00236 | 			arg1.Character:SetAttribute("Nametag", arg1.DataRegistry:Get("Nametag"))
00237 | 		end
00238 | 		return
00239 | 	end
00240 | 	if arg2 == "Size" then
00241 | 		arg1.DataRegistry:Get("Size")
00242 | 		return
00243 | 	end
00244 | 	if arg2 == "Highlight" then
00245 | 		if not arg1.Rig then return end
00246 | 		local Highlight = arg1.DataRegistry:Get("Highlight")
00247 | 		if Highlight == 0 and arg1.Highlight then
00248 | 			arg1.Highlight:Destroy()


==================================================
MATCH #38
PATH: ReplicatedStorage.Objects.Game.Character.Client.Generics
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1521
MATCHING LINES: 3
==================================================

--- LINES 9-45 ---
00009 | local RelicsService = require(Services:WaitForChild("Client"):WaitForChild("RelicsService"))
00010 | game:GetService("RunService"):IsServer()
00011 | function t.new(arg1)
00012 | 	--[[ line: 22 | upvalues: (ref) t]]
00013 | 	return (setmetatable(setmetatable({
00014 | 		Parent = arg1,
00015 | 		Character = arg1.Model,
00016 | 		DataRegistry = arg1.DataRegistry,
00017 | 		Nametags = require(script.Nametags).new(arg1.Model),
00018 | 		Toucher = require(script.Toucher).new(arg1)
00019 | 	}, t), t))
00020 | end
00021 | function t.Init(arg1)
00022 | 	--[[ line: 36 | upvalues: (ref) RelicsService, (ref) CameraService]]
00023 | 	if RelicsService.Enabled then
00024 | 		RelicsService:Hide()
00025 | 	end
00026 | 	workspace.Effects.Portals:ClearAllChildren()
00027 | 	CameraService:SetBaseFOV(nil)
00028 | 	arg1.Nametags:Initialize()
00029 | end
00030 | function t.Destroy(_) end
00031 | function t.KeyUsed(_, _2) end
00032 | function t.RegistryTermUpdated(arg1, arg2)
00033 | 	--[[ line: 53 | upvalues: (ref) GameUIService]]
00034 | 	if arg2 == "Emotes" then
00035 | 		GameUIService:GetHud().SetEmotes(arg1.DataRegistry:Get(arg2))
00036 | 	elseif arg2 == "Usables" then
00037 | 		GameUIService:GetHud().SetUsables(arg1.DataRegistry:Get(arg2))
00038 | 	end
00039 | end
00040 | function t.Update(arg1, arg2)
00041 | 	--[[ line: 61 | upvalues: none]]
00042 | 	arg1.Nametags:Update(arg2)
00043 | 	arg1.Toucher:Update(arg2)
00044 | end
00045 | return t


==================================================
MATCH #39
PATH: ReplicatedStorage.Objects.Menu.Menu.Views.Settings
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 10438
MATCHING LINES: 1
==================================================

--- LINES 64-84 ---
00064 | 	},
00065 | 	Visuals = {
00066 | 		Icon = "rbxassetid://302250236",
00067 | 		List = {
00068 | 			{
00069 | 				Type = "AnimatedTags",
00070 | 				Name = "Animated Tags",
00071 | 				Icon = "rbxassetid://92116699116154",
00072 | 				Desc = "Enables nametag effects"
00073 | 			},
00074 | 			{
00075 | 				Type = "LowGraphics",
00076 | 				Name = "Low Graphics",
00077 | 				Icon = "rbxassetid://12988752403",
00078 | 				Desc = "Disables all materials"
00079 | 			},
00080 | 			{
00081 | 				Type = "MapShadows",
00082 | 				Name = "Map Shadows",
00083 | 				Icon = "rbxassetid://12988752403",
00084 | 				Desc = "Determines if lights cast shadows"


==================================================
MATCH #40
PATH: ReplicatedStorage.Objects.Menu.Menu.Views.Spectate.Spectate (esty broken)
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 15129
MATCHING LINES: 41
==================================================

--- LINES 7-27 ---
00007 | local InputService = require(ReplicatedStorage.Services.Client.InputService)
00008 | local ElementText = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Misc"):WaitForChild("ElementText"))
00009 | local GameActionService = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Client"):WaitForChild("Input"):WaitForChild("GameActionService"))
00010 | local LocalPlayer = game:GetService("Players").LocalPlayer
00011 | local ControlModule = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
00012 | local ServerStateRegistryService = require(Services.Data.ServerStateRegistryService)
00013 | local Spectate = require(ReplicatedStorage:WaitForChild("Objects"):WaitForChild("Game"):WaitForChild("Spectate"))
00014 | local Signal = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Generics"):WaitForChild("Signal"))
00015 | local TagHandler = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Misc"):WaitForChild("TagHandler"))
00016 | local InstancePath = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Misc"):WaitForChild("InstancePath"))
00017 | local ChatService = require(ReplicatedStorage:WaitForChild("Services"):WaitForChild("UI"):WaitForChild("ChatService"))
00018 | local Players = workspace:WaitForChild("Players")
00019 | local Players2 = game:GetService("Players")
00020 | local Scene = require(ReplicatedStorage.Client.UI.Menu.Scene)
00021 | t.__index = t
00022 | function t.new(arg1, arg2)
00023 | 	--[[ line: 29 | upvalues: (ref) Signal, (ref) t]]
00024 | 	return (setmetatable({
00025 | 		Parent = arg2,
00026 | 		Target = nil,
00027 | 		FreecamEnabled = false,

--- LINES 101-204 ---
00101 | 		arg1.Target = arg2
00102 | 		arg1.TargetChanged:Fire()
00103 | 	end
00104 | end
00105 | function t.GetTarget(arg1)
00106 | 	--[[ line: 204 | upvalues: none]]
00107 | 	return arg1.Target
00108 | end
00109 | function t.CleanNameplate(arg1)
00110 | 	--[[ line: 208 | upvalues: none]]
00111 | 	if arg1.RenderedNametag then
00112 | 		arg1.RenderedNametag:Destroy()
00113 | 		arg1.NameplateText:RemoveElement(arg1.RenderedNametag)
00114 | 		arg1.RenderedNametag = nil
00115 | 	end
00116 | 	if arg1.NameplateText then
00117 | 		arg1.NameplateText:Destroy()
00118 | 		arg1.NameplateText = nil
00119 | 	end
00120 | end
00121 | function t.SetNameplate(arg1: {[any]: any}, arg2: string?, arg3: string?, arg4: number?)
00122 | 	--[[ line: 223 | upvalues: (ref) ElementText, (ref) TagHandler]]
00123 | 	if arg1.Text ~= arg2 or (arg1.Subname ~= arg3 or arg1.NametagID ~= arg4) then
00124 | 		arg1.Text = arg2
00125 | 		arg1.Subname = arg3
00126 | 		arg1.NametagID = arg4
00127 | 		arg1:CleanNameplate()
00128 | 		if arg2 or arg3 then
00129 | 			arg1.NameplateText = ElementText.new()
00130 | 			arg1.NameplateText:Initialize()
00131 | 			arg1.NameplateText:SetFontFace(arg1.View.Spectate.Info.TextLabel.FontFace)
00132 | 			arg1.NameplateText:SetTextScaled(true)
00133 | 			arg1.NameplateText:SetTextXAlignment(Enum.TextXAlignment.Center)
00134 | 			arg1.NameplateText:SetTextYAlignment(Enum.TextYAlignment.Center)
00135 | 			arg1.NameplateText:SetTextColor3(arg1.View.Spectate.Info.TextLabel.TextColor3)
00136 | 			arg1.NameplateText:SetRichText(true)
00137 | 			arg1.NameplateText.Frame.Position = arg1.View.Spectate.Info.TextLabel.Position
00138 | 			arg1.NameplateText.Frame.Size = UDim2.new(0.7, 0, 0.55, 0)
00139 | 			arg1.NameplateText.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
00140 | 			arg1.NameplateText.Frame.Parent = arg1.View.Spectate.Info
00141 | 			if arg2 then
00142 | 				local result
00143 | 				if arg4 then
00144 | 					result = TagHandler.TryGetTagModuleByID(arg4)
00145 | 				else
00146 | 					result = nil
00147 | 				end
00148 | 				if result then
00149 | 					arg1.RenderedNametag = TagHandler.new({
00150 | 						Module = result,
00151 | 						InitialBind = true,
00152 | 						GlobalTransparency = false,
00153 | 						InitialInstancesEnabled = true,
00154 | 						ZIndexMode = TagHandler.ZIndexModes.Global
00155 | 					})
00156 | 					arg1.RenderedNametag:Initialize()
00157 | 					arg1.RenderedNametag:SetText(arg2)
00158 | 					local TextBounds = arg1.RenderedNametag:GetTextBounds(14)
00159 | 					arg1.RenderedNametag.Frame.Size = UDim2.new(0, TextBounds.X, 0, TextBounds.Y)
00160 | 					arg1.NameplateText:AddElement(arg1.RenderedNametag)
00161 | 				else
00162 | 					arg1.NameplateText:AddElement(string.format("%s", arg2))
00163 | 				end
00164 | 			end
00165 | 			if arg3 then
00166 | 				arg1.NameplateText:AddElement(string.format(" <font color=\"rgb(163,163,163)\">(@%s)</font>", arg3))
00167 | 			end
00168 | 		end
00169 | 	end
00170 | end
00171 | function t.UpdateSpectateObject(arg1)
00172 | 	--[[ line: 275 | upvalues: (ref) Players2]]
00173 | 	if arg1.SpectateObject == nil then
00174 | 		return
00175 | 	else
00176 | 		local Target = arg1.Target
00177 | 		if arg1:IsFreecamEnabled() then
00178 | 			arg1:SetNameplate("GAME")
00179 | 			arg1.SpectateObject:SetFreecam(true)
00180 | 			return
00181 | 		elseif Target then
00182 | 			local PlayerFromCharacter = Players2:GetPlayerFromCharacter(Target)
00183 | 			if PlayerFromCharacter then
00184 | 				arg1:SetNameplate(PlayerFromCharacter.DisplayName, Target.Name, Target:GetAttribute("Nametag"))
00185 | 			else
00186 | 				arg1:SetNameplate(Target.Name, nil, Target:GetAttribute("Nametag"))
00187 | 			end
00188 | 			arg1.View.Spectate.Info.TextLabel.Text = Target.Name
00189 | 			arg1.SpectateObject:SetTarget(Target)
00190 | 			arg1.SpectateObject:SetFreecam(false)
00191 | 		else
00192 | 			arg1:SetNameplate("GAME")
00193 | 			arg1.SpectateObject:SetFreecam(true)
00194 | 		end
00195 | 	end
00196 | end
00197 | function t.AddPlayer(arg1: {[any]: any}, arg2: userdata)
00198 | 	--[[ line: 305 | upvalues: none]]
00199 | 	table.insert(arg1.Players, arg2)
00200 | 	if arg1:GetTarget() == nil then
00201 | 		arg1:SetTarget(arg2)
00202 | 	end
00203 | end
00204 | function t.RemovePlayerByIndex(arg1: {[any]: any}, arg2: number)

--- LINES 213-233 ---
00213 | 	local index = table.find(arg1.Players, arg2)
00214 | 	if index then
00215 | 		arg1:RemovePlayerByIndex(index)
00216 | 	end
00217 | end
00218 | function t.Deactivate(arg1)
00219 | 	--[[ line: 330 | upvalues: none]]
00220 | 	arg1:ShowUI()
00221 | 	arg1:SetNameplate(nil, nil, nil)
00222 | 	if arg1.SpectateObject ~= nil then
00223 | 		if arg1.FreecamEnabledChangedConnection then
00224 | 			arg1.FreecamEnabledChangedConnection:Disconnect()
00225 | 			arg1.FreecamEnabledChangedConnection = nil
00226 | 		end
00227 | 		arg1.SpectateObject:Destroy()
00228 | 		arg1.Players = nil
00229 | 		arg1.HideUIAction:Disconnect()
00230 | 		arg1.SmoothCameraToggleConnection:Disconnect()
00231 | 		arg1.ChildAddedConnection:Disconnect()
00232 | 		arg1.ChildRemovedConnection:Disconnect()
00233 | 		arg1.TargetChangedConnection:Disconnect()


==================================================
MATCH #41
PATH: ReplicatedStorage.Shared.Networking.Terms
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 5519
MATCHING LINES: 1
==================================================

--- LINES 189-209 ---
00189 | 		ClientSendable = false
00190 | 	},
00191 | 	ReviveLength = {
00192 | 		ID = 30,
00193 | 		Type = "Number",
00194 | 		OwnerClientOnly = false,
00195 | 		ClientSendable = false
00196 | 	},
00197 | 	Nametag = {
00198 | 		ID = 31,
00199 | 		Type = "Buffer",
00200 | 		Signed = false,
00201 | 		Bits = 16,
00202 | 		OwnerClientOnly = false,
00203 | 		ClientSendable = false
00204 | 	},
00205 | 	Streak = {
00206 | 		ID = 32,
00207 | 		Type = "Buffer",
00208 | 		Signed = false,
00209 | 		Bits = 16,


==================================================
MATCH #42
PATH: ReplicatedStorage.Shared.Misc.TagHandler
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 24999
MATCHING LINES: 20
==================================================

--- LINES 1-21 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | local RunService = game:GetService("RunService")
00004 | if RunService:IsRunning() and RunService:IsServer() then
00005 | 	return {}
00006 | end
00007 | local t = {}
00008 | t.__index = t
00009 | t.Class = "TagHandler"
00010 | local ReplicatedStorage = game:GetService("ReplicatedStorage")
00011 | game:GetService("Players")
00012 | local TextService = game:GetService("TextService")
00013 | local AnyValue = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Generics"):WaitForChild("AnyValue"))
00014 | local Signal = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Generics"):WaitForChild("Signal"))
00015 | local Utils = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Utils"))
00016 | local Instances = script:WaitForChild("Instances")
00017 | t.ScaleTypes = { X = 1, Y = 2, XY = 3 }
00018 | t.ZIndexModes = { Global = 1, Sibling = 2 }
00019 | t.InstancesEnabled = AnyValue.new(true)
00020 | t.Tags = {}
00021 | function t.SetTagsActive(arg1: number)

--- LINES 26-102 ---
00026 | 	end
00027 | end
00028 | function t.GetTagsActive()
00029 | 	--[[ line: 43 | upvalues: (copy) t]]
00030 | 	return t.TagsActive
00031 | end
00032 | t.TagsActive = 0
00033 | t.TagsActiveChanged = Signal.new()
00034 | function t.GetTagModuleByID(_: number)
00035 | 	--[[ line: 51 | upvalues: none]]
00036 | 	error("Disabled in Studio")
00037 | end
00038 | function t.GetTagModuleByName(_: string)
00039 | 	--[[ line: 55 | upvalues: none]]
00040 | 	error("Disabled in Studio")
00041 | end
00042 | function t.TryGetTagModuleByID(_)
00043 | 	--[[ line: 59 | upvalues: none]]
00044 | 	return nil
00045 | end
00046 | if RunService:IsRunning() then
00047 | 	local DebugService = require(ReplicatedStorage:WaitForChild("Services"):WaitForChild("Other"):WaitForChild("DebugService"))
00048 | 	local Registry = require(ReplicatedStorage:WaitForChild("Items"):WaitForChild("Registry"))
00049 | 	local function UpdateTagsActive()
00050 | 		--[[ line: 67 | upvalues: (ref) DebugService, (copy) t]]
00051 | 		DebugService.ManageLabel({ ID = "TagsLoaded", LayoutOrder = 1, Text = "Tags Loaded: " .. t.GetTagsActive() })
00052 | 	end
00053 | 	t.TagsActiveChanged:Connect(UpdateTagsActive)
00054 | 	DebugService.ManageLabel({ ID = "TagsLoaded", LayoutOrder = 1, Text = "Tags Loaded: " .. t.GetTagsActive() })
00055 | 	local t2 = {}
00056 | 	local t3 = {}
00057 | 	for _, v1 in Registry.GetByCategory("Nametags") do
00058 | 		t2[v1.Module.Name] = v1.Module
00059 | 		t3[v1.Module:GetAttribute("ID")] = v1.Module
00060 | 	end
00061 | 	function t.GetTagModuleByID(arg1: number)
00062 | 		--[[ line: 86 | upvalues: (copy) t3]]
00063 | 		return t3[arg1]
00064 | 	end
00065 | 	function t.GetTagModuleByName(arg1: string)
00066 | 		--[[ line: 90 | upvalues: (copy) t2]]
00067 | 		return t2[arg1]
00068 | 	end
00069 | 	local t4 = {}
00070 | 	function t.TryGetTagModuleByID(arg1)
00071 | 		--[[ line: 97 | upvalues: (copy) t3, (ref) t4]]
00072 | 		local value = t3[arg1]
00073 | 		if not value then
00074 | 			local t5 = t3
00075 | 			value = t5[tonumber(arg1)]
00076 | 		end
00077 | 		if value ~= nil then
00078 | 			local Nametag = value:FindFirstChild("Nametag")
00079 | 			if Nametag ~= nil and (Nametag:IsA("GuiBase2d") and pcall(require, value)) then
00080 | 				return value
00081 | 			end
00082 | 			if not t4[arg1] then
00083 | 				t4[arg1] = true
00084 | 				warn((("[TagHandler] No usable nametag for ID %*; showing the plain name instead."):format(arg1)))
00085 | 			end
00086 | 			return nil
00087 | 		end
00088 | 		if not t4[arg1] then
00089 | 			t4[arg1] = true
00090 | 			warn((("[TagHandler] No usable nametag for ID %*; showing the plain name instead."):format(arg1)))
00091 | 		end
00092 | 		return nil
00093 | 	end
00094 | 	require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("Services"):WaitForChild("UserData"):WaitForChild("Settings")).ObserveSetting("AnimatedTags", function(arg1: boolean)
00095 | 		--[[ line: 118 | upvalues: (copy) t]]
00096 | 		t.InstancesEnabled.Value = arg1
00097 | 	end)
00098 | end
00099 | local t2 = {}
00100 | local num = 0
00101 | local function RectsOverlap(arg1: Vector2, arg2: Vector2, arg3: Vector2, arg4: Vector2)
00102 | 	--[[ line: 139 | upvalues: none]]

--- LINES 199-219 ---
00199 | 			if os.clock() - now >= 0.0015 then break end
00200 | 		end
00201 | 		num = num3
00202 | 		table.clear(t2)
00203 | 	end
00204 | 	t.SetTagsActive(#Tags)
00205 | 	debug.profileend()
00206 | end
00207 | RunService:BindToRenderStep("TagHandlerStep", Enum.RenderPriority.Last.Value, t.StepAll)
00208 | t.InstanceClasses = {}
00209 | local function InstanceClassAdded(arg1: userdata)
00210 | 	--[[ line: 265 | upvalues: (copy) Utils, (copy) t]]
00211 | 	Utils.dcall(function()
00212 | 		--[[ line: 266 | upvalues: (copy) t, (copy) arg1]]
00213 | 		table.insert(t.InstanceClasses, { ID = arg1.Name, Class = require(arg1) })
00214 | 	end)
00215 | end
00216 | Instances.ChildAdded:Connect(InstanceClassAdded)
00217 | Instances.ChildRemoved:Connect(function(arg1)
00218 | 	--[[ line: 275 | upvalues: (copy) t]]
00219 | 	for i, InstanceClasse in ipairs(t.InstanceClasses) do

--- LINES 235-257 ---
00235 | 		if InstanceClasse.ID == arg1 then return InstanceClasse end
00236 | 	end
00237 | end
00238 | function t.new(arg1: {[any]: any})
00239 | 	--[[ line: 297 | upvalues: (copy) t, (ref) Signal]]
00240 | 	local t3 = {}
00241 | 	assert(typeof(arg1.Module) == "Instance", "TagModule has the incorrect type.")
00242 | 	assert(arg1.Module:IsA("ModuleScript"), "TagModule has to be of the instance type ModuleScript.")
00243 | 	local Nametag = arg1.Module:FindFirstChild("Nametag")
00244 | 	assert(Nametag ~= nil, "TagModule needs a GuiBase2d of Nametag under it.")
00245 | 	assert(Nametag:IsA("GuiBase2d"), "TagModule needs a GuiBase2d of Nametag under it.")
00246 | 	t3.Module = arg1.Module
00247 | 	local XY
00248 | 	if arg1.ScaleType == nil then
00249 | 		XY = t.ScaleTypes.XY
00250 | 	else
00251 | 		XY = arg1.ScaleType
00252 | 	end
00253 | 	t3.ScaleType = XY
00254 | 	local GlobalTransparency
00255 | 	if arg1.GlobalTransparency == nil then
00256 | 		GlobalTransparency = false
00257 | 	else

--- LINES 290-310 ---
00290 | function t.Initialize(arg1)
00291 | 	--[[ line: 343 | upvalues: (copy) Utils, (copy) t]]
00292 | 	arg1.TagInfo = require(arg1.Module)
00293 | 	arg1.TagInstances = arg1.TagInfo.Instances
00294 | 	arg1.Frame = Instance.new("Frame")
00295 | 	arg1.Frame.BackgroundTransparency = 1
00296 | 	arg1.Frame.Active = false
00297 | 	arg1.Frame.Selectable = false
00298 | 	arg1.TagFrame = arg1.Module.Nametag:Clone()
00299 | 	arg1.TagFrame.Name = arg1.Module.Name
00300 | 	arg1.TagFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
00301 | 	arg1.TagFrame.AnchorPoint = Vector2.new(0.5, 0.5)
00302 | 	arg1.TagFrame.Parent = arg1.Frame
00303 | 	arg1.Labels = {}
00304 | 	for _, Descendant in ipairs(arg1.TagFrame:GetDescendants()) do
00305 | 		if Descendant:IsA("TextLabel") then
00306 | 			Descendant.AutoLocalize = false
00307 | 			table.insert(arg1.Labels, Descendant)
00308 | 		elseif Descendant:IsA("UIStroke") and Descendant.StrokeSizingMode == Enum.StrokeSizingMode.FixedSize then
00309 | 			Utils.dwarn("Fixed size scaling For UI strokes is not encouraged.")
00310 | 		end

--- LINES 390-410 ---
00390 | function t.GetUIScale(arg1)
00391 | 	--[[ line: 466 | upvalues: none]]
00392 | 	return arg1.UIScale
00393 | end
00394 | function t.GetFrame(arg1)
00395 | 	--[[ line: 470 | upvalues: none]]
00396 | 	return arg1.Frame
00397 | end
00398 | function t.SetBinded(arg1: {[any]: any}, arg2: boolean)
00399 | 	--[[ line: 484 | upvalues: none]]
00400 | 	if not arg1.Destroyed then
00401 | 		if arg2 ~= arg1.Binded then
00402 | 			arg1.Binded = arg2
00403 | 			arg1.BindedChanged:Fire()
00404 | 		end
00405 | 	end
00406 | end


==================================================
MATCH #43
PATH: ReplicatedStorage.Shared.Misc.TagHandler.Instances.Emitter
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2761
MATCHING LINES: 2
==================================================

--- LINES 2-44 ---
00002 | 
00003 | local t = {}
00004 | t.__index = t
00005 | local Particle = require(script:WaitForChild("Particle"))
00006 | local ReplicatedStorage = game:GetService("ReplicatedStorage")
00007 | local InstancePath = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Misc"):WaitForChild("InstancePath"))
00008 | function t.new(arg1: {[any]: any})
00009 | 	--[[ line: 17 | upvalues: (ref) t]]
00010 | 	local t2 = { TagHandler = arg1.TagHandler, Info = arg1.Info }
00011 | 	t2.Time = t2.Info.Delay == nil and 0 or t2.Info.Delay
00012 | 	t2.Instances = {}
00013 | 	t2.VisualPool = {}
00014 | 	local GlobalTransparency
00015 | 	if arg1.GlobalTransparency == nil then
00016 | 		GlobalTransparency = false
00017 | 	else
00018 | 		GlobalTransparency = arg1.GlobalTransparency
00019 | 	end
00020 | 	t2.GlobalTransparency = GlobalTransparency
00021 | 	return (setmetatable(t2, t))
00022 | end
00023 | function t.Initialize(arg1)
00024 | 	--[[ line: 35 | upvalues: (ref) InstancePath]]
00025 | 	arg1.EmitInterval = (arg1.Info.Rate == nil or not (arg1.Info.Rate > 0)) and 1 / 0 or 1 / arg1.Info.Rate
00026 | 	arg1.Frame = Instance.new("Frame")
00027 | 	arg1.Frame.Size = UDim2.new(1, 0, 1, 0)
00028 | 	arg1.Frame.BackgroundTransparency = 1
00029 | 	arg1.Frame.Name = "Emitter"
00030 | 	arg1.ZIndex = arg1.Info.ZIndex == nil and 4 or arg1.Info.ZIndex
00031 | 	arg1.Frame:SetAttribute("ZIndex", arg1.ZIndex)
00032 | 	arg1.Frame.Parent = InstancePath.FindFirstPath(arg1.Info.Under or ".", arg1.TagHandler.TagFrame)
00033 | end
00034 | function t.AcquireVisual(arg1)
00035 | 	--[[ line: 47 | upvalues: none]]
00036 | 	return table.remove(arg1.VisualPool)
00037 | end
00038 | function t.ReleaseVisual(arg1, arg2)
00039 | 	--[[ line: 51 | upvalues: none]]
00040 | 	if arg1.Destroyed or #arg1.VisualPool >= 32 then
00041 | 		arg2.Frame:Destroy()
00042 | 	else
00043 | 		arg2.Frame.Visible = false
00044 | 		table.insert(arg1.VisualPool, arg2)


==================================================
MATCH #44
PATH: ReplicatedStorage.Shared.Misc.TagHandler.Instances.Beam
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 12811
MATCHING LINES: 3
==================================================

--- LINES 18-38 ---
00018 | local object = setmetatable({}, { __mode = "k" })
00019 | local function Snap(arg1: number)
00020 | 	--[[ line: 34 | upvalues: none]]
00021 | 	return (math.round(arg1 * 1024))
00022 | end
00023 | function t.new(arg1: {[any]: any})
00024 | 	--[[ line: 38 | upvalues: (ref) t]]
00025 | 	return (setmetatable({
00026 | 		TagHandler = arg1.TagHandler,
00027 | 		Info = arg1.Info,
00028 | 		Time = 0,
00029 | 		ParentFrame = arg1.Frame,
00030 | 		Tweens = {}
00031 | 	}, t))
00032 | end
00033 | function t.RescaleBeamFrame(arg1: {[any]: any}, arg2: {[any]: any})
00034 | 	--[[ line: 66 | upvalues: none]]
00035 | 	arg2.BeamTexture.Size = UDim2.new(0, arg1:GetUnscaledPosition(arg2.BeamHolder.AbsoluteSize.Y), 0, arg1:GetUnscaledPosition(arg2.BeamHolder.AbsoluteSize.X))
00036 | end
00037 | function t.MakeBeamFrame(arg1)
00038 | 	--[[ line: 71 | upvalues: (ref) color3]]

--- LINES 95-126 ---
00095 | 	end
00096 | 	for i = #arg3, arg4 + 1, -1 do
00097 | 		arg1:DestroyBeamFrame(arg3[i])
00098 | 		arg3[i] = nil
00099 | 	end
00100 | end
00101 | function t.GetUnscaledPosition(arg1: {[any]: any}, arg2: number)
00102 | 	--[[ line: 150 | upvalues: none]]
00103 | 	return arg2 / arg1.TagHandler:GetUIScale()
00104 | end
00105 | function t.UpdateBeamFrame(arg1: {[any]: any}, arg2: {[any]: any})
00106 | 	--[[ line: 157 | upvalues: (ref) object]]
00107 | 	if arg1.Frame.AbsoluteSize.X <= 0 or arg1.Frame.AbsoluteSize.Y <= 0 then
00108 | 		return
00109 | 	else
00110 | 		local X = arg2.BeamHolder.AbsolutePosition.X
00111 | 		local X2 = arg2.BeamHolder.AbsoluteSize.X
00112 | 		local X3 = arg1.Frame.AbsolutePosition.X
00113 | 		local X4 = arg1.Frame.AbsoluteSize.X
00114 | 		local UIScale = arg1.TagHandler:GetUIScale()
00115 | 		if X2 <= 0 or not (UIScale > 0) then
00116 | 			return
00117 | 		elseif X ~= arg2.LastHolderX or (X2 ~= arg2.LastHolderWidth or (X3 ~= arg2.LastFrameX or (X4 ~= arg2.LastFrameWidth or UIScale ~= arg2.LastUIScale))) then
00118 | 			arg2.LastHolderX = X
00119 | 			arg2.LastHolderWidth = X2
00120 | 			arg2.LastFrameX = X3
00121 | 			arg2.LastFrameWidth = X4
00122 | 			arg2.LastUIScale = UIScale
00123 | 			local num = math.round(math.clamp((arg1:GetUnscaledPosition(X) - arg1:GetUnscaledPosition(X3)) / arg1:GetUnscaledPosition(X4), 0, 1) * 1024)
00124 | 			local num2 = math.round(math.clamp((arg1:GetUnscaledPosition(X) + arg1:GetUnscaledPosition(X2) - arg1:GetUnscaledPosition(X3)) / arg1:GetUnscaledPosition(X4), 0, 1) * 1024)
00125 | 			local num3 = math.round(math.clamp((arg1:GetUnscaledPosition(X3) - arg1:GetUnscaledPosition(X)) / arg1:GetUnscaledPosition(X2), 0, 1) * 1024)
00126 | 			local num4 = math.round(math.clamp((arg1:GetUnscaledPosition(X3 + X4) - arg1:GetUnscaledPosition(X)) / arg1:GetUnscaledPosition(X2), 0, 1) * 1024)


==================================================
MATCH #45
PATH: ReplicatedStorage.Shared.Admin.Commands.Commands.Data
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 12023
MATCHING LINES: 2
==================================================

--- LINES 272-292 ---
00272 | 	CommandNames = { "items", "itemamount", "giveitems" },
00273 | 	CommandLayout = { "playersString", "commandString", "commandString" },
00274 | 	commandStringParents = {
00275 | 		{ "ReplicatedStorage", "Items", "CarryAnimations" },
00276 | 		{ "ReplicatedStorage", "Items", "CharacterEffects" },
00277 | 		{ "ReplicatedStorage", "Items", "Cosmetics" },
00278 | 		{ "ReplicatedStorage", "Items", "Emotes" },
00279 | 		{ "ReplicatedStorage", "Items", "Loadout" },
00280 | 		{ "ReplicatedStorage", "Items", "Nametags" },
00281 | 		{ "ReplicatedStorage", "Items", "Perks" }
00282 | 	},
00283 | 	ClearanceRequired = 1,
00284 | 	TargetOthersClearanceRequired = 2,
00285 | 	UseFunction = function(arg1, _)
00286 | 		--[[ line: 394 | upvalues: (ref) ItemService, (ref) InventoryService]]
00287 | 		local String = nil
00288 | 		local num = 1
00289 | 		for v1, v2 in arg1 do
00290 | 			if v2.Type == "commandString" then
00291 | 				if v1 == 2 then
00292 | 					String = v2.String

--- LINES 369-389 ---
00369 | 	CommandNames = { "removeitem" },
00370 | 	CommandLayout = { "playersString", "commandString", "commandString" },
00371 | 	commandStringParents = {
00372 | 		{ "ReplicatedStorage", "Items", "CarryAnimations" },
00373 | 		{ "ReplicatedStorage", "Items", "CharacterEffects" },
00374 | 		{ "ReplicatedStorage", "Items", "Cosmetics" },
00375 | 		{ "ReplicatedStorage", "Items", "Emotes" },
00376 | 		{ "ReplicatedStorage", "Items", "Loadout" },
00377 | 		{ "ReplicatedStorage", "Items", "Nametags" },
00378 | 		{ "ReplicatedStorage", "Items", "Perks" }
00379 | 	},
00380 | 	ClearanceRequired = 1,
00381 | 	TargetOthersClearanceRequired = 2,
00382 | 	UseFunction = function(arg1, _)
00383 | 		--[[ line: 523 | upvalues: (ref) ItemService, (ref) InventoryService]]
00384 | 		local String = nil
00385 | 		for v1, v2 in arg1 do
00386 | 			if v2.Type == "commandString" then
00387 | 				if v1 == 2 then
00388 | 					String = v2.String
00389 | 				else


==================================================
MATCH #46
PATH: ReplicatedStorage.Shared.Admin.Commands.Commands.Developer
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 4572
MATCHING LINES: 1
==================================================

--- LINES 98-118 ---
00098 | 		ClearanceRequired = 4,
00099 | 		TargetOthersClearanceRequired = 4,
00100 | 		commandStringParents = {
00101 | 			{ "ReplicatedStorage", "Items", "CarryAnimations" },
00102 | 			{ "ReplicatedStorage", "Items", "CharacterEffects" },
00103 | 			{ "ReplicatedStorage", "Items", "Cosmetics" },
00104 | 			{ "ReplicatedStorage", "Items", "Emotes" },
00105 | 			{ "ReplicatedStorage", "Items", "Loadout" },
00106 | 			{ "ReplicatedStorage", "Items", "Nametags" },
00107 | 			{ "ReplicatedStorage", "Items", "Perks" }
00108 | 		},
00109 | 		UseFunction = function(arg1, _)
00110 | 			--[[ line: 140 | upvalues: none]]
00111 | 			if arg1[2] == nil then return end
00112 | 			if arg1[1] == nil then return end
00113 | 			if arg1[1].Value == nil then return end
00114 | 			if not (arg1[1].Value >= 1 and arg1[1].Value <= 5) then return end
00115 | 			if shared.CurrentServerController == nil then return end
00116 | 			local result = require(game.ReplicatedStorage.Modules.Shared.TablesAndMethods.GetIDs)()
00117 | 			local v1 = nil
00118 | 			for key, value in pairs(result) do


==================================================
MATCH #47
PATH: ReplicatedStorage.Client.UI.Menu.Scene.Viewmodel
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 38402
MATCHING LINES: 6
==================================================

--- LINES 20-40 ---
00020 | local t = { Enum.HumanoidRigType.R15, Enum.HumanoidRigType.R6 }
00021 | local t2 = { [Enum.HumanoidRigType.R15] = 1, [Enum.HumanoidRigType.R6] = 2 }
00022 | local t3 = {
00023 | 	"Accessories",
00024 | 	"Aura",
00025 | 	"Character",
00026 | 	"Boombox",
00027 | 	"Headgear",
00028 | 	"Nametag"
00029 | }
00030 | local t4 = {}
00031 | local new = module.new()
00032 | local new2 = module2.new()
00033 | local v1, v2, v3, t5 = nil
00034 | local zero = Vector2.zero
00035 | local num = 0
00036 | local flag = false
00037 | local flag2 = true
00038 | local flag3 = false
00039 | local v4, t6, v5 = nil
00040 | local flag4 = false

--- LINES 687-725 ---
00687 | 				Position = v9.Rest * v9.Middle
00688 | 			end
00689 | 			v9.Pivot = Position
00690 | 			place(v9)
00691 | 		end
00692 | 		return
00693 | 	end
00694 | end
00695 | local function withNametag(arg1)
00696 | 	--[[ line: 676 | upvalues: (ref) module6, (ref) t3]]
00697 | 	local arg2 = arg1 or {}
00698 | 	local t8 = {
00699 | 		Holding = arg2.Holding,
00700 | 		TryingOn = arg2.TryingOn,
00701 | 		Rig = arg2.Rig,
00702 | 		Hidden = arg2.Hidden,
00703 | 		HidesNametag = 0,
00704 | 		OwnLook = 0
00705 | 	}
00706 | 	local PreviewHidden = module6.Get("PreviewHidden")
00707 | 	t8.HidesNametag = bit32.btest(type(PreviewHidden) ~= "number" and 0 or PreviewHidden, (bit32.lshift(1, table.find(t3, "Nametag") - 1)))
00708 | 	t8.OwnLook = arg2.OwnLook
00709 | 	return t8
00710 | end
00711 | local function showCharacter(arg1, arg2: boolean)
00712 | 	--[[ line: 689 | upvalues: (ref) withNametag, (ref) module10, (ref) v3, (ref) t6, (ref) num2, (ref) v6, (ref) v8, (ref) result, (ref) t5, (ref) flag, (ref) flag2, (ref) flag3, (ref) new, (ref) v2, (ref) v1, (ref) module9, (ref) present, (ref) module8, (ref) run, (ref) showCharacter, (ref) new2, (ref) LocalPlayer, (ref) module5]]
00713 | 	local result2 = withNametag(arg1)
00714 | 	local Signature = module10.Signature(result2)
00715 | 	local v9 = v3
00716 | 	if v9 == nil or v9.Key ~= Signature then
00717 | 		if arg2 then
00718 | 			if v9 == nil then
00719 | 				arg2 = false
00720 | 			else
00721 | 				arg2 = v9.Turning == "Upright"
00722 | 			end
00723 | 		end
00724 | 		local Turn
00725 | 		if arg2 and v9 ~= nil then


==================================================
MATCH #48
PATH: ReplicatedStorage.Client.UI.Menu.Scene.Viewmodel.Character
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 32297
MATCHING LINES: 51
==================================================

--- LINES 6-33 ---
00006 | local module2 = require("../../../../../Objects/Game/ToolProfile/CharacterVisuals")
00007 | local module3 = require("../../../../../Services/Items/EmoteService")
00008 | local module4 = require("../../../../../Services/Items/CarryPair")
00009 | local module5 = require("../../../../../Services/Asset/RigService")
00010 | local module6 = require("../../../../../Items/Registry")
00011 | local module7 = require("../../../../../Items/RootAuras")
00012 | local module8 = require("../../../../../Items/Skins")
00013 | local module9 = require("../../../../../Shared/Misc/ItemLinks")
00014 | local module10 = require("../../../../../Shared/Misc/TagHandler")
00015 | local module11 = require("../../../../Services/UserData/Inventory")
00016 | local module12 = require("../../../../Services/UserData/Settings")
00017 | local module13 = require("./Items")
00018 | local LocalPlayer = Players.LocalPlayer
00019 | local Character = script.Parent.Assets.Character
00020 | local Types = ReplicatedStorage.Objects.Game.Character.Animations.Types
00021 | local PlayerInfo = ReplicatedStorage.Objects.Game.Character.Client.Generics.Nametags.PlayerInfo
00022 | local freeze = table.freeze({
00023 | 	"CosmeticSlot_1",
00024 | 	"CosmeticSlot_2",
00025 | 	"UnusualSlot",
00026 | 	"CharacterSlot"
00027 | })
00028 | local freeze2 = table.freeze({ "CosmeticSlot_1", "CosmeticSlot_2" })
00029 | local freeze3 = table.freeze({
00030 | 	Character = "CharacterSlot",
00031 | 	Unusual = "UnusualSlot",
00032 | 	Boombox = "BoomboxSlot",
00033 | 	Light = "LightSlot",

--- LINES 187-208 ---
00187 | 		end
00188 | 	end
00189 | 	if WornSkin == nil or not module7.Has(WornSkin) then
00190 | 		WornSkin = nil
00191 | 	end
00192 | 	if table.find(TryGetById.Categories, "Emotes") ~= nil then
00193 | 		return { Held = ID, Aura = WornSkin }
00194 | 	end
00195 | 	if table.find(TryGetById.Categories, "Nametags") ~= nil then
00196 | 		return { Nametag = ID, Aura = WornSkin }
00197 | 	end
00198 | 	local ItemSlotType = module11.GetItemSlotType(ID)
00199 | 	local result = slotFor(ID, ItemSlotType, arg2)
00200 | 	local flag2
00201 | 	if ItemSlotType == nil then
00202 | 		flag2 = false
00203 | 	else
00204 | 		flag2 = table.find(freeze4, ItemSlotType) ~= nil
00205 | 	end
00206 | 	if ItemSlotType == "CarryAnimation" then
00207 | 		return { Carry = ID, Aura = WornSkin }
00208 | 	end

--- LINES 546-654 ---
00546 | 		end
00547 | 	end
00548 | 	local Equipped
00549 | 	if arg2 == nil then
00550 | 		Equipped = nil
00551 | 	else
00552 | 		Equipped = arg2.Equipped
00553 | 	end
00554 | 	local Nametag
00555 | 	if arg2 == nil then
00556 | 		Nametag = nil
00557 | 	else
00558 | 		Nametag = arg2.Nametag
00559 | 	end
00560 | 	local t7 = {}
00561 | 	for v1, v2 in arg1 do
00562 | 		if v2 ~= Equipped and v1 ~= "NametagSlot" then
00563 | 			table.insert(t7, v2)
00564 | 		end
00565 | 	end
00566 | 	if arg4 ~= nil and arg4 ~= Nametag then
00567 | 		table.insert(t7, arg4)
00568 | 	end
00569 | 	local Aura
00570 | 	if arg2 == nil then
00571 | 		Aura = nil
00572 | 	else
00573 | 		Aura = arg2.Aura
00574 | 	end
00575 | 	return {
00576 | 		Cosmetics = t4,
00577 | 		Rig = arg3,
00578 | 		Actions = t5,
00579 | 		ToolSkins = t6,
00580 | 		Boombox = num,
00581 | 		Auras = module7.Collect({ module7.Worn({}, t7, wornSkinOf), Aura == nil and {} or { Aura } })
00582 | 	}
00583 | end
00584 | local function nametagOf(arg1: {[any]: any}, arg2: {[any]: any}?, arg3: {[any]: any}?)
00585 | 	--[[ line: 449 | upvalues: none]]
00586 | 	local Nametag
00587 | 	if arg2 == nil then
00588 | 		Nametag = nil
00589 | 	else
00590 | 		Nametag = arg2.Nametag
00591 | 	end
00592 | 	if Nametag ~= nil then return Nametag end
00593 | 	if arg3 ~= nil and arg3.HidesNametag == true then return nil end
00594 | 	local NametagSlot = arg1.NametagSlot
00595 | 	if NametagSlot ~= nil and NametagSlot ~= 0 then return NametagSlot end
00596 | 	return nil
00597 | end
00598 | local function sorted(arg1: {[any]: any})
00599 | 	--[[ line: 460 | upvalues: none]]
00600 | 	local t4 = {}
00601 | 	for v1, v2 in arg1 do
00602 | 		t4[v1] = tostring(v2)
00603 | 	end
00604 | 	table.sort(t4)
00605 | 	return table.concat(t4, ",")
00606 | end
00607 | function t.Signature(arg1: {[any]: any}?)
00608 | 	--[[ line: 470 | upvalues: (ref) module11, (ref) fittingFor, (ref) wornOf, (ref) lookOf, (ref) LocalPlayer, (ref) sorted, (ref) module7]]
00609 | 	local Loadout = module11.GetLoadout()
00610 | 	local result = fittingFor(arg1, Loadout)
00611 | 	local result2 = wornOf(Loadout, result, arg1)
00612 | 	local Nametag
00613 | 	if result == nil then
00614 | 		Nametag = nil
00615 | 	else
00616 | 		Nametag = result.Nametag
00617 | 	end
00618 | 	if Nametag == nil then
00619 | 		if arg1 == nil or arg1.HidesNametag ~= true then
00620 | 			Nametag = result2.NametagSlot
00621 | 			if Nametag == nil or Nametag == 0 then
00622 | 				Nametag = nil
00623 | 			end
00624 | 		else
00625 | 			Nametag = nil
00626 | 		end
00627 | 	end
00628 | 	local lookOf2 = lookOf
00629 | 	local Rig
00630 | 	if arg1 == nil then
00631 | 		Rig = nil
00632 | 	else
00633 | 		Rig = arg1.Rig
00634 | 	end
00635 | 	if Rig == nil then
00636 | 		if LocalPlayer:GetAttribute("RigType") == "R6" then
00637 | 			Rig = Enum.HumanoidRigType.R6
00638 | 		else
00639 | 			Rig = Enum.HumanoidRigType.R15
00640 | 		end
00641 | 	end
00642 | 	local result3 = lookOf2(result2, result, Rig, Nametag)
00643 | 	local concat = table.concat
00644 | 	local str = "Character"
00645 | 	local Name = result3.Rig.Name
00646 | 	local Cosmetics = sorted(result3.Cosmetics)
00647 | 	local Actions = sorted(result3.Actions)
00648 | 	local ToolSkins = sorted(result3.ToolSkins)
00649 | 	local str2 = tostring(result3.Boombox)
00650 | 	local Auras = module7.Key(result3.Auras)
00651 | 	local Held
00652 | 	if result == nil then
00653 | 		Held = nil
00654 | 	else

--- LINES 674-694 ---
00674 | 		Cosmetics,
00675 | 		Actions,
00676 | 		ToolSkins,
00677 | 		str2,
00678 | 		Auras,
00679 | 		str3,
00680 | 		str4,
00681 | 		tostring(Carry),
00682 | 		(tostring(Nametag))
00683 | 	}
00684 | 	return concat(t4, "|")
00685 | end
00686 | function t.ShownRig(arg1: {[any]: any}?, arg2)
00687 | 	--[[ line: 493 | upvalues: (ref) module12, (ref) module11, (ref) wornOf, (ref) fittingFor, (ref) module6, (ref) module13]]
00688 | 	if arg2 == Enum.HumanoidRigType.R15 and module12.Get("R15Enabled") == false then
00689 | 		arg2 = Enum.HumanoidRigType.R6
00690 | 	end
00691 | 	local Loadout = module11.GetLoadout()
00692 | 	local CharacterSlot = wornOf(Loadout, fittingFor(arg1, Loadout), arg1).CharacterSlot
00693 | 	if CharacterSlot == nil then return arg2 end
00694 | 	local TryGetById = module6.TryGetById(CharacterSlot)


==================================================
MATCH #49
PATH: ReplicatedStorage.Client.UI.Menu.Pages.Shop.Catalog.Layout
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 20768
MATCHING LINES: 6
==================================================

--- LINES 9-31 ---
00009 | local v1 = nil
00010 | local str7 = "Usables"
00011 | local str8 = "Usables"
00012 | local v2 = nil
00013 | local str9 = "Perks"
00014 | local str10 = "Perks"
00015 | local str11 = "Perks"
00016 | local v3 = nil
00017 | local str12 = "Nametags"
00018 | local str13 = "Nametags"
00019 | local str14 = "Nametags"
00020 | local v4 = nil
00021 | local str15 = "Emotes"
00022 | local str16 = "Emotes"
00023 | local str17 = "Emotes"
00024 | local v5 = nil
00025 | local str18 = "CarryAnimations"
00026 | local str19 = "Carries"
00027 | local str20 = "Carry Animations"
00028 | local v6 = nil
00029 | local str21 = "Boombox"
00030 | local str22 = "Boombox"
00031 | local str23 = "Boombox Player"

--- LINES 358-395 ---
00358 | 		end
00359 | 		return (sorted(t7))
00360 | 	end
00361 | 	fn7 = function(arg1: {[any]: any}, arg2: string)
00362 | 		--[[ line: 179 | upvalues: (ref) section, (ref) str10, (ref) str11, (copy) Perks, (ref) fn6, (ref) v3]]
00363 | 		return (section(str10, str11, Perks, fn6(arg1), arg2, v3))
00364 | 	end
00365 | end
00366 | local Nametags = Colors.Nametags
00367 | local function fn8(arg1: string)
00368 | 	--[[ line: 99 | upvalues: (ref) Stock, (ref) str12]]
00369 | 	return Stock.InCategory(arg1, str12)
00370 | end
00371 | local function fn9()
00372 | 	--[[ line: 87 | upvalues: (ref) Stock, (ref) fn8, (ref) sorted]]
00373 | 	local t7 = {}
00374 | 	for v8, v9 in Stock.All() do
00375 | 		if v9.AppearsIn == "Shop" and fn8(v8, v9) then
00376 | 			table.insert(t7, v8)
00377 | 		end
00378 | 	end
00379 | 	return (sorted(t7))
00380 | end
00381 | t6.Sections = { fn7, function(arg1: {[any]: any}, arg2: string)
00382 | 		--[[ line: 179 | upvalues: (ref) section, (ref) str13, (ref) str14, (copy) Nametags, (ref) fn9, (ref) v4]]
00383 | 		return (section(str13, str14, Nametags, fn9(arg1), arg2, v4))
00384 | 	end }
00385 | local t7 = { Name = "Animations", Sections = 0 }
00386 | local Emotes = Colors.Emotes
00387 | local function fn10(arg1: string)
00388 | 	--[[ line: 99 | upvalues: (ref) Stock, (ref) str15]]
00389 | 	return Stock.InCategory(arg1, str15)
00390 | end
00391 | local function fn11()
00392 | 	--[[ line: 87 | upvalues: (ref) Stock, (ref) fn10, (ref) sorted]]
00393 | 	local t8 = {}
00394 | 	for v8, v9 in Stock.All() do
00395 | 		if v9.AppearsIn == "Shop" and fn10(v8, v9) then


==================================================
MATCH #50
PATH: ReplicatedStorage.Client.UI.Menu.Pages.Shop.Catalog.Listings
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 16181
MATCHING LINES: 1
==================================================

--- LINES 28-48 ---
00028 | 	"Tickets",
00029 | 	"Vouchers"
00030 | }
00031 | local t2 = {
00032 | 	{ Category = "Cosmetics", Name = "Cosmetic" },
00033 | 	{ Category = "Skins", Name = "Skin" },
00034 | 	{ Category = "Emotes", Name = "Emote" },
00035 | 	{ Category = "CarryAnimations", Name = "Carry" },
00036 | 	{ Category = "Nametags", Name = "Nametag" }
00037 | }
00038 | local t3 = {}
00039 | local function currencyLook(arg1: string)
00040 | 	--[[ line: 64 | upvalues: (ref) module15, (ref) module5, (ref) color3]]
00041 | 	if arg1 == "Robux" then
00042 | 		return module15.RobuxIcon, module15.Robux, module15.RobuxGlyph, nil
00043 | 	end
00044 | 	local value = module5[arg1]
00045 | 	return value.Icon or "", value.Color or color3, nil, value.IconScale
00046 | end
00047 | local function currencyOf(arg1: string)
00048 | 	--[[ line: 73 | upvalues: (ref) module10, (ref) module2, (ref) module5]]


==================================================
MATCH #51
PATH: ReplicatedStorage.Client.UI.Menu.Pages.Inventory.Slots
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 8596
MATCHING LINES: 1
==================================================

--- LINES 94-114 ---
00094 | 	return t3
00095 | end
00096 | local function character()
00097 | 	--[[ line: 139 | upvalues: (ref) equip, (ref) freeze2]]
00098 | 	return {
00099 | 		equip("PerkSlot_1", "PerkSlot_1", "Perk", "Perk Slot", "Left"),
00100 | 		equip("PerkSlot_2", "PerkSlot_2", "Perk", "Perk Slot", "Left"),
00101 | 		equip("CarryAnimationSlot", "CarryAnimationSlot", "CarryAnimation", "Carry Slot", "Right", { Preview = "TryOn" }),
00102 | 		equip("NametagSlot", "NametagSlot", "Nametag", "Nametag Slot", "Right", freeze2)
00103 | 	}
00104 | end
00105 | local function cosmetics()
00106 | 	--[[ line: 150 | upvalues: (ref) equip]]
00107 | 	return {
00108 | 		equip("CosmeticSlot_1", "CosmeticSlot_1", "Cosmetic", "Cosmetic Slot", "Left"),
00109 | 		equip("CosmeticSlot_2", "CosmeticSlot_2", "Cosmetic", "Cosmetic Slot", "Left"),
00110 | 		equip("CharacterSlot", "CharacterSlot", "Character", "Character Slot", "Right"),
00111 | 		equip("UnusualSlot", "UnusualSlot", "Unusual", "Unusual Slot", "Right", { Filter = "NoAuras" })
00112 | 	}
00113 | end
00114 | local function emotes()


==================================================
MATCH #52
PATH: ReplicatedStorage.Client.UI.Menu.Pages.Inventory.Picker
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 26312
MATCHING LINES: 3
==================================================

--- LINES 43-80 ---
00043 | 	Utilities = "Equipment",
00044 | 	Power = "Equipment",
00045 | 	Consumables = "Usables",
00046 | 	Deployables = "Usables"
00047 | })
00048 | local freeze3 = table.freeze({
00049 | 	Perk = "Perks",
00050 | 	CarryAnimation = "Carries",
00051 | 	Nametag = "Nametags",
00052 | 	Emote = "Emotes",
00053 | 	Boombox = "Music"
00054 | })
00055 | local freeze4 = table.freeze({
00056 | 	Equipment = "Equipment",
00057 | 	Usables = "Equipment",
00058 | 	Perks = "Character",
00059 | 	Nametags = "Character",
00060 | 	Emotes = "Animations",
00061 | 	Carries = "Animations",
00062 | 	Music = "Boombox",
00063 | 	Auras = "Auras"
00064 | })
00065 | local freeze5 = table.freeze({
00066 | 	Perk = "Perks",
00067 | 	CarryAnimation = "Carry Animations",
00068 | 	Nametag = "Nametags",
00069 | 	Emote = "Emotes",
00070 | 	Cosmetic = "Cosmetics",
00071 | 	Character = "Characters",
00072 | 	Unusual = "Unusuals",
00073 | 	Boombox = "Boomboxes"
00074 | })
00075 | local freeze6 = table.freeze({ IsOwned = false, IsLocked = false, IsAffordable = true })
00076 | local t = {}
00077 | local v1, result, v2 = nil
00078 | local color3_2 = Color3.new(1, 1, 1)
00079 | local str = ""
00080 | local str2 = ""


==================================================
MATCH #53
PATH: ReplicatedStorage.Client.UI.Style.Sections
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1747
MATCHING LINES: 1
==================================================

--- LINES 9-29 ---
00009 | 	Event = Color3.fromRGB(232, 178, 64),
00010 | 	Picks = Color3.fromRGB(72, 193, 54),
00011 | 	Passes = color3,
00012 | 	Codes = Color3.fromRGB(123, 141, 220),
00013 | 	Equipment = Color3.fromRGB(110, 134, 230),
00014 | 	Usables = Color3.fromRGB(95, 189, 98),
00015 | 	Perks = Color3.fromRGB(208, 172, 109),
00016 | 	Carries = Color3.fromRGB(119, 141, 203),
00017 | 	Nametags = Color3.fromRGB(226, 186, 60),
00018 | 	Emotes = Color3.fromRGB(214, 120, 170),
00019 | 	Music = Color3.fromRGB(226, 98, 98),
00020 | 	Skins = Color3.fromRGB(104, 178, 102),
00021 | 	ItemSkins = Color3.fromRGB(91, 141, 239),
00022 | 	Auras = Color3.fromRGB(96, 150, 216),
00023 | 	Tokens = Color3.fromRGB(88, 186, 70),
00024 | 	Points = Color3.fromRGB(140, 140, 150),
00025 | 	Donations = Color3.fromRGB(240, 150, 90),
00026 | 	Vouchers = Color3.fromRGB(214, 150, 84),
00027 | 	Ads = module.Ad
00028 | })
00029 | t.Categories = table.freeze({


==================================================
MATCH #54
PATH: ReplicatedStorage.Client.UI.Modals.SettingsPanel.Catalog
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3478
MATCHING LINES: 1
==================================================

--- LINES 87-107 ---
00087 | 		Color = Color3.fromRGB(160, 107, 232),
00088 | 		Sections = table.freeze({ table.freeze({ Title = "GRAPHICS", Entries = table.freeze({
00089 | 					{ Setting = "LowGraphics", Label = "Low graphics", Note = "Turns off materials" },
00090 | 					{ Setting = "MapShadows", Label = "Map shadows", Note = "Lights cast shadows" },
00091 | 					{ Setting = "NextbotVignette", Label = "Nextbot vignette", Note = "Screen effect near a nextbot" }
00092 | 				}) }), table.freeze({ Title = "PLAYERS", Entries = table.freeze({
00093 | 					{ Setting = "Ragdolls", Label = "Ragdolls", Note = nil },
00094 | 					{ Setting = "R15Enabled", Label = "R15 avatars", Note = "Players show as R6 when off" },
00095 | 					{ Setting = "AnimatedTags", Label = "Animated tags", Note = "Nametag effects" }
00096 | 				}) }), section("INTERFACE", {{ Setting = "ReducedMotion", Label = "Reduce motion", Note = "Calmer menu animations" }}) })
00097 | 	}), table.freeze({
00098 | 		Name = "GAMEPLAY",
00099 | 		Title = "GAMEPLAY SETTINGS",
00100 | 		Color = Color3.fromRGB(95, 192, 74),
00101 | 		Sections = table.freeze({ table.freeze({ Title = "CAMERA", Entries = table.freeze({
00102 | 					{ Setting = "FOV", Label = "Field of view", Step = 1 },
00103 | 					{ Setting = "Viewbob", Label = "Viewbob", Note = "Your camera moves as you do" },
00104 | 					{ Setting = "SprintViewmodel", Label = "Sprint viewmodel", Note = "First person sprint animation" },
00105 | 					{ Setting = "LegacyCamera", Label = "Legacy camera", Note = "The pre-Overhaul camera" },
00106 | 					{ Setting = "POVScroll", Label = "POV scroll", Note = "Scroll wheel switches view" }
00107 | 				}) }), section("PLAYERS", {{ Setting = "CanBeCarried", Label = "Can be carried", Note = "Others can carry you" }}) })


==================================================
MATCH #55
PATH: ReplicatedStorage.Client.UI.Modals.SettingsPanel.ShopOptions
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3450
MATCHING LINES: 1
==================================================

--- LINES 9-29 ---
00009 | 	{ Label = "R6", Rig = Enum.HumanoidRigType.R6 }
00010 | }
00011 | local t2 = {
00012 | 	{ Label = "ACCESSORIES", Kind = "Accessories" },
00013 | 	{ Label = "UNUSUAL", Kind = "Aura" },
00014 | 	{ Label = "CHARACTER", Kind = "Character" },
00015 | 	{ Label = "BOOMBOX", Kind = "Boombox" },
00016 | 	{ Label = "HEADGEAR", Kind = "Headgear" },
00017 | 	{ Label = "NAMETAG", Kind = "Nametag" }
00018 | }
00019 | local t3 = {}
00020 | local function bodyOption(arg1: {[any]: any}, arg2: (...any) -> ...any)
00021 | 	--[[ line: 55 | upvalues: (ref) module]]
00022 | 	return {
00023 | 		Label = arg1.Label,
00024 | 		IsPicked = function()
00025 | 			--[[ line: 58 | upvalues: (ref) module, (copy) arg1]]
00026 | 			local ChosenRig = module.GetChosenRig()
00027 | 			local Rig = ChosenRig or module.GetAvatarRig()
00028 | 			local ShownRig = module.ShownRig(Rig)
00029 | 			if ShownRig == Rig then


==================================================
MATCH #56
PATH: ReplicatedStorage.Config.Player.Loadout
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1187
MATCHING LINES: 2
==================================================

--- LINES 1-34 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | local t = {
00004 | 	CosmeticSlot_1 = "Cosmetic",
00005 | 	CosmeticSlot_2 = "Cosmetic",
00006 | 	CharacterSlot = "Character",
00007 | 	UnusualSlot = "Unusual",
00008 | 	NametagSlot = "Nametag",
00009 | 	BoomboxSlot = "Boombox",
00010 | 	CarryAnimationSlot = "CarryAnimation",
00011 | 	PerkSlot_1 = "Perk",
00012 | 	PerkSlot_2 = "Perk",
00013 | 	LightSlot = "Light",
00014 | 	UtilitySlot = "Utility",
00015 | 	PowerSlot = "Power"
00016 | }
00017 | local t2 = {
00018 | 	CosmeticSlot_1 = 1,
00019 | 	CosmeticSlot_2 = 2,
00020 | 	CharacterSlot = 3,
00021 | 	UnusualSlot = 4,
00022 | 	NametagSlot = 5,
00023 | 	BoomboxSlot = 6,
00024 | 	CarryAnimationSlot = 7,
00025 | 	PerkSlot_1 = 8,
00026 | 	PerkSlot_2 = 9,
00027 | 	LightSlot = 10,
00028 | 	UtilitySlot = 11,
00029 | 	PowerSlot = 12
00030 | }
00031 | local t3 = {}
00032 | for i = 1, 12 do
00033 | 	t[("EmoteSlot_%*"):format(i)] = "Emote"
00034 | 	t2[("EmoteSlot_%*"):format(i)] = i + 12


==================================================
MATCH #57
PATH: ReplicatedStorage.Items.BaseItems.Nametags.Blue
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 346
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Shop",
00009 | 		Currency = "Tokens",
00010 | 		Price = 1000,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #58
PATH: ReplicatedStorage.Items.BaseItems.Nametags.Green
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 343
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = nil, Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Shop",
00009 | 		Currency = "Tokens",
00010 | 		Price = 1000,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #59
PATH: ReplicatedStorage.Items.BaseItems.Nametags.Red
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 344
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Shop",
00009 | 		Currency = "Tokens",
00010 | 		Price = 1000,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #60
PATH: ReplicatedStorage.Items.BaseItems.Nametags.Orange
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 350
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Shop",
00009 | 		Currency = "Tokens",
00010 | 		Price = 1000,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #61
PATH: ReplicatedStorage.Items.BaseItems.Nametags.Gold
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2035
MATCHING LINES: 1
==================================================

--- LINES 41-50 ---
00041 | 			{ ImageRectOffset = Vector2.new(764, 510), ImageRectSize = vector2 },
00042 | 			{ ImageRectOffset = Vector2.new(0, 764), ImageRectSize = vector2 },
00043 | 			{ ImageRectOffset = Vector2.new(253, 764), ImageRectSize = vector2 },
00044 | 			{ ImageRectOffset = Vector2.new(510, 764), ImageRectSize = vector2 },
00045 | 			{ ImageRectOffset = Vector2.new(764, 764), ImageRectSize = vector2 },
00046 | 			Time = 0.0625
00047 | 		}
00048 | 	}},
00049 | 	EquipInfo = { SlotType = "Nametag" }
00050 | }


==================================================
MATCH #62
PATH: ReplicatedStorage.Items.BaseItems.Nametags.Gold.Nametag.Script
CLASS: Script
SOURCE TYPE: Decompile
SOURCE SIZE: 637
MATCHING LINES: 2
==================================================

--- LINES 1-13 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | function tween(arg1, arg2, arg3, arg4, arg5, arg6)
00004 | 	--[[ line: 1 | upvalues: none]]
00005 | 	local tweenInfo = TweenInfo.new(arg3, arg4, arg5, 0, arg6, 0)
00006 | 	game:GetService("TweenService"):Create(arg1, tweenInfo, arg2):Play()
00007 | end
00008 | while script ~= nil and (script.Parent ~= nil and script.Parent.Parent ~= nil) do
00009 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, -1) }, 1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00010 | 	wait(3)
00011 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, 1) }, 1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00012 | 	wait(3)
00013 | end


==================================================
MATCH #63
PATH: ReplicatedStorage.Items.BaseItems.Nametags.BrightRed
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 348
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Shop",
00009 | 		Currency = "Tokens",
00010 | 		Price = 1200,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #64
PATH: ReplicatedStorage.Items.BaseItems.Nametags.BrightBlue
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 349
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Shop",
00009 | 		Currency = "Tokens",
00010 | 		Price = 1200,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #65
PATH: ReplicatedStorage.Items.BaseItems.Nametags.BrightYellow
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 351
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Shop",
00009 | 		Currency = "Tokens",
00010 | 		Price = 1200,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #66
PATH: ReplicatedStorage.Items.BaseItems.Nametags.Pink
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 346
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Shop",
00009 | 		Currency = "Tokens",
00010 | 		Price = 1000,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #67
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.Rainbow
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 403
MATCHING LINES: 1
==================================================

--- LINES 5-15 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 250,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	CosmeticInfo = { Exotic = true }
00015 | }


==================================================
MATCH #68
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.PurpleLuminescence
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 388
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 58,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #69
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.RedLuminescence
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 378
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 40,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #70
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.Nightfall
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 346
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 40,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #71
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.HeatMeter
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 357
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 45,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #72
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.Ice
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 342
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 50,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #73
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.Void
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 389
MATCHING LINES: 1
==================================================

--- LINES 5-15 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 200,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	CosmeticInfo = { Exotic = true }
00015 | }


==================================================
MATCH #74
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.Bioluminescent
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 355
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 60,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #75
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.NightVision
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 362
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 28,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #76
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.Mars
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 346
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 30,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #77
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.Rave
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 361
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 100,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #78
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.BananaCo
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 381
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 28,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #79
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.Prism
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 353
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 60,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #80
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.SakuraTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1477
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 60,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Emitter",
00017 | 			Rate = 3,
00018 | 			FadeInTime = 0.35,
00019 | 			BeginFading = 0.75,
00020 | 			Color = Color3.fromRGB(255, 205, 219),
00021 | 			Lifetime = 1.25,
00022 | 			Size = UDim2.fromScale(0.25, 0.25),
00023 | 			ScaleRange = Vector2.new(0.3, 0.3),
00024 | 			RotationSpeed = 50,
00025 | 			SpriteAtlas = "rbxassetid://99095372217763",


==================================================
MATCH #81
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.CumulusClouds
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1643
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Normal", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "DailyShop",
00010 | 		Currency = "Points",
00011 | 		Price = 50,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {{
00016 | 		Type = "Emitter",
00017 | 		Rate = 0.6,
00018 | 		FadeInTime = 0.5,
00019 | 		BeginFading = 3,
00020 | 		Speed = 0.003,
00021 | 		SpawnRangeOffset = Vector2.new(0.1, 0.1),
00022 | 		SpawnRange = Vector2.new(0.2, 0.2),
00023 | 		DirectionMin = Vector2.new(0, 0),
00024 | 		DirectionMax = Vector2.new(1, 0),
00025 | 		Lifetime = 5,
00026 | 		RotationSpeed = 0,


==================================================
MATCH #82
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.StickerTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1581
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Normal", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "DailyShop",
00010 | 		Currency = "Points",
00011 | 		Price = 60,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {{
00016 | 		Type = "Emitter",
00017 | 		Rate = 3,
00018 | 		FadeInTime = 0.5,
00019 | 		BeginFading = 1.5,
00020 | 		Speed = 0.001,
00021 | 		Lifetime = 3,
00022 | 		RotationSpeed = 40,
00023 | 		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.5, 0.6), NumberSequenceKeypoint.new(1, 0.3) }),
00024 | 		RotationMin = 0,
00025 | 		RotationMax = 0,
00026 | 		RelativeToVelocityAcceleration = Vector2.new(0, -0.2),


==================================================
MATCH #83
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.SpringFlowers
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1748
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Normal", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "DailyShop",
00010 | 		Currency = "Points",
00011 | 		Price = 50,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {{
00016 | 		Type = "Emitter",
00017 | 		Rate = 3,
00018 | 		FadeInTime = 0.5,
00019 | 		BeginFading = 1.5,
00020 | 		Speed = 0.01,
00021 | 		SpawnRangeOffset = Vector2.new(0.5, 0.1),
00022 | 		SpawnRange = Vector2.new(1, 0.1),
00023 | 		DirectionMin = Vector2.new(-0.2, 0),
00024 | 		DirectionMax = Vector2.new(0.2, 1),
00025 | 		ScaleRange = Vector2.new(0.05, 1),
00026 | 		Lifetime = 2,


==================================================
MATCH #84
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.NorthernLightsTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1494
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 80,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {{
00015 | 		Type = "Beam",
00016 | 		Transparency = NumberSequence.new({
00017 | 			NumberSequenceKeypoint.new(0, 1),
00018 | 			NumberSequenceKeypoint.new(0.172, 0.969),
00019 | 			NumberSequenceKeypoint.new(0.246, 0.725),
00020 | 			NumberSequenceKeypoint.new(0.341, 0.669),
00021 | 			NumberSequenceKeypoint.new(0.423, 0.919),
00022 | 			NumberSequenceKeypoint.new(0.505, 0.663),
00023 | 			NumberSequenceKeypoint.new(0.626, 0.831),
00024 | 			NumberSequenceKeypoint.new(0.689, 0.587),
00025 | 			NumberSequenceKeypoint.new(0.738, 0.881),


==================================================
MATCH #85
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.SerenadingCerulean
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2454
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Normal", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "DailyShop",
00010 | 		Currency = "Points",
00011 | 		Price = 70,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Emitter",
00018 | 			Rate = 3,
00019 | 			FadeInTime = 0.5,
00020 | 			BeginFading = 1.5,
00021 | 			Speed = 0.001,
00022 | 			Lifetime = 2,
00023 | 			RotationSpeed = 20,
00024 | 			Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.6), NumberSequenceKeypoint.new(1, 0.1) }),
00025 | 			Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 122, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 122, 255)) }),
00026 | 			ZIndex = 4,


==================================================
MATCH #86
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.ShamrockStickers
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 875
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Normal", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "DailyShop",
00010 | 		Currency = "Points",
00011 | 		Price = 60,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {{
00016 | 		Type = "Emitter",
00017 | 		Rate = 3,
00018 | 		FadeInTime = 0.5,
00019 | 		BeginFading = 1.5,
00020 | 		Speed = 0.003,
00021 | 		DirectionMin = Vector2.new(-1, -1),
00022 | 		DirectionMax = Vector2.new(1, 1),
00023 | 		Lifetime = 2,
00024 | 		RotationSpeed = 50,
00025 | 		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(0.3, 0.6), NumberSequenceKeypoint.new(1, 0.3) }),
00026 | 		RelativeToVelocityAcceleration = Vector2.new(0, -0.1),


==================================================
MATCH #87
PATH: ReplicatedStorage.Items.ItemPacks.Base.DailyShop.Nametags.SunsetRodeo
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 849
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Normal", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 60,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {{
00015 | 		Type = "Beam",
00016 | 		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }),
00017 | 		Color = Color3.fromRGB(255, 255, 255),
00018 | 		Speed = 0.3,
00019 | 		Flip = true,
00020 | 		Texture = "rbxassetid://96956443916466",
00021 | 		AnchorPoint = Vector2.new(0.5, 0.5),
00022 | 		Position = UDim2.fromScale(0.5, 0.4),
00023 | 		TextureLength = 1,
00024 | 		ZIndex = 2,
00025 | 		AspectRatio = 1.8,


==================================================
MATCH #88
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.GlowingHazeTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 358
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Tokens",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #89
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.GlowingHazeTag.Nametag.Script
CLASS: Script
SOURCE TYPE: Decompile
SOURCE SIZE: 637
MATCHING LINES: 2
==================================================

--- LINES 1-13 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | function tween(arg1, arg2, arg3, arg4, arg5, arg6)
00004 | 	--[[ line: 1 | upvalues: none]]
00005 | 	local tweenInfo = TweenInfo.new(arg3, arg4, arg5, 0, arg6, 0)
00006 | 	game:GetService("TweenService"):Create(arg1, tweenInfo, arg2):Play()
00007 | end
00008 | while script ~= nil and (script.Parent ~= nil and script.Parent.Parent ~= nil) do
00009 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, -1) }, 3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00010 | 	wait(2.5)
00011 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, 1) }, 3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00012 | 	wait(2.5)
00013 | end


==================================================
MATCH #90
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.Nitro
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 362
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Tokens",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #91
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.AnimatedRainbow
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 339
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Tokens",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #92
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.AnimatedRainbow.Nametag.Script
CLASS: Script
SOURCE TYPE: Decompile
SOURCE SIZE: 647
MATCHING LINES: 3
==================================================

--- LINES 1-13 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | function tween(arg1, arg2, arg3, arg4, arg5, _)
00004 | 	--[[ line: 1 | upvalues: none]]
00005 | 	local tweenInfo = TweenInfo.new(arg3, arg4, arg5, 0, false, 0)
00006 | 	game:GetService("TweenService"):Create(arg1, tweenInfo, arg2):Play()
00007 | end
00008 | while script ~= nil and (script.Parent ~= nil and script.Parent.Parent ~= nil) do
00009 | 	tween(script.Parent.NametagUnder.UIGradient, { Rotation = 0 }, 2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00010 | 	tween(script.Parent.NametagUnder.UIGradient, { Rotation = 360 }, 2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00011 | 	wait(2)
00012 | 	script.Parent.NametagUnder.UIGradient.Rotation = 0
00013 | end


==================================================
MATCH #93
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.StrobeLightTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 370
MATCHING LINES: 1
==================================================

--- LINES 5-14 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Tokens",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" }
00014 | }


==================================================
MATCH #94
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.StrobeLightTag.Nametag.Script
CLASS: Script
SOURCE TYPE: Decompile
SOURCE SIZE: 641
MATCHING LINES: 2
==================================================

--- LINES 1-13 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | function tween(arg1, arg2, arg3, arg4, arg5, arg6)
00004 | 	--[[ line: 1 | upvalues: none]]
00005 | 	local tweenInfo = TweenInfo.new(arg3, arg4, arg5, 0, arg6, 0)
00006 | 	game:GetService("TweenService"):Create(arg1, tweenInfo, arg2):Play()
00007 | end
00008 | while script ~= nil and (script.Parent ~= nil and script.Parent.Parent ~= nil) do
00009 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, -1) }, 0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00010 | 	wait(0.2)
00011 | 	tween(script.Parent.NametagUnder.UIGradient, { Offset = Vector2.new(0, 1) }, 0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, false)
00012 | 	wait(0.2)
00013 | end


==================================================
MATCH #95
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.ContributorTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1930
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Special", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "None",
00010 | 		Currency = "Tokens",
00011 | 		Price = nil,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {{
00016 | 		Type = "Emitter",
00017 | 		Rate = 2,
00018 | 		FadeInTime = 0.2,
00019 | 		BeginFading = 0.6,
00020 | 		Lifetime = 2,
00021 | 		RotationMin = 0,
00022 | 		RotationMax = 0,
00023 | 		Size = UDim2.fromScale(0.5, 0.5),
00024 | 		RelativeToVelocityAcceleration = Vector2.new(0, -0.6),
00025 | 		ScaleRange = Vector2.new(0.5, 0.5),
00026 | 		SpriteAtlas = "rbxassetid://103023231382405",


==================================================
MATCH #96
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.BoboTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 653
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Points",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {{
00015 | 		Type = "Emitter",
00016 | 		Rate = 1,
00017 | 		FadeInTime = 0.5,
00018 | 		BeginFading = 2.5,
00019 | 		Lifetime = 4,
00020 | 		RotationMin = 0,
00021 | 		RotationMax = 0,
00022 | 		Size = UDim2.fromScale(0.3, 0.3),
00023 | 		RelativeToVelocityAcceleration = Vector2.new(0, -0.2),
00024 | 		ScaleRange = Vector2.new(0.5, 0.05),
00025 | 		SpriteAtlas = "rbxassetid://8083861836"


==================================================
MATCH #97
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.CatJardTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1680
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Points",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {{
00015 | 		Type = "Emitter",
00016 | 		Rate = 1,
00017 | 		FadeInTime = 0.5,
00018 | 		BeginFading = 2.5,
00019 | 		Lifetime = 4,
00020 | 		RotationMin = 0,
00021 | 		RotationMax = 0,
00022 | 		Size = UDim2.fromScale(0.3, 0.3),
00023 | 		RelativeToVelocityAcceleration = Vector2.new(0, -0.2),
00024 | 		ScaleRange = Vector2.new(0.5, 0.05),
00025 | 		SpriteAtlas = "rbxassetid://135128937006283",


==================================================
MATCH #98
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.lotsOfEffects
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 360
MATCHING LINES: 1
==================================================

--- LINES 5-15 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Points",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {}
00015 | }


==================================================
MATCH #99
PATH: ReplicatedStorage.Items.ItemPacks.Base.Special.Nametags.TesterTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2485
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Special", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "None",
00010 | 		Currency = "Tokens",
00011 | 		Price = nil,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Emitter",
00018 | 			Rate = 4,
00019 | 			FadeInTime = 0.05,
00020 | 			BeginFading = 1.95,
00021 | 			Color = Color3.fromRGB(139, 116, 255),
00022 | 			Lifetime = 2,
00023 | 			SpawnRange = Vector2.new(1.1, 0.6),
00024 | 			Size = NumberSequence.new({
00025 | 				NumberSequenceKeypoint.new(0, 0),
00026 | 				NumberSequenceKeypoint.new(0.132, 0),


==================================================
MATCH #100
PATH: ReplicatedStorage.Items.ItemPacks.Base.Debug.Nametags.YoutubeContentCreatorTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2669
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil, Rarity = "Exotic" },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Points",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.0972, 1),
00020 | 				NumberSequenceKeypoint.new(0.253, 0),
00021 | 				NumberSequenceKeypoint.new(0.841, 0),
00022 | 				NumberSequenceKeypoint.new(0.894, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(255, 37, 37),


==================================================
MATCH #101
PATH: ReplicatedStorage.Items.ItemPacks.Base.Debug.Nametags.TwitchContentCreatorTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2676
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil, Rarity = "Exotic" },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Points",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.0972, 1),
00020 | 				NumberSequenceKeypoint.new(0.253, 0),
00021 | 				NumberSequenceKeypoint.new(0.841, 0),
00022 | 				NumberSequenceKeypoint.new(0.894, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(125, 32, 255),


==================================================
MATCH #102
PATH: ReplicatedStorage.Items.ItemPacks.Base.Debug.Nametags.TiktokContentCreatorTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2676
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Special", Overview = nil, Rarity = "Exotic" },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Points",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.0972, 1),
00020 | 				NumberSequenceKeypoint.new(0.253, 0),
00021 | 				NumberSequenceKeypoint.new(0.841, 0),
00022 | 				NumberSequenceKeypoint.new(0.894, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(94, 94, 94),


==================================================
MATCH #103
PATH: ReplicatedStorage.Items.ItemPacks.Base.ForsakenCollabUpdate.Nametags.GubbyTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1333
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Normal", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "DailyShop",
00010 | 		Currency = "Points",
00011 | 		Price = 30,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.181, 1),
00021 | 				NumberSequenceKeypoint.new(0.301, 0),
00022 | 				NumberSequenceKeypoint.new(0.694, 0),
00023 | 				NumberSequenceKeypoint.new(0.858, 1),
00024 | 				NumberSequenceKeypoint.new(1, 1)
00025 | 			}),
00026 | 			Color = Color3.fromRGB(172, 190, 255),


==================================================
MATCH #104
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.EclipseSet.Nametags.LunarEclipseTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1971
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.0843, 1),
00020 | 				NumberSequenceKeypoint.new(0.5, 0),
00021 | 				NumberSequenceKeypoint.new(0.906, 1),
00022 | 				NumberSequenceKeypoint.new(1, 1)
00023 | 			}),
00024 | 			Color = Color3.fromRGB(221, 221, 255),
00025 | 			Speed = 0.05,


==================================================
MATCH #105
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.EclipseSet.Nametags.SolarEclipseTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1968
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.0843, 1),
00020 | 				NumberSequenceKeypoint.new(0.5, 0),
00021 | 				NumberSequenceKeypoint.new(0.906, 1),
00022 | 				NumberSequenceKeypoint.new(1, 1)
00023 | 			}),
00024 | 			Color = Color3.fromRGB(255, 101, 29),
00025 | 			Speed = 0.05,


==================================================
MATCH #106
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.DogSet.Nametags.FrostyDoggoTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2211
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.0497, 1),
00021 | 				NumberSequenceKeypoint.new(0.141, 0.896),
00022 | 				NumberSequenceKeypoint.new(0.383, 0.0328),
00023 | 				NumberSequenceKeypoint.new(0.615, 0),
00024 | 				NumberSequenceKeypoint.new(0.863, 0.907),
00025 | 				NumberSequenceKeypoint.new(0.954, 1),
00026 | 				NumberSequenceKeypoint.new(1, 1)


==================================================
MATCH #107
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.DogSet.Nametags.CandyDoggoTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2183
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.0497, 1),
00020 | 				NumberSequenceKeypoint.new(0.141, 0.896),
00021 | 				NumberSequenceKeypoint.new(0.383, 0.0328),
00022 | 				NumberSequenceKeypoint.new(0.615, 0),
00023 | 				NumberSequenceKeypoint.new(0.863, 0.907),
00024 | 				NumberSequenceKeypoint.new(0.954, 1),
00025 | 				NumberSequenceKeypoint.new(1, 1)


==================================================
MATCH #108
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.Cats.Nametags.CatPawTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3647
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "None",
00010 | 		Currency = "Tokens",
00011 | 		Price = 999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.0614, 1),
00021 | 				NumberSequenceKeypoint.new(0.207, 0),
00022 | 				NumberSequenceKeypoint.new(0.792, 0),
00023 | 				NumberSequenceKeypoint.new(0.95, 1),
00024 | 				NumberSequenceKeypoint.new(1, 1)
00025 | 			}),
00026 | 			Color = Color3.fromRGB(209, 103, 255),


==================================================
MATCH #109
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.Animals.Nametags.CapybaraTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2380
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	AppearanceInfo = { Name = "Capybara Tag", Desc = "poop tag", Creator = "SnowyClown0" },
00006 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.181, 1),
00020 | 				NumberSequenceKeypoint.new(0.301, 0),
00021 | 				NumberSequenceKeypoint.new(0.694, 0),
00022 | 				NumberSequenceKeypoint.new(0.858, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(255, 255, 255),


==================================================
MATCH #110
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.Animals.Nametags.FrogTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1864
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	AppearanceInfo = { Name = "Frog Tag", Desc = "ribbit ribbit :3", Creator = "SnowyClown0" },
00006 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.181, 1),
00020 | 				NumberSequenceKeypoint.new(0.301, 0),
00021 | 				NumberSequenceKeypoint.new(0.694, 0),
00022 | 				NumberSequenceKeypoint.new(0.858, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(149, 255, 156)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(192, 255, 156)), ColorSequenceKeypoint.new(1, Color3.fromRGB(149, 255, 156)) }),


==================================================
MATCH #111
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.Animals.Nametags.AxolotlTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1182
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	AppearanceInfo = { Name = "Axolotl Tag", Desc = "i dont even know what sound axolotls make, but hey take this cute pink tag", Creator = "SnowyClown0" },
00006 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {{
00015 | 		Type = "Beam",
00016 | 		Transparency = NumberSequence.new({
00017 | 			NumberSequenceKeypoint.new(0, 1),
00018 | 			NumberSequenceKeypoint.new(0.181, 1),
00019 | 			NumberSequenceKeypoint.new(0.301, 0),
00020 | 			NumberSequenceKeypoint.new(0.694, 0),
00021 | 			NumberSequenceKeypoint.new(0.858, 1),
00022 | 			NumberSequenceKeypoint.new(1, 1)
00023 | 		}),
00024 | 		Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 130, 157)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 181, 214)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 130, 157)) }),
00025 | 		Speed = 0.1,


==================================================
MATCH #112
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.LunarNewYearSet.Nametags.KoiTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2355
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.185, 1),
00020 | 				NumberSequenceKeypoint.new(0.266, 0),
00021 | 				NumberSequenceKeypoint.new(0.731, 0),
00022 | 				NumberSequenceKeypoint.new(0.827, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(255, 255, 255),


==================================================
MATCH #113
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.LunarNewYearSet.Nametags.LanternTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2419
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.185, 1),
00020 | 				NumberSequenceKeypoint.new(0.266, 0),
00021 | 				NumberSequenceKeypoint.new(0.731, 0),
00022 | 				NumberSequenceKeypoint.new(0.827, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(255, 255, 255),


==================================================
MATCH #114
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.Unorganized.OldRoblox.Nametags.TixpaloozaTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1594
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "None",
00010 | 		Currency = "Tokens",
00011 | 		Price = 999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.181, 1),
00021 | 				NumberSequenceKeypoint.new(0.297, 0.363),
00022 | 				NumberSequenceKeypoint.new(0.65, 0.381),
00023 | 				NumberSequenceKeypoint.new(0.811, 1),
00024 | 				NumberSequenceKeypoint.new(1, 1)
00025 | 			}),
00026 | 			Color = Color3.fromRGB(255, 237, 165),


==================================================
MATCH #115
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.2026.BeeSet.Nametags.BeeTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3153
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.185, 1),
00021 | 				NumberSequenceKeypoint.new(0.266, 0),
00022 | 				NumberSequenceKeypoint.new(0.731, 0),
00023 | 				NumberSequenceKeypoint.new(0.827, 1),
00024 | 				NumberSequenceKeypoint.new(1, 1)
00025 | 			}),
00026 | 			Color = Color3.fromRGB(255, 170, 67),


==================================================
MATCH #116
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.2026.PoseidonSet.Nametags.PoseidonTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2364
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Gamepasses", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.185, 1),
00020 | 				NumberSequenceKeypoint.new(0.266, 0),
00021 | 				NumberSequenceKeypoint.new(0.731, 0),
00022 | 				NumberSequenceKeypoint.new(0.827, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(79, 26, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(76, 100, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(79, 26, 255)) }),


==================================================
MATCH #117
PATH: ReplicatedStorage.Items.ItemPacks.Gamepass.2026.GlorpSet.Nametags.GlorpCatTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3864
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Gamepasses" },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 999999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Texture = "rbxassetid://14050984567",
00018 | 			Speed = 0.166667,
00019 | 			TextureLength = 3,
00020 | 			AnchorPoint = Vector2.new(0.5, 0.5),
00021 | 			Position = UDim2.fromScale(0.513616, 0.547345),
00022 | 			Size = UDim2.fromScale(1.26686, 1.83333),
00023 | 			AspectRatio = 3.45506,
00024 | 			Color = Color3.fromRGB(214, 255, 65),
00025 | 			Transparency = NumberSequence.new({


==================================================
MATCH #118
PATH: ReplicatedStorage.Items.ItemPacks.EventsDailyShop.Easter.Nametags.BunnyEarsTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 379
MATCHING LINES: 1
==================================================

--- LINES 5-15 ---
00005 | 	UIInfo = { Header = "Event", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Points",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {}
00015 | }


==================================================
MATCH #119
PATH: ReplicatedStorage.Items.ItemPacks.EventsDailyShop.Easter.Nametags.RetroEasterTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2842
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Event", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Points",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.181, 1),
00020 | 				NumberSequenceKeypoint.new(0.297, 0.363),
00021 | 				NumberSequenceKeypoint.new(0.65, 0.381),
00022 | 				NumberSequenceKeypoint.new(0.811, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(255, 255, 255),


==================================================
MATCH #120
PATH: ReplicatedStorage.Items.ItemPacks.EventsDailyShop.OldRoblox.Nametags.ClassicBricksTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1740
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Event", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "DailyShop",
00009 | 		Currency = "Points",
00010 | 		Price = 40,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Emitter",
00017 | 			Rate = 3,
00018 | 			FadeInTime = 0.5,
00019 | 			BeginFading = 1.5,
00020 | 			Speed = 0.003,
00021 | 			Lifetime = 1.7,
00022 | 			RotationSpeed = 150,
00023 | 			Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.725, 0.8), NumberSequenceKeypoint.new(1, 0.4) }),
00024 | 			Color = ColorSequence.new({
00025 | 				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 93, 96)),


==================================================
MATCH #121
PATH: ReplicatedStorage.Items.ItemPacks.EventsDailyShop.Thanksgiving2025.Nametags.TurkeyTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1833
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Event", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "None",
00010 | 		Currency = "Points",
00011 | 		Price = 40000000,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.181, 1),
00021 | 				NumberSequenceKeypoint.new(0.301, 0),
00022 | 				NumberSequenceKeypoint.new(0.694, 0),
00023 | 				NumberSequenceKeypoint.new(0.858, 1),
00024 | 				NumberSequenceKeypoint.new(1, 1)
00025 | 			}),
00026 | 			Color = Color3.fromRGB(255, 134, 28),


==================================================
MATCH #122
PATH: ReplicatedStorage.Items.ItemPacks.Events.2024.Xmas2024.Nametags.CandyCaneTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 675
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Winter Holidays", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Tokens",
00010 | 		Price = 1000,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {{
00015 | 		Type = "Emitter",
00016 | 		Rate = 2,
00017 | 		FadeInTime = 0.2,
00018 | 		BeginFading = 0.6,
00019 | 		Lifetime = 2,
00020 | 		RotationSpeed = 200,
00021 | 		Size = UDim2.fromScale(0.35, 0.35),
00022 | 		RelativeToVelocityAcceleration = Vector2.new(0, -0.5),
00023 | 		ScaleRange = Vector2.new(0.5, 0.5),
00024 | 		SpriteAtlas = "rbxassetid://95494556716493"
00025 | 	}}


==================================================
MATCH #123
PATH: ReplicatedStorage.Items.ItemPacks.Events.2024.Xmas2024.Nametags.OrnamentTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1919
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Winter Holidays", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "None",
00010 | 		Currency = "Tokens",
00011 | 		Price = 1000,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {{
00016 | 		Type = "Emitter",
00017 | 		Rate = 2,
00018 | 		FadeInTime = 0.2,
00019 | 		BeginFading = 0.6,
00020 | 		Lifetime = 2,
00021 | 		RotationSpeed = 80,
00022 | 		Size = UDim2.fromScale(0.45, 0.45),
00023 | 		RelativeToVelocityAcceleration = Vector2.new(0, -0.5),
00024 | 		ScaleRange = Vector2.new(0.5, 0.5),
00025 | 		SpriteAtlas = "rbxassetid://132280296266086",
00026 | 		Spritesheet = {


==================================================
MATCH #124
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.Valentines2025.Nametags.EclipseLoveTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2433
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Valentines", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Tickets",
00010 | 		Price = 100,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Emitter",
00017 | 			Rate = 2,
00018 | 			FadeInTime = 0.5,
00019 | 			BeginFading = 1.5,
00020 | 			Lifetime = 2,
00021 | 			RotationMin = 0,
00022 | 			RotationMax = 0,
00023 | 			Size = UDim2.fromScale(0.6, 0.6),
00024 | 			RelativeToVelocityAcceleration = Vector2.new(0, -0.6),
00025 | 			ScaleRange = Vector2.new(0.5, 0.5),


==================================================
MATCH #125
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.Valentines2025.Nametags.RoseTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1428
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Valentines", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Tickets",
00010 | 		Price = 100,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Emitter",
00017 | 			Rate = 1,
00018 | 			FadeInTime = 0.1,
00019 | 			BeginFading = 2,
00020 | 			Speed = 0.003,
00021 | 			DirectionMin = Vector2.new(-1, 0.5),
00022 | 			DirectionMax = Vector2.new(1, 1),
00023 | 			Lifetime = 3,
00024 | 			RotationSpeed = 50,
00025 | 			SpawnRange = Vector2.new(1, 0.5),


==================================================
MATCH #126
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.Summer2025.Nametags.JollyRogerTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1872
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Summer", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.181, 1),
00021 | 				NumberSequenceKeypoint.new(0.301, 0),
00022 | 				NumberSequenceKeypoint.new(0.694, 0),
00023 | 				NumberSequenceKeypoint.new(0.858, 1),
00024 | 				NumberSequenceKeypoint.new(1, 1)
00025 | 			}),
00026 | 			Color = Color3.fromRGB(255, 213, 192),


==================================================
MATCH #127
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.Summer2025.Nametags.PopsicleTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1959
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Summer", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Emitter",
00018 | 			Rate = 3,
00019 | 			FadeInTime = 0.5,
00020 | 			BeginFading = 2.5,
00021 | 			Speed = 0.0005,
00022 | 			Lifetime = 3,
00023 | 			RotationSpeed = 50,
00024 | 			Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.5, 0.3), NumberSequenceKeypoint.new(1, 0.05) }),
00025 | 			RelativeToVelocityAcceleration = Vector2.new(0, -0.2),
00026 | 			SpriteAtlas = "rbxassetid://127553785833070",


==================================================
MATCH #128
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.Summer2025.Nametags.UnderwaterTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2629
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Summer", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.181, 1),
00021 | 				NumberSequenceKeypoint.new(0.301, 0),
00022 | 				NumberSequenceKeypoint.new(0.694, 0),
00023 | 				NumberSequenceKeypoint.new(0.858, 1),
00024 | 				NumberSequenceKeypoint.new(1, 1)
00025 | 			}),
00026 | 			Color = Color3.fromRGB(120, 152, 255),


==================================================
MATCH #129
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.XMAS25.Nametags.ChristmasTreeTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 886
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Winter Holidays", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {{
00016 | 		Type = "Beam",
00017 | 		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }),
00018 | 		Color = Color3.fromRGB(255, 255, 255),
00019 | 		Speed = 0.1,
00020 | 		TextureLength = 2,
00021 | 		Texture = "rbxassetid://71707354217445",
00022 | 		AnchorPoint = Vector2.new(0.5, 0.5),
00023 | 		Position = UDim2.fromScale(0.5, 0.5),
00024 | 		ZIndex = 1,
00025 | 		AspectRatio = 3,
00026 | 		Size = UDim2.new(1.8, 0, 1.8, 0)


==================================================
MATCH #130
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.XMAS25.Nametags.DiscoBeatTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3629
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Event", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Points",
00010 | 		Price = nil,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.0497, 1),
00020 | 				NumberSequenceKeypoint.new(0.141, 0.896),
00021 | 				NumberSequenceKeypoint.new(0.383, 0.0328),
00022 | 				NumberSequenceKeypoint.new(0.615, 0),
00023 | 				NumberSequenceKeypoint.new(0.863, 0.907),
00024 | 				NumberSequenceKeypoint.new(0.954, 1),
00025 | 				NumberSequenceKeypoint.new(1, 1)


==================================================
MATCH #131
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.XMAS25.Nametags.GingerbreadTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1602
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Winter Holidays", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Emitter",
00017 | 			Rate = 3,
00018 | 			FadeInTime = 1,
00019 | 			BeginFading = 1,
00020 | 			Speed = 0.01,
00021 | 			SpawnRangeOffset = Vector2.new(0.5, 0),
00022 | 			SpawnRange = Vector2.new(1, 0),
00023 | 			DirectionMin = Vector2.new(-0.1, 0),
00024 | 			DirectionMax = Vector2.new(0.1, 1),
00025 | 			ScaleRange = Vector2.new(0.05, 1),


==================================================
MATCH #132
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.XMAS25.Nametags.SantaBoboTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1633
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Winter Holidays", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Emitter",
00018 | 			Rate = 3,
00019 | 			FadeInTime = 0.4,
00020 | 			BeginFading = 0.4,
00021 | 			Color = Color3.fromRGB(255, 255, 255),
00022 | 			Speed = 0.01,
00023 | 			SpawnRangeOffset = Vector2.new(0.5, -0.1),
00024 | 			DirectionMin = Vector2.new(-1, -1),
00025 | 			DirectionMax = Vector2.new(1, 0),
00026 | 			Rotation = 0,


==================================================
MATCH #133
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.StPatricks2025.Nametags.ChromaticCrescendo
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2055
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Event", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "None",
00010 | 		Currency = "Points",
00011 | 		Price = 70,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Emitter",
00018 | 			Rate = 3,
00019 | 			FadeInTime = 0.5,
00020 | 			BeginFading = 1.5,
00021 | 			Speed = 0.001,
00022 | 			Lifetime = 2,
00023 | 			RotationSpeed = 20,
00024 | 			Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.6), NumberSequenceKeypoint.new(1, 0.1) }),
00025 | 			ZIndex = 4,
00026 | 			RotationMin = 0,


==================================================
MATCH #134
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.StPatricks2025.Nametags.RainbowShower
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2631
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Event", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "None",
00010 | 		Currency = "Points",
00011 | 		Price = 70,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Reintroduced = true,
00016 | 	Instances = {
00017 | 		{
00018 | 			Type = "Emitter",
00019 | 			Rate = 3,
00020 | 			FadeInTime = 0.1,
00021 | 			BeginFading = 0.3,
00022 | 			Speed = 0.00015,
00023 | 			Lifetime = 1.75,
00024 | 			RotationSpeed = 0,
00025 | 			Size = UDim2.new(0.25, 0.25),
00026 | 			Acceleration = Vector2.new(0, 0.002),


==================================================
MATCH #135
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.Hlwn2025.Nametags.CatWitchTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1169
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Halloween", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {{
00016 | 		Type = "Emitter",
00017 | 		Rate = 6,
00018 | 		FadeInTime = 1.5,
00019 | 		BeginFading = 1.5,
00020 | 		Speed = 0.001,
00021 | 		ZIndex = 3,
00022 | 		Lifetime = 3,
00023 | 		RotationSpeedMin = -180,
00024 | 		RotationSpeedMax = 180,
00025 | 		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 0.1) }),
00026 | 		RelativeToVelocityAcceleration = Vector2.new(0, -0.2),


==================================================
MATCH #136
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.Hlwn2025.Nametags.PumpkinCarvingsTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1820
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Halloween", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Emitter",
00018 | 			Rate = 2.5,
00019 | 			FadeInTime = 1.2,
00020 | 			BeginFading = 1.2,
00021 | 			Speed = 0.01,
00022 | 			SpawnRangeOffset = Vector2.new(0.5, 0.1),
00023 | 			SpawnRange = Vector2.new(1, 0.1),
00024 | 			DirectionMin = Vector2.new(-0.2, 0),
00025 | 			DirectionMax = Vector2.new(0.2, 1),
00026 | 			ScaleRange = Vector2.new(0.05, 1),


==================================================
MATCH #137
PATH: ReplicatedStorage.Items.ItemPacks.Events.2025.Hlwn2025.Nametags.BloodMoonNametag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 943
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Halloween", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {{
00015 | 		Type = "Emitter",
00016 | 		Rate = 3,
00017 | 		RotationMin = -3,
00018 | 		RotationMax = 3,
00019 | 		Lifetime = 10,
00020 | 		ZIndex = 0,
00021 | 		SpawnRange = Vector2.new(0.35, 0.35),
00022 | 		Speed = 0.0001,
00023 | 		RelativeToVelocityAcceleration = Vector2.new(0, -5e-6),
00024 | 		DirectionMin = Vector2.new(-1, -0.3),
00025 | 		DirectionMax = Vector2.new(1, 0.3),


==================================================
MATCH #138
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.StPatricks2026.Nametags.CloverNametag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3186
MATCHING LINES: 2
==================================================

--- LINES 1-25 ---
00001 | -- Decompiled with Opiumware
00002 | 
00003 | return {
00004 | 	AppearanceInfo = { Name = "Clover Nametag", Desc = "Don't forget to wear green!", Creator = "SnowyClown0" },
00005 | 	UIInfo = { Header = "Event", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "None",
00009 | 		Currency = "Tokens",
00010 | 		Price = 0,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Emitter",
00017 | 			Rate = 4,
00018 | 			FadeInTime = 0.25,
00019 | 			BeginFading = 1.25,
00020 | 			Speed = 0.016,
00021 | 			Lifetime = 1.5,
00022 | 			Color = Color3.fromRGB(181, 255, 131),
00023 | 			RotationSpeed = 0,
00024 | 			Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.7), NumberSequenceKeypoint.new(1, 0.1) }),
00025 | 			ZIndex = 2,


==================================================
MATCH #139
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.Spring2026.Nametags.GreenAppleTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1659
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Spring", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.185, 1),
00021 | 				NumberSequenceKeypoint.new(0.266, 0),
00022 | 				NumberSequenceKeypoint.new(0.731, 0),
00023 | 				NumberSequenceKeypoint.new(0.827, 1),
00024 | 				NumberSequenceKeypoint.new(1, 1)
00025 | 			}),
00026 | 			Color = Color3.fromRGB(178, 255, 174),


==================================================
MATCH #140
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.Spring2026.Nametags.RedAppleTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1657
MATCHING LINES: 1
==================================================

--- LINES 6-26 ---
00006 | 	UIInfo = { Header = "Spring", Overview = nil },
00007 | 	PurchaseInfo = {
00008 | 		LevelRequirement = 0,
00009 | 		AppearsIn = "Event",
00010 | 		Currency = "Tickets",
00011 | 		Price = 9999999,
00012 | 		OwnershipType = "Single"
00013 | 	},
00014 | 	EquipInfo = { SlotType = "Nametag" },
00015 | 	Instances = {
00016 | 		{
00017 | 			Type = "Beam",
00018 | 			Transparency = NumberSequence.new({
00019 | 				NumberSequenceKeypoint.new(0, 1),
00020 | 				NumberSequenceKeypoint.new(0.185, 1),
00021 | 				NumberSequenceKeypoint.new(0.266, 0),
00022 | 				NumberSequenceKeypoint.new(0.731, 0),
00023 | 				NumberSequenceKeypoint.new(0.827, 1),
00024 | 				NumberSequenceKeypoint.new(1, 1)
00025 | 			}),
00026 | 			Color = Color3.fromRGB(255, 138, 138),


==================================================
MATCH #141
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.SUMMER26.Nametags.FrutigerBlueTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3823
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Summer", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.185, 1),
00020 | 				NumberSequenceKeypoint.new(0.266, 0),
00021 | 				NumberSequenceKeypoint.new(0.731, 0),
00022 | 				NumberSequenceKeypoint.new(0.827, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(66, 211, 255),


==================================================
MATCH #142
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.SUMMER26.Nametags.FrutigerGreenTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3822
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Summer", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.185, 1),
00020 | 				NumberSequenceKeypoint.new(0.266, 0),
00021 | 				NumberSequenceKeypoint.new(0.731, 0),
00022 | 				NumberSequenceKeypoint.new(0.827, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(125, 255, 39),


==================================================
MATCH #143
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.SUMMER26.Nametags.SharkTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2022
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Summer", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.2, 0.2),
00020 | 				NumberSequenceKeypoint.new(0.5, 0.8),
00021 | 				NumberSequenceKeypoint.new(0.8, 0.2),
00022 | 				NumberSequenceKeypoint.new(1, 1)
00023 | 			}),
00024 | 			Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(129, 151, 211)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(191, 206, 253)), ColorSequenceKeypoint.new(1, Color3.fromRGB(129, 151, 211)) }),
00025 | 			Speed = 0.1,


==================================================
MATCH #144
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.SUMMER26.Nametags.RetroSunsetTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2370
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Summer", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 9999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.185, 1),
00020 | 				NumberSequenceKeypoint.new(0.266, 0),
00021 | 				NumberSequenceKeypoint.new(0.731, 0),
00022 | 				NumberSequenceKeypoint.new(0.827, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(76, 70, 255)), ColorSequenceKeypoint.new(0.509, Color3.fromRGB(255, 83, 49)), ColorSequenceKeypoint.new(1, Color3.fromRGB(63, 56, 255)) }),


==================================================
MATCH #145
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.Valentines2026.Nametags.DarkRoseTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 1484
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Valentines", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 100,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.185, 1),
00020 | 				NumberSequenceKeypoint.new(0.266, 0),
00021 | 				NumberSequenceKeypoint.new(0.731, 0),
00022 | 				NumberSequenceKeypoint.new(0.827, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(255, 255, 255),


==================================================
MATCH #146
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.Valentines2026.Nametags.HeartTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 3324
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Valentines", Overview = nil },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 80,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Transparency = NumberSequence.new({
00018 | 				NumberSequenceKeypoint.new(0, 1),
00019 | 				NumberSequenceKeypoint.new(0.185, 1),
00020 | 				NumberSequenceKeypoint.new(0.266, 0),
00021 | 				NumberSequenceKeypoint.new(0.731, 0),
00022 | 				NumberSequenceKeypoint.new(0.827, 1),
00023 | 				NumberSequenceKeypoint.new(1, 1)
00024 | 			}),
00025 | 			Color = Color3.fromRGB(255, 101, 163),


==================================================
MATCH #147
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.HLWN2026.Nametags.EnchantedAlchemyTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2054
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Halloween" },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 999999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Emitter",
00017 | 			SpriteAtlas = "rbxassetid://14200333672",
00018 | 			Spritesheet = {
00019 | 				Resource = {
00020 | 					1024,
00021 | 					1024,
00022 | 					8,
00023 | 					8
00024 | 				},
00025 | 				Time = 0.03125


==================================================
MATCH #148
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.HLWN2026.Nametags.CarnageTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2715
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Halloween" },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 999999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Texture = "rbxassetid://136729464829657",
00018 | 			Speed = 0.0666667,
00019 | 			TextureLength = 3,
00020 | 			AnchorPoint = Vector2.new(0.5, 0.5),
00021 | 			Position = UDim2.fromScale(0.513616, 0.547345),
00022 | 			Size = UDim2.fromScale(1.26686, 1.83333),
00023 | 			AspectRatio = 3.45506,
00024 | 			Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 0, 0)), ColorSequenceKeypoint.new(0.49308, Color3.fromRGB(106, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 0, 0)) }),
00025 | 			Transparency = NumberSequence.new({


==================================================
MATCH #149
PATH: ReplicatedStorage.Items.ItemPacks.Events.2026.HLWN2026.Nametags.GothicTag
CLASS: ModuleScript
SOURCE TYPE: Decompile
SOURCE SIZE: 2559
MATCHING LINES: 1
==================================================

--- LINES 5-25 ---
00005 | 	UIInfo = { Header = "Halloween" },
00006 | 	PurchaseInfo = {
00007 | 		LevelRequirement = 0,
00008 | 		AppearsIn = "Event",
00009 | 		Currency = "Tickets",
00010 | 		Price = 999999999,
00011 | 		OwnershipType = "Single"
00012 | 	},
00013 | 	EquipInfo = { SlotType = "Nametag" },
00014 | 	Instances = {
00015 | 		{
00016 | 			Type = "Beam",
00017 | 			Texture = "rbxassetid://81609342272309",
00018 | 			Speed = 0.0666667,
00019 | 			TextureLength = 3,
00020 | 			AnchorPoint = Vector2.new(0.5, 0.5),
00021 | 			Position = UDim2.fromScale(0.513616, 0.547345),
00022 | 			Size = UDim2.fromScale(1.26686, 1.83333),
00023 | 			AspectRatio = 3.45506,
00024 | 			Color = Color3.fromRGB(50, 50, 50),
00025 | 			Transparency = NumberSequence.new({


================ SCAN SUMMARY ================
SCANNED: 42220
MATCHED: 149
FAILED: 0
OUTPUT SIZE: 249743
OUTPUT TRUNCATED: false
