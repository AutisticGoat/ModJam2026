ModJam2026 = RegisterMod("ModJam2026", 1) ---@class ModReference
local mod = ModJam2026

include("resources.scripts.definitions")

ModJam2026.Modules = {
    HELPERS = include("resources.scripts.modules.Helpers"),
    MASKS = include("resources.scripts.modules.Masks"),
    PLAYER = include("resources.scripts.modules.Player"),
}

include("resources.scripts.libs.Hud_Helper")
include("resources.scripts.entities.players.PlayerA")
include("include")