-- [yue]: Debug.yue
local _ENV = Dora(Dora.ImGui, Dora.Platformer) -- 9
local Star = require("UI.View.Shape.Star") -- 10
local Data <const> = Data -- 11
local Group <const> = Group -- 11
local App <const> = App -- 11
local SetNextWindowPos <const> = SetNextWindowPos -- 11
local Vec2 <const> = Vec2 -- 11
local SetNextWindowSize <const> = SetNextWindowSize -- 11
local Begin <const> = Begin -- 11
local TextWrapped <const> = TextWrapped -- 11
local tostring <const> = tostring -- 11
local SameLine <const> = SameLine -- 11
local Button <const> = Button -- 11
local Rect <const> = Rect -- 11
local Size <const> = Size -- 11
local Entity <const> = Entity -- 11
local DragFloat <const> = DragFloat -- 11
local Checkbox <const> = Checkbox -- 11
local Separator <const> = Separator -- 11
local RadioButton <const> = RadioButton -- 11
local Keyboard <const> = Keyboard -- 11
local Controller <const> = Controller -- 11
local emit <const> = emit -- 11
local table <const> = table -- 11
local Text <const> = Text -- 11
local Observer <const> = Observer -- 11
local Store = Data.store -- 13
local world, ZombieLayer, PlayerGroup = Store.world, Store.ZombieLayer, Store.PlayerGroup -- 14
local playerGroup = Group({ -- 20
	"player", -- 20
	"unit" -- 20
}) -- 20
local zombieGroup = Group({ -- 21
	"zombie", -- 21
	"unit" -- 21
}) -- 21
local userControl = false -- 22
local characters = { -- 23
	"KidM", -- 23
	"KidW", -- 23
	"Zombie" -- 23
} -- 23
local playerChoice = 1 -- 24
local toggleRequested = false -- 25
world:gslot("ToggleManual", function() -- 26
	toggleRequested = true -- 26
end) -- 26
local camZoom = world.camera.zoom -- 27
local decisions = { } -- 28
local showDecisionTrace = false -- 29
local lastDecisionTree = "" -- 30
world:schedule(function() -- 31
	local width = App.visualSize.width -- 32
	SetNextWindowPos(Vec2(width - 250, 10), "FirstUseEver") -- 33
	SetNextWindowSize(Vec2(240, userControl and 500 or 300)) -- 34
	Begin("Zombie Game Demo", { -- 35
		"NoResize", -- 35
		"NoSavedSettings" -- 35
	}, function() -- 35
		TextWrapped("Zombie Killed: " .. tostring(Store.zombieKilled)) -- 36
		SameLine() -- 37
		if Button("Army") then -- 38
			for _i = 0, 10 do -- 39
				local available = false -- 40
				local pos = Vec2.zero -- 41
				while not available do -- 42
					pos = Vec2(App.rand % 2400 - 1200, -430) -- 43
					available = not world:query(Rect(pos, Size(5, 5)), function(self) -- 44
						return self.group == Data.groupTerrain -- 44
					end) -- 44
				end -- 42
				Entity({ -- 46
					unitDef = "Unit_Zombie" .. tostring(App.rand % 2 + 1), -- 46
					order = ZombieLayer, -- 47
					position = pos, -- 48
					group = PlayerGroup, -- 49
					faceRight = App.rand % 2 == 0, -- 50
					stared = true -- 51
				}) -- 45
			end -- 39
		end -- 38
		local changed -- 52
		changed, camZoom = DragFloat("Zoom", camZoom, 0.01, 0.5, 2, "%.2f") -- 52
		if changed then -- 53
			world.camera.zoom = camZoom -- 53
		end -- 53
		playerGroup:each(function(self) -- 54
			return TextWrapped(tostring(self.unit.tag) .. " HP: " .. tostring(self.hp)) -- 54
		end) -- 54
		local result -- 55
		changed, result = Checkbox("Physics Debug", world.showDebug) -- 55
		if changed then -- 56
			world.showDebug = result -- 56
		end -- 56
		changed, showDecisionTrace = Checkbox("AI Debug", showDecisionTrace) -- 57
		if changed then -- 58
			playerGroup:each(function(self) -- 59
				self.unit.receivingDecisionTrace = showDecisionTrace -- 59
			end) -- 59
		end -- 58
		local _ -- 60
		changed, _ = Checkbox("Take Control (Enter / Start)", userControl) -- 60
		if changed then -- 61
			toggleRequested = true -- 61
		end -- 61
		if userControl then -- 62
			Separator() -- 63
			_, playerChoice = RadioButton("Male", playerChoice, 0) -- 64
			_, playerChoice = RadioButton("Female", playerChoice, 1) -- 65
			_, playerChoice = RadioButton("Zombie", playerChoice, 2) -- 66
			return TextWrapped("Move A/D, shoot J/X, jump K/A. Tab or Y switches character.") -- 67
		end -- 62
	end) -- 35
	local changed = toggleRequested or Keyboard:isKeyDown("Return") or Controller:isButtonDown(0, "start") -- 70
	if changed then -- 71
		toggleRequested = false -- 72
		userControl = not userControl -- 73
		Store.manualControl = userControl -- 74
		emit("ManualChanged", userControl) -- 75
	end -- 71
	if userControl then -- 76
		if Keyboard:isKeyDown("Tab") or Controller:isButtonDown(0, "y") then -- 77
			playerChoice = (playerChoice + 1) % 3 -- 78
		end -- 77
		if Store.controlPlayer == "Zombie" and not playerGroup:each(function(self) -- 80
			if self.unit.tag == "Zombie" then -- 81
				if self.hp <= 0 then -- 82
					self.player = nil -- 83
					self.unit.children.last:removeFromParent() -- 84
					self.unit.decisionTree = "" -- 85
					self.unit.tag = "ZombieDead" -- 86
					return false -- 87
				else -- 88
					return true -- 88
				end -- 82
			end -- 81
			return false -- 89
		end) then -- 79
			zombieGroup:each(function(self) -- 90
				if self.hp <= 0 then -- 91
					return false -- 91
				end -- 91
				self.player = true -- 92
				self.zombie = nil -- 93
				do -- 94
					local _with_0 = self.unit -- 94
					_with_0.tag = "Zombie" -- 95
					_with_0.group = PlayerGroup -- 96
					_with_0.decisionTree = "AI_PlayerControl" -- 97
					_with_0.sensity = 0 -- 98
					_with_0:addChild(Star({ -- 100
						y = 100, -- 100
						size = 18, -- 101
						borderColor = 0xffff8800, -- 102
						fillColor = 0x66ff8800, -- 103
						fillOrder = 1, -- 104
						lineOrder = 2 -- 105
					})) -- 99
					world.camera.followTarget = _with_0 -- 94
				end -- 94
				return true -- 107
			end) -- 90
		end -- 79
		if changed or Store.controlPlayer ~= characters[playerChoice + 1] then -- 108
			Store.controlPlayer = characters[playerChoice + 1] -- 109
			if Store.controlPlayer == "Zombie" and not playerGroup:each(function(self) -- 111
				return self.unit.tag == "Zombie" -- 111
			end) then -- 110
				zombieGroup:each(function(self) -- 112
					self.player = true -- 113
					self.zombie = nil -- 114
					do -- 115
						local _with_0 = self.unit -- 115
						_with_0.tag = "Zombie" -- 116
						_with_0.group = PlayerGroup -- 117
						_with_0:addChild(Star({ -- 119
							y = 100, -- 119
							size = 18, -- 120
							borderColor = 0xffff8800, -- 121
							fillColor = 0x66ff8800, -- 122
							fillOrder = 1, -- 123
							lineOrder = 2 -- 124
						})) -- 118
					end -- 115
					return true -- 126
				end) -- 112
			end -- 110
			playerGroup:each(function(self) -- 127
				if self.unit.tag == Store.controlPlayer then -- 128
					self.unit.decisionTree = "AI_PlayerControl" -- 129
					self.unit.sensity = 0 -- 130
					world.camera.followTarget = self.unit -- 131
				else -- 133
					do -- 133
						local _exp_0 = self.unit.tag -- 133
						if "KidM" == _exp_0 then -- 134
							self.unit.decisionTree = "AI_KidFollow" -- 134
						elseif "KidW" == _exp_0 then -- 135
							self.unit.decisionTree = "AI_KidSearch" -- 135
						elseif "Zombie" == _exp_0 then -- 136
							self.unit.decisionTree = "AI_Zombie" -- 136
						end -- 133
					end -- 133
					self.unit.sensity = 0.1 -- 137
				end -- 128
			end) -- 127
		end -- 108
	elseif changed then -- 138
		playerGroup:each(function(self) -- 139
			do -- 140
				local _exp_0 = self.unit.tag -- 140
				if "KidM" == _exp_0 then -- 141
					self.unit.decisionTree = "AI_KidFollow" -- 141
				elseif "KidW" == _exp_0 then -- 142
					self.unit.decisionTree = "AI_KidSearch" -- 142
				elseif "Zombie" == _exp_0 then -- 143
					self.unit.decisionTree = "AI_Zombie" -- 143
				end -- 140
			end -- 140
			self.unit.sensity = 0.1 -- 144
		end) -- 139
	end -- 76
	local target = world.camera.followTarget -- 146
	if target then -- 147
		local player = target.entity -- 148
		local decisionTrace = player.decisionTrace -- 149
		local lastDecision = decisions[#decisions] -- 150
		if lastDecision ~= decisionTrace then -- 151
			decisions[#decisions + 1] = decisionTrace -- 152
		end -- 151
		if #decisions > 5 then -- 153
			table.remove(decisions, 1) -- 153
		end -- 153
		lastDecisionTree = target.decisionTree -- 154
	end -- 147
	if showDecisionTrace then -- 156
		SetNextWindowPos(Vec2(width / 2 - 200, 10), "FirstUseEver") -- 157
		SetNextWindowSize(Vec2(400, 160), "FirstUseEver") -- 158
		return Begin("Decision Trace (" .. tostring(lastDecisionTree) .. ")", { -- 159
			"NoSavedSettings" -- 159
		}, function() -- 159
			return Text(table.concat(decisions, "\n")) -- 160
		end) -- 159
	end -- 156
end) -- 31
do -- 162
	local _with_0 = Observer("Add", { -- 162
		"group", -- 162
		"unit", -- 162
		"player", -- 162
		"stared" -- 162
	}) -- 162
	_with_0:watch(function(_entity, _group, unit) -- 163
		unit:addChild(Star({ -- 165
			y = 100, -- 165
			size = 18, -- 166
			borderColor = 0xff66ccff, -- 167
			fillColor = 0x6666ccff, -- 168
			fillOrder = 1, -- 169
			lineOrder = 2 -- 170
		})) -- 164
		return false -- 163
	end) -- 163
end -- 162
local _with_0 = Observer("Add", { -- 173
	"unit", -- 173
	"player" -- 173
}) -- 173
_with_0:watch(function(_entity, unit) -- 174
	unit.receivingDecisionTrace = true -- 174
	return false -- 174
end) -- 174
return _with_0 -- 173
