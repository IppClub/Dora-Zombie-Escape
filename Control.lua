-- [yue]: Control.yue
local _ENV = Dora(Dora.Platformer) -- 9
local CircleButton = require("UI.Control.Basic.CircleButton") -- 10
local Data <const> = Data -- 11
local Group <const> = Group -- 11
local AlignNode <const> = AlignNode -- 11
local Menu <const> = Menu -- 11
local Vec2 <const> = Vec2 -- 11
local Size <const> = Size -- 11
local math <const> = math -- 11
local Director <const> = Director -- 11
local emit <const> = emit -- 11
local Keyboard <const> = Keyboard -- 11
local Controller <const> = Controller -- 11
local Node <const> = Node -- 11
local Store = Data.store -- 13
Store.controlPlayer = "KidW" -- 15
local playerGroup = Group({ -- 16
	"player" -- 16
}) -- 16
local touch = { } -- 17
local updatePlayerControl -- 18
updatePlayerControl = function(key, flag) -- 18
	touch[key] = flag -- 19
end -- 18
local applyControl -- 20
applyControl = function(key, flag) -- 20
	local player = playerGroup:find(function(self) -- 21
		return self.unit.tag == Store.controlPlayer -- 21
	end) -- 21
	if player then -- 21
		player.unit.data[key] = flag -- 22
	end -- 21
end -- 20
local pad -- 24
do -- 24
	local _with_0 = AlignNode(true) -- 24
	_with_0:css('flex-direction: column-reverse') -- 25
	_with_0.visible = false -- 26
	_with_0:addChild((function() -- 27
		local _with_1 = AlignNode() -- 27
		_with_1:css("\n			width: auto;\n			height: 60;\n			margin: 0, 20, 40;\n			flex-direction: row;\n			justify-content: space-between\n		") -- 28
		_with_1:addChild((function() -- 35
			local _with_2 = AlignNode() -- 35
			_with_2:css('height: 60; width: 0') -- 36
			_with_2:addChild((function() -- 37
				local _with_3 = Menu() -- 37
				_with_3.anchor = Vec2.zero -- 38
				_with_3.size = Size(130, 60) -- 39
				_with_3:addChild((function() -- 40
					local _with_4 = CircleButton({ -- 41
						text = "Left", -- 41
						radius = 60, -- 42
						fontSize = math.floor(36) -- 43
					}) -- 40
					_with_4.scaleX = 0.5 -- 45
					_with_4.scaleY = 0.5 -- 45
					_with_4.anchor = Vec2.zero -- 46
					_with_4:slot("TapBegan", function() -- 47
						return updatePlayerControl("keyLeft", true) -- 47
					end) -- 47
					_with_4:slot("TapEnded", function() -- 48
						return updatePlayerControl("keyLeft", false) -- 48
					end) -- 48
					return _with_4 -- 40
				end)()) -- 40
				_with_3:addChild((function() -- 49
					local _with_4 = CircleButton({ -- 50
						text = "Right", -- 50
						x = 70, -- 51
						radius = 60, -- 52
						fontSize = math.floor(36) -- 53
					}) -- 49
					_with_4.scaleX = 0.5 -- 55
					_with_4.scaleY = 0.5 -- 55
					_with_4.anchor = Vec2.zero -- 56
					_with_4:slot("TapBegan", function() -- 57
						return updatePlayerControl("keyRight", true) -- 57
					end) -- 57
					_with_4:slot("TapEnded", function() -- 58
						return updatePlayerControl("keyRight", false) -- 58
					end) -- 58
					return _with_4 -- 49
				end)()) -- 49
				return _with_3 -- 37
			end)()) -- 37
			return _with_2 -- 35
		end)()) -- 35
		_with_1:addChild((function() -- 59
			local _with_2 = AlignNode() -- 59
			_with_2:css('height: 60; width: 0') -- 60
			_with_2:addChild((function() -- 61
				local _with_3 = Menu() -- 61
				_with_3.anchor = Vec2(1, 0) -- 62
				_with_3.size = Size(130, 60) -- 63
				_with_3:addChild((function() -- 64
					local _with_4 = CircleButton({ -- 65
						text = "Jump", -- 65
						radius = 60, -- 66
						fontSize = math.floor(36) -- 67
					}) -- 64
					_with_4.scaleX = 0.5 -- 69
					_with_4.scaleY = 0.5 -- 69
					_with_4.anchor = Vec2.zero -- 70
					_with_4:slot("TapBegan", function() -- 71
						return updatePlayerControl("keyUp", true) -- 71
					end) -- 71
					_with_4:slot("TapEnded", function() -- 72
						return updatePlayerControl("keyUp", false) -- 72
					end) -- 72
					return _with_4 -- 64
				end)()) -- 64
				_with_3:addChild((function() -- 73
					local _with_4 = CircleButton({ -- 74
						text = "Shoot", -- 74
						x = 70, -- 75
						radius = 60, -- 76
						fontSize = math.floor(36) -- 77
					}) -- 73
					_with_4.scaleX = 0.5 -- 79
					_with_4.scaleY = 0.5 -- 79
					_with_4.anchor = Vec2.zero -- 80
					_with_4:slot("TapBegan", function() -- 81
						return updatePlayerControl("keyShoot", true) -- 81
					end) -- 81
					_with_4:slot("TapEnded", function() -- 82
						return updatePlayerControl("keyShoot", false) -- 82
					end) -- 82
					return _with_4 -- 73
				end)()) -- 73
				return _with_3 -- 61
			end)()) -- 61
			return _with_2 -- 59
		end)()) -- 59
		return _with_1 -- 27
	end)()) -- 27
	_with_0:addTo((function() -- 83
		local _with_1 = Director.ui -- 83
		_with_1.renderGroup = true -- 84
		return _with_1 -- 83
	end)()) -- 83
	pad = _with_0 -- 24
end -- 24
do -- 86
	local _with_0 = AlignNode(true) -- 86
	_with_0:css("flex-direction: column; padding: 20") -- 87
	_with_0:addChild((function() -- 88
		local _with_1 = AlignNode() -- 88
		_with_1:css("width: 72; height: 72") -- 89
		_with_1:addChild((function() -- 90
			local _with_2 = CircleButton({ -- 91
				text = "Play\nAI", -- 91
				radius = 36, -- 92
				fontSize = 19 -- 93
			}) -- 90
			_with_2.position = Vec2(36, 36) -- 95
			_with_2:slot("Tapped", function() -- 96
				return emit("ToggleManual") -- 96
			end) -- 96
			return _with_2 -- 90
		end)()) -- 90
		return _with_1 -- 88
	end)()) -- 88
	_with_0:addTo(Director.ui) -- 97
end -- 86
pad:gslot("ManualChanged", function(manual) -- 98
	pad.visible = manual -- 99
	touch = { } -- 100
end) -- 98
local keyboardControl -- 102
keyboardControl = function() -- 102
	if not Store.manualControl then -- 103
		return -- 103
	end -- 103
	applyControl("keyLeft", touch.keyLeft or Keyboard:isKeyPressed("A") or Controller:isButtonPressed(0, "dpleft") or Controller:getAxis(0, "leftx") < -0.3) -- 104
	applyControl("keyRight", touch.keyRight or Keyboard:isKeyPressed("D") or Controller:isButtonPressed(0, "dpright") or Controller:getAxis(0, "leftx") > 0.3) -- 105
	applyControl("keyUp", touch.keyUp or Keyboard:isKeyPressed("K") or Controller:isButtonPressed(0, "a")) -- 106
	return applyControl("keyShoot", touch.keyShoot or Keyboard:isKeyPressed("J") or Controller:isButtonPressed(0, "x")) -- 107
end -- 102
local _with_0 = Node() -- 109
_with_0:schedule(keyboardControl) -- 110
return _with_0 -- 109
