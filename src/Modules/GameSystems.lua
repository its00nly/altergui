local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local Templates = require(script.Parent.Templates)

local GameSystems = {}

export type BuildDeps = {
	track: (session: any, inst: Instance) -> (),
	okResult: (data: any) -> string,
	errResult: (msg: string) -> string,
	resolvePath: (path: string?) -> Instance?,
	withRecording: (label: string, fn: () -> ()) -> (boolean, any),
	resolveOrCreatePath: (path: string) -> Instance,
	instancePath: (inst: Instance) -> string,
	toVector3: (v: any, fb: Vector3) -> Vector3,
	toColor3: (v: any) -> Color3,
	defaultParent: (session: any, path: string?) -> string,
	MATERIALS: { [string]: Enum.Material },
	createScript: (session: any, args: any) -> string,
	createPart: (session: any, args: any) -> string,
	createRemote: (session: any, args: any) -> string,
	createLeaderstats: (session: any, args: any) -> string,
local function decodeToolResult(json: string): any?
	createTeam: (session: any, args: any) -> string,
	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(json)
	end)
	if ok and decoded and decoded.success then
		return decoded.result
	end
	return nil
end

local function setZoneType(deps: BuildDeps, partResult: any, zoneType: string)
	if partResult and partResult.path then
		local inst = deps.resolvePath(partResult.path)
		if inst and inst:IsA("BasePart") then
			inst:SetAttribute("ZoneType", zoneType)
		end
	end
end

	createNpc: (session: any, args: any) -> string,
}

			deps.resolveOrCreatePath("ServerScriptService/" .. name)
			deps.resolveOrCreatePath("StarterGui/" .. name .. "UI")
		local name = args.gameName or "FullGame"
		local ok, data = deps.withRecording("Scaffold game", function()
			local root = deps.resolveOrCreatePath("Workspace/" .. name)
			if not root:IsA("Folder") then
				local f = Instance.new("Folder")
				f.Name = name
				f.Parent = workspace
				root = f
			config.Parent = rs
			session.gameRoot = root
			deps.track(session, root)
			local spawn = Instance.new("SpawnLocation")
			spawn.Name = "MainSpawn"
			spawn.Size = Vector3.new(6, 1, 6)
			spawn.Position = Vector3.new(0, 3, 0)
			spawn.Anchored = true
			spawn.Neutral = true
			spawn.Parent = root:FindFirstChild("Spawns") or root
			deps.track(session, spawn)


			local folders = { "Map", "Systems", "NPCs", "Interactables", "Spawns", "VFX" }
			for _, fname in folders do
				local f = root:FindFirstChild(fname) or Instance.new("Folder")
				spawnPath = deps.instancePath(spawn),
				f.Name = fname
			local killResult = decodeToolResult(deps.createPart(session, {
		if not ok then
			return deps.errResult(tostring(data))
		end

			local rs = deps.resolveOrCreatePath("ReplicatedStorage/" .. name)
			local sss = deps.resolveOrCreatePath("ServerScriptService/" .. name)
			local sg = deps.resolveOrCreatePath("StarterGui/" .. name .. "UI")
			}))
			setZoneType(deps, killResult, "Kill")
				args.maxPlayers or 20
			)
			config.Parent = ReplicatedStorage:FindFirstChild(name) or rs
			deps.track(session, config)

			return {
				gamePath = deps.instancePath(root),
				configPath = deps.instancePath(config),
				mapPath = deps.instancePath(root) .. "/Map",
			}
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

		if not ok then
			return deps.errResult(tostring(data))
		end
		local gameName = args.gameName or (session.gameRoot and session.gameRoot.Name) or "ObbyGame"
		local ok, data = deps.withRecording("Scaffold obby", function()
			deps.createLeaderstats(session, { stats = { "Wins", "Stages" }, scriptName = gameName .. "_Leaderstats" })

			local kill = deps.createPart(session, {
				name = "KillFloor",
				parent = "Workspace/" .. gameName .. "/Map",
				size = { 200, 1, 200 },
				position = { 0, -5, 0 },
				color = { 255, 50, 50 },
				material = "Neon",
				anchored = true,
			})
			local killDecoded = game:GetService("HttpService"):JSONDecode(kill)
			if killDecoded.result then
				local inst = workspace:FindFirstChild(gameName, true)
				-- set attribute via path if part created
			end

			local managerSource = Templates.apply(Templates.OBBY_MANAGER, { GAME_NAME = gameName })
			deps.createScript(session, {
				name = "ObbyManager",
				parent = "ServerScriptService/" .. gameName,
				scriptType = "Script",
				source = managerSource,
			})

			return { gameName = gameName, systems = { "Leaderstats", "ObbyManager", "KillFloor" } }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

			deps.createPart(session, {
				name = "RebirthPad",
				parent = "Workspace/" .. gameName .. "/Interactables",
				size = { 8, 1, 8 },
				position = { 0, 1, 30 },
				color = { 255, 200, 50 },
				material = "Neon",
				anchored = true,
			})
		if not ok then
			return deps.errResult(tostring(data))
		end
		local gameName = args.gameName or "Simulator"
		local ok, data = deps.withRecording("Scaffold simulator", function()
			deps.createLeaderstats(session, { stats = { "Coins", "Rebirths" }, scriptName = gameName .. "_Leaderstats" })

			local zones = args.zones or {
				{ name = "GreenZone", amount = 1, color = { 80, 200, 80 }, size = { 12, 1, 12 } },
				{ name = "BlueZone", amount = 5, color = { 80, 120, 255 }, size = { 12, 1, 12 } },
				{ name = "PurpleZone", amount = 25, color = { 160, 80, 255 }, size = { 14, 1, 14 } },
			}

			for i, zone in zones do
				local xOffset = (i - 1) * 18
				deps.createPart(session, {
					name = zone.name,
					parent = "Workspace/" .. gameName .. "/Map",
					size = zone.size,
			deps.createRemote(session, { name = "FireWeapon", remoteType = "RemoteEvent", parent = "ReplicatedStorage" })
					color = zone.color,
					material = "Neon",
					transparency = 0.4,
				})
				local scriptName = zone.name .. "Script"
				local src = Templates.apply(Templates.COIN_PICKUP, { AMOUNT = tostring(zone.amount) })
				deps.createScript(session, {
					name = scriptName,
					parent = "Workspace/" .. gameName .. "/Map/" .. zone.name,
					scriptType = "Script",
			deps.createTeam(session, { name = "Red", teamColor = "Bright red", autoAssignable = true })
			deps.createTeam(session, { name = "Blue", teamColor = "Bright blue", autoAssignable = true })

					source = src,
				})
		if not ok then
			return deps.errResult(tostring(data))
		end

			deps.createScript(session, {
				name = "RebirthPad",
				parent = "Workspace/" .. gameName .. "/Interactables/RebirthPad",
				scriptType = "Script",
				source = Templates.apply(Templates.REBIRTH_PAD, { COST = tostring(args.rebirthCost or 1000) }),
			})

			return { gameName = gameName, zones = #zones }
		if not ok then
			return deps.errResult(tostring(data))
		end
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function scaffoldFpsMatch(session, args)
		local gameName = args.gameName or "FPSArena"
			local pricesJson = HttpService:JSONEncode(args.prices or { Sword = 100, Shield = 50 })
			deps.createLeaderstats(session, { stats = { "Kills", "Deaths" }, scriptName = gameName .. "_Leaderstats" })

			deps.createScript(session, {
				name = "RoundManager",
				parent = "ServerScriptService/" .. gameName,
				scriptType = "Script",
				source = Templates.apply(Templates.ROUND_MANAGER, {
					ROUND_TIME = tostring(args.roundTime or 120),
					INTERMISSION = tostring(args.intermission or 10),
				}),
			})
		if not ok then
			return deps.errResult(tostring(data))
		end
			deps.createRemote(session, { name = "FireWeapon", remoteType = "RemoteEvent", parent = "ReplicatedStorage/" .. gameName })
			deps.createScript(session, {
				name = "GunServer",
				parent = "ServerScriptService/" .. gameName,
				scriptType = "Script",
				source = Templates.apply(Templates.GUN_SERVER, {
					DAMAGE = tostring(args.damage or 25),
					RANGE = tostring(args.range or 300),
				}),
			})

			return { gameName = gameName, mode = "TeamDeathmatch" }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		if not ok then
			return deps.errResult(tostring(data))
		end
	end

	local function scaffoldDataSave(session, args)
		local storeName = args.storeName or "PlayerData_v1"
		local ok, data = deps.withRecording("Scaffold datastore", function()
			deps.createScript(session, {
				name = "DataSaveService",
				parent = "ServerScriptService",
				scriptType = "Script",
				source = Templates.apply(Templates.DATASTORE_SAVE, { STORE_NAME = storeName }),
			})
			return { storeName = storeName }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function scaffoldShop(session, args)
		local gameName = args.gameName or "Shop"
		local remoteName = args.remoteName or "PurchaseItem"
		local ok, data = deps.withRecording("Scaffold shop", function()
		if not ok then
			return deps.errResult(tostring(data))
		end
			local pricesJson = game:GetService("HttpService"):JSONEncode(args.prices or { Sword = 100, Shield = 50 })
			deps.createScript(session, {
				name = "ShopServer",
				parent = "ServerScriptService/" .. gameName,
				scriptType = "Script",
				source = Templates.apply(Templates.SHOP_SERVER, {
			if plotIndex == 1 then
				deps.createLeaderstats(session, { stats = { "Cash" }, scriptName = gameName .. "_Leaderstats" })
			end

					REMOTE_NAME = remoteName,
					PRICES_JSON = pricesJson,
				}),
			})
			return { remote = remoteName }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function scaffoldNpcChase(session, args)
		if not args.npcPath then
			deps.createScript(session, {
				name = "ClaimScript",
				parent = "Workspace/" .. gameName .. "/Map/Plot" .. plotIndex .. "/ClaimButton",
				scriptType = "Script",
				source = string.format(
					[[local button = script.Parent
local plotIndex = %d
local debounce = {}
button.Touched:Connect(function(hit)
	local plr = game:GetService("Players"):GetPlayerFromCharacter(hit.Parent)
	if not plr or debounce[plr] then return end
	if plr:GetAttribute("TycoonPlot") then return end
	debounce[plr] = true
	plr:SetAttribute("TycoonPlot", plotIndex)
	button.Color = Color3.fromRGB(255, 100, 100)
end)]],
			deps.createScript(session, {
				name = "CollectorScript",
				parent = "Workspace/" .. gameName .. "/Map/Plot" .. plotIndex .. "/Collector",
				scriptType = "Script",
				source = [[local pad = script.Parent
local debounce = {}
pad.Touched:Connect(function(hit)
	local plr = game:GetService("Players"):GetPlayerFromCharacter(hit.Parent)
	if not plr or debounce[plr] then return end
	if plr:GetAttribute("TycoonPlot") ~= tonumber(pad.Parent.Name:match("%d+")) then return end
	debounce[plr] = true
	local ls = plr:FindFirstChild("leaderstats")
	local cash = ls and ls:FindFirstChild("Cash")
	if cash then cash.Value += 10 end
	task.delay(0.5, function() debounce[plr] = nil end)
end)]],
			})
					plotIndex
				),
		if not ok then
			return deps.errResult(tostring(data))
		end
			return deps.errResult("npcPath required")
		end
		local ok, data = deps.withRecording("Scaffold NPC chase", function()
			deps.createScript(session, {
				name = "ChaseAI",
				parent = args.npcPath,
		if not ok then
			return deps.errResult(tostring(data))
		end
				source = Templates.apply(Templates.NPC_CHASE, { RANGE = tostring(args.range or 60) }),
			})
			return { npcPath = args.npcPath }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
			deps.createLeaderstats(session, { stats = { "Level", "XP", "Gold" }, scriptName = gameName .. "_Leaderstats" })

	local function scaffoldMovingPlatform(session, args)
		if not args.partPath then
			return deps.errResult("partPath required")
		end
		local axis = args.axis or { 1, 0, 0 }
			deps.createScript(session, {
				name = "QuestGiverScript",
				parent = "Workspace/" .. gameName .. "/NPCs/QuestGiver",
				scriptType = "Script",
				source = Templates.apply(Templates.QUEST_GIVER, { REWARD = tostring(args.questReward or 50) }),
			})
		local ok, data = deps.withRecording("Moving platform", function()
			deps.createScript(session, {
		if not ok then
			return deps.errResult(tostring(data))
		end
				parent = args.partPath,
				scriptType = "Script",
				source = Templates.apply(Templates.MOVING_PLATFORM, {
					DISTANCE = tostring(args.distance or 12),
					DURATION = tostring(args.duration or 3),
					AXIS_X = tostring(axis[1] or 1),
					AXIS_Y = tostring(axis[2] or 0),
					AXIS_Z = tostring(axis[3] or 0),
				}),
			})
			return { partPath = args.partPath }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function scaffoldTycoonPlot(session, args)
		local gameName = args.gameName or "Tycoon"
		local plotIndex = args.plotIndex or 1
		local offset = (plotIndex - 1) * 80
		local ok, data = deps.withRecording("Tycoon plot", function()
			deps.createPart(session, {
				name = "Plot" .. plotIndex,
				parent = "Workspace/" .. gameName .. "/Map",
				size = { 40, 1, 40 },
				position = { offset, 0, 0 },
				color = { 100, 100, 100 },
				material = "Concrete",
			})
			deps.createPart(session, {
				name = "ClaimButton",
				parent = "Workspace/" .. gameName .. "/Map/Plot" .. plotIndex,
				size = { 4, 1, 4 },
				position = { offset, 1, 0 },
				color = { 80, 255, 80 },
				material = "Neon",
			})
			deps.createPart(session, {
				name = "Dropper",
				parent = "Workspace/" .. gameName .. "/Map/Plot" .. plotIndex,
				size = { 3, 6, 3 },
				position = { offset + 8, 4, 0 },
				color = { 255, 200, 50 },
				material = "Metal",
			})
			deps.createPart(session, {
				name = "Collector",
				parent = "Workspace/" .. gameName .. "/Map/Plot" .. plotIndex,
				size = { 8, 1, 8 },
				position = { offset + 16, 0.5, 0 },
				color = { 50, 255, 150 },
				material = "Neon",
			})
			return { plotIndex = plotIndex, offset = offset }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function scaffoldHorror(session, args)
		local gameName = args.gameName or "Horror"
		local ok, data = deps.withRecording("Scaffold horror", function()
			Lighting.ClockTime = 0
			Lighting.Brightness = 0.6
			Lighting.Ambient = Color3.fromRGB(20, 20, 30)

			deps.createNpc(session, {
				name = "Stalker",
				parent = "Workspace/" .. gameName .. "/NPCs",
				position = args.stalkerPosition or { 0, 3, -40 },
				color = { 30, 30, 30 },
				anchored = false,
			})
			deps.createScript(session, {
				name = "ChaseAI",
				parent = "Workspace/" .. gameName .. "/NPCs/Stalker",
				scriptType = "Script",
				source = Templates.apply(Templates.NPC_CHASE, { RANGE = tostring(args.chaseRange or 80) }),
			})
			return { gameName = gameName, mood = "horror" }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function scaffoldRpg(session, args)
		local gameName = args.gameName or "RPG"
		local ok, data = deps.withRecording("Scaffold RPG", function()
			deps.createLeaderstats(session, { stats = { "Level", "XP", "Gold" } })
			deps.createNpc(session, {
				name = "QuestGiver",
				parent = "Workspace/" .. gameName .. "/NPCs",
				position = args.npcPosition or { 0, 3, 0 },
				color = { 100, 80, 200 },
			})
			for i = 1, args.enemyCount or 3 do
				deps.createNpc(session, {
					name = "Enemy" .. i,
					parent = "Workspace/" .. gameName .. "/NPCs",
					position = { 20 + i * 8, 3, 20 },
					color = { 180, 50, 50 },
				})
			end
			return { gameName = gameName }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	return {
		scaffold_game_structure = scaffoldGameStructure,
		scaffold_obby_system = scaffoldObbySystem,
		scaffold_tycoon_plot = scaffoldTycoonPlot,
		scaffold_simulator_economy = scaffoldSimulatorEconomy,
		scaffold_fps_match = scaffoldFpsMatch,
		scaffold_horror_system = scaffoldHorror,
		scaffold_rpg_system = scaffoldRpg,
		scaffold_data_save = scaffoldDataSave,
		scaffold_shop_system = scaffoldShop,
		scaffold_npc_chase = scaffoldNpcChase,
		scaffold_moving_platform = scaffoldMovingPlatform,
	}
end

return GameSystems
