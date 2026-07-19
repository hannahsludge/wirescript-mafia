import "GameTypes"
import "GameCallbacks"
import "Mods"


var script_names

var inited: bool = false

var game_state: GameState
var player_data: PlayerState[] = []
var players_readied: bool[] = [false,false,false,false,false,false,false,false,false,false]

in player_refs : entity[]
in any_players : bool

var all_scripts : string[] = ["Random"]
var votes_for_scripts : int[] = []
var player_script_votes : int[] = []

let StartRound : exec
let StartDay : exec
let StartNight : exec


let day_timer = Timer(30, StartDay)
let night_timer = Timer(30, StartNight)

let Tick = ServerUptime()

mod Init() {
    ScriptsRegistered(ref all_scripts)
    votes_for_scripts.resize(all_scripts.length(), 0)
    player_script_votes.resize(10, 0)
}

on Tick {
    if (!inited) {
        Init()
    }
    var current_player_idx = 0
    mod PerPlayerTicker(player_idx: ref int) {
        let plr = player_refs[player_idx]
        var playerTargets = []
        playerTargets.clear()
        PlayerTick(ref game_state, player_idx)
        if (game_state.started) {
            GetValidTargets(ref game_state, player_idx, ref playerTargets)   
        } else {
            DisplayText(plr, ("SELECTED SCRIPT\n" .. all_scripts[player_script_votes[player_idx]]), scaleX = 5, scaleY = 5)
        }
        player_idx += 1
    }

    game_state.players.copyFrom(player_refs)
    PerPlayerTicker(ref current_player_idx)
    PerPlayerTicker(ref current_player_idx)
    PerPlayerTicker(ref current_player_idx)
    PerPlayerTicker(ref current_player_idx)
    PerPlayerTicker(ref current_player_idx)
    PerPlayerTicker(ref current_player_idx)
    PerPlayerTicker(ref current_player_idx)
    PerPlayerTicker(ref current_player_idx)
    PerPlayerTicker(ref current_player_idx)
    PerPlayerTicker(ref current_player_idx)
}

on StartRound {
    var player_idx: int = 0
    RoundStarted(ref game_state)
    let PlayerIterator : exec
    on PlayerIterator {
        PlayerStarted(ref game_state, player_idx)
        player_idx += 1
        let players = game_state.players
        if (player_idx < (players.length())) {
            buffer emit PlayerIterator
        } else {
            emit StartDay
        }
    }
}

on StartDay {
    game_state.days += 1
    DayStarted(ref game_state)
}

on day_timer.Expired {
    emit StartNight
}

on StartNight {
    NightStarted(ref game_state)
}

on night_timer.Expired {
    emit StartDay
}