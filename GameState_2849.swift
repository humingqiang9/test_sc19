enum GameState {
    case waitingForPlayers
    case playing(currentLevel: Int, score: Int)
    case gameOver(finalScore: Int, playerName: String)
    case paused(reason: String)
}