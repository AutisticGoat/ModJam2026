local mod = TheArchaeologist
-- local Mask = mod.Enums.Mask
local Masks = {}

---@param player EntityPlayer
function Masks.GetMask(player)
    local perData = mod.Modules.HELPERS.GetPersistentEntityData(player)

    return perData.Mask --[[@as Mask]]
end

---@param player EntityPlayer
---@param mask Mask
function Masks.SetMask(player, mask)
    local perData = mod.Modules.HELPERS.GetPersistentEntityData(player)

    perData.Mask = mask
end

return Masks