TheArchaeologist = RegisterMod("The Archaeologist (ModJam 2026)", 1) ---@class ModReference
local mod = TheArchaeologist

include("resources.scripts.definitions")

TheArchaeologist.Modules = {
    HELPERS = include("resources.scripts.modules.Helpers"),
    MASKS = include("resources.scripts.modules.Masks"),
    PLAYER = include("resources.scripts.modules.Player"),
}

include("resources.scripts.libs.Hud_Helper")
include("resources.scripts.entities.players.Archaeologist")
include("include")