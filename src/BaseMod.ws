import "GameTypes"
import "GameCallbacks"

var BaseMod_Script_ClassicMafia_Roles = ["Innocent", "Innocent", "Mafia"]

callback ScriptsRegistered(script_names: ref string[]) {
    script_names.push("Classic Mafia")
}


callback ScriptSelected(script_name: string, roles: ref string[]) {
    if (script_name == "Classic Mafia") {
        roles.copyFrom(BaseMod_Script_ClassicMafia_Roles)
    }
}