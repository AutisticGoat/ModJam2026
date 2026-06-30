local game = Game()

TheArchaeologist.Enums = {
    PlayerType = {
        PLAYER_ARCHAEOLOGIST = Isaac.GetPlayerTypeByName("The Archaeologist")
    },
    Utils = {
        GAME = game,
        LEVEL = game:GetLevel(),
        SFX = SFXManager(),
        ROOM = function () return game:GetRoom() end
    },
    ---@enum Mask
    Mask = {
        NONE = "none",
        ITOM_ACHAI = "Itom Achai",
        CHAAC = "Chaac",
        PACHAMAMA = "Pachamama",
        KON = "Kon"
    }
}