local mod = TheArchaeologist
local enums = mod.Enums
local players = enums.PlayerType
local modules = mod.Modules
local Player = modules.PLAYER
local Helpers = modules.HELPERS
local MaskMod = modules.MASKS
local Masks = enums.Mask

--- Hace muchos años las 4 naciones vivían en armonía xdXDDD
local MaskCycle = {
    [Masks.NONE] = Masks.CHAAC,
    [Masks.CHAAC] = Masks.PACHAMAMA,
    [Masks.PACHAMAMA] = Masks.ITOM_ACHAI,
    [Masks.ITOM_ACHAI] = Masks.KON,
    [Masks.KON] = Masks.NONE,
}

---@param player EntityPlayer
mod:AddCallback(ModCallbacks.MC_POST_PLAYER_INIT, function(_, player)
    if not Player.IsModJamChar(player) then return end

    MaskMod.SetMask(player, Masks.NONE)
end)

---@param player EntityPlayer
mod:AddCallback(ModCallbacks.MC_POST_PLAYER_UPDATE, function(_, player)
    if not Player.IsModJamChar(player) then return end
    if not Input.IsActionTriggered(ButtonAction.ACTION_DROP, player.ControllerIndex) then return end

    local Data = Helpers.GetPersistentEntityData(player)

    MaskMod.SetMask(player, MaskCycle[MaskMod.GetMask(player)])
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

        HudHelper.RenderFont(MaskMod.GetMask(player), playerpos + Vector(-15, -50))
	end
}, HudHelper.HUDType.EXTRA)
