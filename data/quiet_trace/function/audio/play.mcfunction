execute if score #audio_silence qt matches 1 run return 0
scoreboard players set #audio_played qt 0
$execute store success score #audio_played qt run playsound $(cue)
$execute if score #audio_played qt matches 1 as $(targets) if entity @s[type=minecraft:player] run function quiet_trace:audio/mark_listener {key:"$(key)"}
