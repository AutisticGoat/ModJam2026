local mod = TheArchaeologist
local enums = mod.Enums
local players = enums.PlayerType
local tables = enums.Tables
local Player = {}

---@param player EntityPlayer
function Player.HasBirthright(player)
	return player:HasCollectible(CollectibleType.COLLECTIBLE_BIRTHRIGHT)
end

--- @param player EntityPlayer
--- @param tainted? boolean
--- @return boolean
function Player.IsModJamChar(player, tainted)
    return player:GetPlayerType() == players.PLAYER_ARCHAEOLOGIST
end

---@param player EntityPlayer
---@param CheckInput boolean?
---@return boolean
function Player.IsPlayerMoving(player, CheckInput)
	CheckInput = CheckInput or false
	if CheckInput then
		local idx = player.ControllerIndex
		return (
			Input.IsActionPressed(ButtonAction.ACTION_DOWN, idx) or
			Input.IsActionPressed(ButtonAction.ACTION_UP, idx) or
			Input.IsActionPressed(ButtonAction.ACTION_LEFT, idx) or
			Input.IsActionPressed(ButtonAction.ACTION_RIGHT, idx) 
		)
	else
		local mov = player:GetMovementVector()
		return mov.X ~= 0 or mov.Y ~= 0
	end
end

---@param player EntityPlayer
---@return boolean
function Player.IsShootTriggered(player)
	local idx = player.ControllerIndex
	return (
		Input.IsActionTriggered(ButtonAction.ACTION_SHOOTDOWN, idx) or
		Input.IsActionTriggered(ButtonAction.ACTION_SHOOTLEFT, idx) or
		Input.IsActionTriggered(ButtonAction.ACTION_SHOOTRIGHT, idx) or
		Input.IsActionTriggered(ButtonAction.ACTION_SHOOTUP, idx)
	)
end

---@param player EntityPlayer
---@return Vector
function Player.GetAimingDirection(player)
	if
		player:HasCollectible(CollectibleType.COLLECTIBLE_MARKED) or
		player:HasCollectible(CollectibleType.COLLECTIBLE_ANALOG_STICK) or
		player:HasCollectible(CollectibleType.COLLECTIBLE_EYE_OF_THE_OCCULT) or
		player:HasCollectible(CollectibleType.COLLECTIBLE_EPIC_FETUS) or
		player:HasCollectible(CollectibleType.COLLECTIBLE_LUDOVICO_TECHNIQUE)
	then
		return player:GetAimDirection()
	end
	return tables.DirectionToVector[player:GetFireDirection()]
end

---@param player EntityPlayer
---@param CheckInput? boolean
---@return boolean
function Player.IsPlayerShooting(player, CheckInput)
	CheckInput = CheckInput or false
	if CheckInput then
		local idx = player.ControllerIndex
		return (
			Input.IsActionPressed(ButtonAction.ACTION_SHOOTDOWN, idx) or
			Input.IsActionPressed(ButtonAction.ACTION_SHOOTLEFT, idx) or
			Input.IsActionPressed(ButtonAction.ACTION_SHOOTRIGHT, idx) or
			Input.IsActionPressed(ButtonAction.ACTION_SHOOTUP, idx)
		)
	else
		local aim = Player.GetAimingDirection(player)
		return (aim.X ~= 0 or aim.Y ~= 0)
	end
end


---comment
---@param firedelay number
---@param val number
---@param IsMult boolean
---@return number
function Player.tearsUp(firedelay, val, IsMult)
    local currentTears = 30 / (firedelay + 1)
    local newTears = currentTears + val 
	if IsMult == true then
		newTears = currentTears * val
	end
    return math.max((30 / newTears) - 1, -0.75)
end

---comment
---@param range number
---@param val number
---@return number
function Player.rangeUp(range, val)
    local currentRange = range / 40.0
    local newRange = currentRange + val
    return math.max(1.0, newRange) * 40.0
end

---@param player EntityPlayer
function Player.GetNumTears(player)
	return player:GetMultiShotParams(player:GetWeapon(1):GetWeaponType()):GetNumTears()
end	


return Player