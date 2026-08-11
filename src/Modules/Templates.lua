local Templates = {}

Templates.OBBY_MANAGER = [[
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GAME_FOLDER = workspace:WaitForChild("__GAME_NAME__")
local CHECKPOINT_TAG = "Checkpoint"
local KILL_TAG = "KillBrick"
local FINISH_TAG = "Finish"

local playerCheckpoints = {}

local function getCharacter(player)
	return player.Character or player.CharacterAdded:Wait()
end

local function teleportToCheckpoint(player, part)
	local char = getCharacter(player)
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if hrp then
		hrp.CFrame = part.CFrame + Vector3.new(0, 4, 0)
	end
	playerCheckpoints[player] = part
end

for _, part in GAME_FOLDER:GetDescendants() do
	if part:IsA("BasePart") then
		if part:GetAttribute("ZoneType") == "Checkpoint" or part.Name:find("Checkpoint") then
			part.Touched:Connect(function(hit)
				local hum = hit.Parent and hit.Parent:FindFirstChildOfClass("Humanoid")
				if hum then
					local plr = Players:GetPlayerFromCharacter(hit.Parent)
					if plr then teleportToCheckpoint(plr, part) end
				end
			end)
		elseif part:GetAttribute("ZoneType") == "Kill" or part.Name:find("Kill") or part.Name:find("Lava") then
			part.Touched:Connect(function(hit)
				local hum = hit.Parent and hit.Parent:FindFirstChildOfClass("Humanoid")
				if hum then hum.Health = 0 end
			end)
		elseif part:GetAttribute("ZoneType") == "Finish" or part.Name:find("Finish") then
			part.Touched:Connect(function(hit)
				local plr = hit.Parent and Players:GetPlayerFromCharacter(hit.Parent)
				if plr then
					local ls = plr:FindFirstChild("leaderstats")
					if ls and ls:FindFirstChild("Wins") then
						ls.Wins.Value += 1
					end
				end
			end)
		end
	end
end

Players.PlayerAdded:Connect(function(player)
	playerCheckpoints[player] = nil
	player.CharacterAdded:Connect(function()
		task.wait(0.2)
		local cp = playerCheckpoints[player]
		if cp then teleportToCheckpoint(player, cp) end
	end)
end)
]]

Templates.MOVING_PLATFORM = [[
local TweenService = game:GetService("TweenService")
local part = script.Parent
local distance = __DISTANCE__
local duration = __DURATION__
local axis = Vector3.new(__AXIS_X__, __AXIS_Y__, __AXIS_Z__)
local start = part.Position
local goal = { Position = start + axis * distance }
local tween = TweenService:Create(part, TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), goal)
tween:Play()
]]

Templates.COIN_PICKUP = [[
local part = script.Parent
local amount = __AMOUNT__
local debounce = {}
part.Touched:Connect(function(hit)
	local plr = game:GetService("Players"):GetPlayerFromCharacter(hit.Parent)
	if not plr or debounce[plr] then return end
	debounce[plr] = true
	local ls = plr:FindFirstChild("leaderstats")
	local coins = ls and ls:FindFirstChild("Coins")
	if coins then coins.Value += amount end
	part.Transparency = 1
	part.CanCollide = false
	task.delay(3, function()
		part.Transparency = 0.5
		part.CanCollide = true
		debounce[plr] = nil
	end)
end)
]]

Templates.ROUND_MANAGER = [[
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ROUND_TIME = __ROUND_TIME__
local INTERMISSION = __INTERMISSION__

local function resetPlayers()
	for _, plr in Players:GetPlayers() do
		local char = plr.Character
		if char then
			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum then hum.Health = hum.MaxHealth end
		end
	end
end

while true do
	for t = INTERMISSION, 1, -1 do task.wait(1) end
	resetPlayers()
	for t = ROUND_TIME, 1, -1 do task.wait(1) end
end
]]

Templates.NPC_CHASE = [[
local PathfindingService = game:GetService("PathfindingService")
local Players = game:GetService("Players")
local npc = script.Parent
local hum = npc:FindFirstChildOfClass("Humanoid")
local hrp = npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart
local RANGE = __RANGE__

while task.wait(0.5) do
	if not hum or not hrp then break end
	local target, dist = nil, RANGE
	for _, plr in Players:GetPlayers() do
		local char = plr.Character
		local phrp = char and char:FindFirstChild("HumanoidRootPart")
		if phrp then
			local d = (phrp.Position - hrp.Position).Magnitude
			if d < dist then target, dist = phrp, d end
		end
	end
	if target then
		local path = PathfindingService:CreatePath()
		path:ComputeAsync(hrp.Position, target.Position)
		if path.Status == Enum.PathStatus.Success then
			for _, wp in path:GetWaypoints() do
				hum:MoveTo(wp.Position)
				hum.MoveToFinished:Wait(2)
			end
		end
	end
end
]]

Templates.DATASTORE_SAVE = [[
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local store = DataStoreService:GetDataStore("__STORE_NAME__")

local function getKey(player)
	return "player_" .. player.UserId
end

local function defaultData()
	return { Coins = 0, Level = 1 }
end

Players.PlayerAdded:Connect(function(player)
	local data = defaultData()
	local ok, saved = pcall(function() return store:GetAsync(getKey(player)) end)
	if ok and saved then data = saved end
	local ls = Instance.new("Folder"); ls.Name = "leaderstats"; ls.Parent = player
	local coins = Instance.new("IntValue"); coins.Name = "Coins"; coins.Value = data.Coins or 0; coins.Parent = ls
	player:SetAttribute("Loaded", true)
end)

Players.PlayerRemoving:Connect(function(player)
	local ls = player:FindFirstChild("leaderstats")
	local coins = ls and ls:FindFirstChild("Coins")
	local data = { Coins = coins and coins.Value or 0 }
	pcall(function() store:SetAsync(getKey(player), data) end)
end)
]]

Templates.SHOP_CLIENT = [[
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local purchase = ReplicatedStorage:WaitForChild("__REMOTE_NAME__")
local gui = script.Parent
local button = gui:FindFirstChild("BuyButton", true)
if button then
	button.MouseButton1Click:Connect(function()
		purchase:FireServer("__ITEM_ID__")
	end)
end
]]

Templates.SHOP_SERVER = [[
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local purchase = ReplicatedStorage:WaitForChild("__REMOTE_NAME__")
local PRICES = __PRICES_JSON__

purchase.OnServerEvent:Connect(function(player, itemId)
	local price = PRICES[itemId]
	if not price then return end
	local ls = player:FindFirstChild("leaderstats")
	local coins = ls and ls:FindFirstChild("Coins")
	if coins and coins.Value >= price then
		coins.Value -= price
		-- Grant item logic here
	end
end)
]]

Templates.REBIRTH_PAD = [[
local part = script.Parent
local COST = __COST__
part.Touched:Connect(function(hit)
	local plr = game:GetService("Players"):GetPlayerFromCharacter(hit.Parent)
	if not plr then return end
	local ls = plr:FindFirstChild("leaderstats")
	local coins = ls and ls:FindFirstChild("Coins")
	local rebirths = ls and ls:FindFirstChild("Rebirths")
	if coins and rebirths and coins.Value >= COST then
		coins.Value = 0
		rebirths.Value += 1
	end
end)
]]

Templates.GUN_SERVER = [[
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local fireRemote = ReplicatedStorage:WaitForChild("FireWeapon")
local DAMAGE = __DAMAGE__
local RANGE = __RANGE__

fireRemote.OnServerEvent:Connect(function(player, origin, direction)
	if typeof(origin) ~= "Vector3" or typeof(direction) ~= "Vector3" then return end
	local char = player.Character
	if not char then return end
	local params = RaycastParams.new()
	params.FilterDescendantsInstances = { char }
	params.FilterType = Enum.RaycastFilterType.Exclude
	local result = workspace:Raycast(origin, direction.Unit * RANGE, params)
	if result then
		local hum = result.Instance.Parent:FindFirstChildOfClass("Humanoid")
		if hum then hum:TakeDamage(DAMAGE) end
	end
end)
]]

Templates.QUEST_GIVER = [[
local npc = script.Parent
local prompt = npc:FindFirstChildOfClass("ProximityPrompt")
if not prompt then
	prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Talk"
	prompt.ObjectText = "Quest Giver"
	prompt.MaxActivationDistance = 10
	prompt.Parent = npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart or npc
end
local REWARD = __REWARD__
prompt.Triggered:Connect(function(plr)
	local ls = plr:FindFirstChild("leaderstats")
	local gold = ls and ls:FindFirstChild("Gold")
	local xp = ls and ls:FindFirstChild("XP")
	if plr:GetAttribute("QuestComplete") then return end
	plr:SetAttribute("QuestComplete", true)
	if gold then gold.Value += REWARD end
	if xp then xp.Value += REWARD * 2 end
end)
]]

Templates.GUN_CLIENT = [[
local tool = script.Parent
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local fireRemote = ReplicatedStorage:WaitForChild("FireWeapon")
local COOLDOWN = 0.2
local last = 0

tool.Activated:Connect(function()
	if tick() - last < COOLDOWN then return end
	last = tick()
	local char = tool.Parent
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		fireRemote:FireServer(hrp.Position, hrp.CFrame.LookVector)
	end
end)
]]

function Templates.apply(template: string, vars: { [string]: string }): string
	local result = template
	for key, value in vars do
		result = string.gsub(result, "__" .. key .. "__", value)
	end
	return result
end

return Templates
