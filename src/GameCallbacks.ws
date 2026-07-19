
import "GameTypes"
callback RoundStarted(game_state: ref GameState) {
}
callback DayStarted(game_state: ref GameState) {
}
callback NightStarted(game_state: ref GameState) {
}
callback PlayerTick(game_state: ref GameState, player_index: int) {
}
callback PlayerStarted(game_state: ref GameState, player_index: int) {
}
callback GetValidTargets(game_state: ref GameState, player_index: int, targets: ref int[]) {
}
callback ScriptsRegistered(script_names: ref string[]) {
}
callback ScriptSelected(script_name: string, roles: ref string[]) {
}