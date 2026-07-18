import "GameTypes"
import "GameCallbacks"
import "Mods"


var game_state: GameState

in StartRound : exec

let StartDay : exec
let StartNight : exec


let day_timer = Timer(30, StartDay)
let night_timer = Timer(30, StartNight)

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
            game_state.days += 1
            emit StartDay
        }
    }
}

on StartDay {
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