scoreboard players set #audio_played qt 0
execute unless score #audio_owner qt matches 0 run return 0
execute unless score #audio_busy qt matches 0 run return 0
$function quiet_trace:audio/play {cue:"$(cue)",key:"$(key)",targets:"$(targets)"}
$execute if score #audio_played qt matches 1 run scoreboard players set #audio_key qt $(key)
execute if score #audio_played qt matches 1 run function quiet_trace:audio/window
execute if score #audio_played qt matches 1 run scoreboard players operation #audio_busy qt = #audio_window qt
