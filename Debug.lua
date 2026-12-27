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
local Keyboard <const> = Keyboard -- 11
local Controller <const> = Controller -- 11
local Separator <const> = Separator -- 11
local RadioButton <const> = RadioButton -- 11
local Director <const> = Director -- 11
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
local playerChoice = 1 -- 23
local controlChoice -- 24
do -- 24
	local _exp_0 = App.platform -- 24
	if "iOS" == _exp_0 or "Android" == _exp_0 or "macOS" == _exp_0 then -- 25
		controlChoice = 0 -- 25
	else -- 26
		controlChoice = 1 -- 26
	end -- 24
end -- 24
local camZoom = world.camera.zoom -- 27
local decisions = { } -- 28
local showDecisionTrace = false -- 29
local lastDecisionTree = "" -- 30
local _anon_func_0 = function(controlChoice) -- 139
	if controlChoice == 1 then -- 139
		return "Keyboard: Left(A), Right(D), Shoot(J), Jump(K)" -- 140
	else -- 141
		return "TouchPad: Use buttons in lower screen to control unit." -- 141
	end -- 139
end -- 139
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
		changed, userControl = Checkbox("Take Control (Enter / Start)", userControl) -- 60
		if Keyboard:isKeyDown("Return") or Controller:isButtonDown(0, "start") then -- 61
			userControl = not userControl -- 62
			changed = true -- 63
		end -- 61
		Store.manualControl = userControl -- 64
		if userControl then -- 65
			if Store.controlPlayer == "Zombie" and not playerGroup:each(function(self) -- 67
				if self.unit.tag == "Zombie" then -- 68
					if self.hp <= 0 then -- 69
						self.player = nil -- 70
						self.unit.children.last:removeFromParent() -- 71
						self.unit.decisionTree = "" -- 72
						self.unit.tag = "ZombieDead" -- 73
						return false -- 74
					else -- 75
						return true -- 75
					end -- 69
				end -- 68
				return false -- 76
			end) then -- 66
				zombieGroup:each(function(self) -- 77
					if self.hp <= 0 then -- 78
						return false -- 78
					end -- 78
					self.player = true -- 79
					self.zombie = nil -- 80
					do -- 81
						local _with_0 = self.unit -- 81
						_with_0.tag = "Zombie" -- 82
						_with_0.group = PlayerGroup -- 83
						_with_0.decisionTree = "AI_PlayerControl" -- 84
						_with_0.sensity = 0 -- 85
						_with_0:addChild(Star({ -- 87
							y = 100, -- 87
							size = 18, -- 88
							borderColor = 0xffff8800, -- 89
							fillColor = 0x66ff8800, -- 90
							fillOrder = 1, -- 91
							lineOrder = 2 -- 92
						})) -- 86
						world.camera.followTarget = _with_0 -- 81
					end -- 81
					return true -- 94
				end) -- 77
			end -- 66
			Separator() -- 95
			local pressedA, choice = RadioButton("Male", playerChoice, 0) -- 96
			if pressedA then -- 97
				playerChoice = choice -- 97
			end -- 97
			local pressedB -- 98
			pressedB, choice = RadioButton("Female", playerChoice, 1) -- 98
			if pressedB then -- 99
				playerChoice = choice -- 99
			end -- 99
			local pressedC -- 100
			pressedC, choice = RadioButton("Zombie", playerChoice, 2) -- 100
			if pressedC then -- 101
				playerChoice = choice -- 101
			end -- 101
			if pressedA or pressedB or pressedC or changed then -- 102
				if 0 == playerChoice then -- 104
					Store.controlPlayer = "KidM" -- 104
				elseif 1 == playerChoice then -- 105
					Store.controlPlayer = "KidW" -- 105
				elseif 2 == playerChoice then -- 106
					Store.controlPlayer = "Zombie" -- 106
				end -- 103
				if Store.controlPlayer == "Zombie" and not playerGroup:each(function(self) -- 108
					return self.unit.tag == "Zombie" -- 108
				end) then -- 107
					zombieGroup:each(function(self) -- 109
						self.player = true -- 110
						self.zombie = nil -- 111
						do -- 112
							local _with_0 = self.unit -- 112
							_with_0.tag = "Zombie" -- 113
							_with_0.group = PlayerGroup -- 114
							_with_0:addChild(Star({ -- 116
								y = 100, -- 116
								size = 18, -- 117
								borderColor = 0xffff8800, -- 118
								fillColor = 0x66ff8800, -- 119
								fillOrder = 1, -- 120
								lineOrder = 2 -- 121
							})) -- 115
						end -- 112
						return true -- 123
					end) -- 109
				end -- 107
				playerGroup:each(function(self) -- 124
					if self.unit.tag == Store.controlPlayer then -- 125
						self.unit.decisionTree = "AI_PlayerControl" -- 126
						self.unit.sensity = 0 -- 127
						world.camera.followTarget = self.unit -- 128
					else -- 130
						do -- 130
							local _exp_0 = self.unit.tag -- 130
							if "KidM" == _exp_0 then -- 131
								self.unit.decisionTree = "AI_KidFollow" -- 131
							elseif "KidW" == _exp_0 then -- 132
								self.unit.decisionTree = "AI_KidSearch" -- 132
							elseif "Zombie" == _exp_0 then -- 133
								self.unit.decisionTree = "AI_Zombie" -- 133
							end -- 130
						end -- 130
						self.unit.sensity = 0.1 -- 134
					end -- 125
				end) -- 124
			end -- 102
			if changed then -- 135
				Store.keyboardEnabled = controlChoice == 1 -- 136
				Director.ui.children.first.visible = controlChoice == 0 -- 137
			end -- 135
			Separator() -- 138
			TextWrapped(_anon_func_0(controlChoice)) -- 139
			Separator() -- 142
			pressedA, choice = RadioButton("TouchPad", controlChoice, 0) -- 143
			if pressedA then -- 144
				controlChoice = choice -- 145
				Store.keyboardEnabled = false -- 146
				Director.ui:eachChild(function(self) -- 147
					self.visible = true -- 147
				end) -- 147
			end -- 144
			pressedB, choice = RadioButton("Keyboard", controlChoice, 1) -- 148
			if pressedB then -- 149
				controlChoice = choice -- 150
				Store.keyboardEnabled = true -- 151
				Director.ui.children.first.visible = false -- 152
			end -- 149
		elseif changed then -- 153
			playerGroup:each(function(self) -- 154
				do -- 155
					local _exp_0 = self.unit.tag -- 155
					if "KidM" == _exp_0 then -- 156
						self.unit.decisionTree = "AI_KidFollow" -- 156
					elseif "KidW" == _exp_0 then -- 157
						self.unit.decisionTree = "AI_KidSearch" -- 157
					elseif "Zombie" == _exp_0 then -- 158
						self.unit.decisionTree = "AI_Zombie" -- 158
					end -- 155
				end -- 155
				self.unit.sensity = 0.1 -- 159
			end) -- 154
			Store.keyboardEnabled = false -- 160
			Director.ui.children.first.visible = false -- 161
		end -- 65
	end) -- 35
	local target = world.camera.followTarget -- 163
	if target then -- 164
		local player = target.entity -- 165
		local decisionTrace = player.decisionTrace -- 166
		local lastDecision = decisions[#decisions] -- 167
		if lastDecision ~= decisionTrace then -- 168
			decisions[#decisions + 1] = decisionTrace -- 169
		end -- 168
		if #decisions > 5 then -- 170
			table.remove(decisions, 1) -- 170
		end -- 170
		lastDecisionTree = target.decisionTree -- 171
	end -- 164
	if showDecisionTrace then -- 173
		SetNextWindowPos(Vec2(width / 2 - 200, 10), "FirstUseEver") -- 174
		SetNextWindowSize(Vec2(400, 160), "FirstUseEver") -- 175
		return Begin("Decision Trace (" .. tostring(lastDecisionTree) .. ")", { -- 176
			"NoSavedSettings" -- 176
		}, function() -- 176
			return Text(table.concat(decisions, "\n")) -- 177
		end) -- 176
	end -- 173
end) -- 31
do -- 179
	local _with_0 = Observer("Add", { -- 179
		"group", -- 179
		"unit", -- 179
		"player", -- 179
		"stared" -- 179
	}) -- 179
	_with_0:watch(function(_entity, _group, unit) -- 180
		unit:addChild(Star({ -- 182
			y = 100, -- 182
			size = 18, -- 183
			borderColor = 0xff66ccff, -- 184
			fillColor = 0x6666ccff, -- 185
			fillOrder = 1, -- 186
			lineOrder = 2 -- 187
		})) -- 181
		return false -- 180
	end) -- 180
end -- 179
local _with_0 = Observer("Add", { -- 190
	"unit", -- 190
	"player" -- 190
}) -- 190
_with_0:watch(function(_entity, unit) -- 191
	unit.receivingDecisionTrace = true -- 191
	return false -- 191
end) -- 191
return _with_0 -- 190
