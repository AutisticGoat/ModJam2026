local game = Game()

ModJam2026.Enums = {
    PlayerType = {
        PLAYER_MODJAM_A = Isaac.GetPlayerTypeByName("ModJamChar")
    },
    Utils = {
        GAME = game,
        LEVEL = game:GetLevel(),
        SFX = SFXManager(),
        ROOM = function () return game:GetRoom() end
    },
}