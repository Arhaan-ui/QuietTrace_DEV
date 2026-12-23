execute unless entity @a[gamemode=survival,distance=..36] run return 0
function quiet_trace:audio/check_legacy
execute if score #legacy_audio_unsafe qt matches 1 run return 0
scoreboard players set #finaltimer qt 0
scoreboard players set #audio_silence qt 0
scoreboard players set #audio_owner qt 2
scoreboard players set #final_wait qt 40
function quiet_trace:audio/stop_owned
