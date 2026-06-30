local mod = TheArchaeologist
local enums = mod.Enums
local game = enums.Utils.GAME
local Helpers = {}

function Helpers.GetScreenCenter()
	local room = game:GetRoom()
	local pos = room:WorldToScreenPosition(Vector(0,0)) - room:GetRenderScrollOffset() - game.ScreenShakeOffset
	local rx = pos.X + 60 * 26 / 40
	local ry = pos.Y + 140 * (26 / 40)
	return Vector(rx * 2 + 13 * 26, ry * 2 + 7 * 26) / 2
end

---@param entity Entity
---@return boolean	
function Helpers.IsEnemy(entity)
	return entity:IsVulnerableEnemy() and entity:IsActiveEnemy()
end

--[[Perform a Switch/Case-like selection.  
    `value` is used to index `cases`.  
    When `value` is `nil`, returns `default`.  
    **Note:** Type inference on this function is decent, but not perfect.
    You might want to use things such as [casting](https://luals.github.io/wiki/annotations/#as)
    the returned value.
    ]]
---@generic In, Out, Default
---@param value?    In
---@param cases     { [In]: Out }
---@param default?  Default
---@return Out|Default
function Helpers.When(value, cases, default)
    return value and cases[value] or default
end

--[[Perform a Switch/Case-like selection, like @{edithMod.When}, but takes a
    table of functions and runs the found matching case to return its result.  
    `value` is used to index `cases`.
    When `value` is `nil`, returns `default`, or runs it and returns its value if
    it is a function.  
    **Note:** Type inference on this function is decent, but not perfect.
    You might want to use things such as [casting](https://luals.github.io/wiki/annotations/#as)
    the returned value.
    ]]
---@generic In, Out, Default
---@param value?    In
---@param cases     { [In]: fun(): Out }
---@param default?  fun(): Default
---@return Out|Default
function Helpers.WhenEval(value, cases, default)
    local f = Helpers.When(value, cases)
    local v = (f and f()) or (default and default())
    return v
end

local MAX_POINTS = 32
local ANGLE_SEPARATION = 360 / MAX_POINTS
local LINE_SPRITE = Sprite("gfx/1000.021_tiny bug.anm2", true)
LINE_SPRITE:SetFrame("Dead", 0)

---@param entity Entity
---@param AreaSize number
function Helpers.RenderAreaOfEffect(entity, AreaSize)
	local hitboxPosition = entity.Position
	local renderPosition = Isaac.WorldToScreen(hitboxPosition) - Game().ScreenShakeOffset
	local offset = Isaac.WorldToScreen(hitboxPosition + Vector(0, AreaSize)) - renderPosition + Vector(0, 1)
	local segmentSize = offset:Distance(offset:Rotated(ANGLE_SEPARATION))
	LINE_SPRITE.Scale = Vector(segmentSize * 2 / 3, 0.5)
	
	for i = 1, MAX_POINTS do
		local angle = ANGLE_SEPARATION * i
		LINE_SPRITE.Rotation = angle
		LINE_SPRITE.Offset = offset:Rotated(angle)
		LINE_SPRITE:Render(renderPosition)
	end
end

---Triggers a push from
---@param pushed Entity
---@param pusher Entity
---@param strength number
---@param duration integer
---@param impactDamage boolean
function Helpers.TriggerPush(pushed, pusher, strength, duration, impactDamage)
	local dir = ((pusher.Position - pushed.Position) * -1):Resized(strength)
	pushed:AddKnockback(EntityRef(pusher), dir, duration, impactDamage)
end


---@param entity Entity
function Helpers.GetPtrHashEntity(entity)
	for _, matchEntity in pairs(Isaac.FindByType(entity.Type, entity.Variant, entity.SubType, false, false)) do
		if GetPtrHash(entity) == GetPtrHash(matchEntity) then
			return matchEntity
		end
	end
end

---Helper function that returns `EntityPlayer` from `EntityRef`
---@param EntityRef EntityRef
---@return EntityPlayer?
function Helpers.GetPlayerFromRef(EntityRef)
	local ent = EntityRef.Entity

	if not ent then return nil end
	local familiar = ent:ToFamiliar()
	return ent:ToPlayer() or Helpers.GetPlayerFromAttack(ent) or (familiar and familiar.Player) 
end

---
---@param entity Entity
---@return EntityPlayer?
function Helpers.GetPlayerFromAttack(entity)
	local check = entity.Parent or entity.SpawnerEntity

	if not check then return end

	local checkType = check.Type

	if checkType == EntityType.ENTITY_PLAYER then
		return Helpers.GetPtrHashEntity(check):ToPlayer()
	elseif check.Type == EntityType.ENTITY_FAMILIAR then
		return check:ToFamiliar().Player:ToPlayer()
	end

	return nil
end

---@param entity Entity
---@return table
function Helpers.GetPersistentEntityData(entity)
	local data, _ = EntitySaveStateManager.GetEntityData(TheArchaeologist, entity)
	return data
end

---@param ent Entity
---@return Vector
function Helpers.GetPlayerRenderPos(ent)
	local room = game:GetRoom()
	local entPos = room:WorldToScreenPosition(ent.Position)
	if room:IsMirrorWorld() then
		entPos.X = (Helpers.GetScreenCenter().X * 2 - entPos.X)
	end

	return entPos
end

return Helpers