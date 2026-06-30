local mod = ModJam2026 
local enums = mod.Enums
local players = enums.PlayerType
local modules = mod.Modules
local Player = modules.PLAYER
local Helpers = modules.HELPERS

local Masks = {
    ["Mask1"] = "Mask2",
    ["Mask2"] = "Mask3",
    ["Mask3"] = "Mask4",
    ["Mask4"] = "Mask1",
}

---@param player EntityPlayer
mod:AddCallback(ModCallbacks.MC_POST_PLAYER_INIT, function(_, player)
    if not Player.IsModJamChar(player) then return end

    local Data = Helpers.GetPersistentEntityData(player)
    Data.Mask = "Mask1"
end)

---@param player EntityPlayer
mod:AddCallback(ModCallbacks.MC_POST_PLAYER_UPDATE, function(_, player)
    if not Player.IsModJamChar(player) then return end
    if not Input.IsActionTriggered(ButtonAction.ACTION_DROP, player.ControllerIndex) then return end

    local Data = Helpers.GetPersistentEntityData(player)

    Data.Mask = Masks[Data.Mask]
end)

HudHelper.RegisterHUDElement({
	Name = "MaskTypeRendererPlaceHolder",
	Priority = HudHelper.Priority.NORMAL,
	Condition = function()
        return true
	end,
	XPadding = 0,
	YPadding = 0,
	OnRender = function(player)
		if RoomTransition:GetTransitionMode() == 3 then return end
		local playerpos = Isaac.WorldToScreen(player.Position)
        local data = Helpers.GetPersistentEntityData(player)

        HudHelper.RenderFont(data.Mask, playerpos + Vector(-15, -50))
	end
}, HudHelper.HUDType.EXTRA)
