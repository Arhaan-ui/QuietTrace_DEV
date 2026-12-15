scoreboard players set #audio_played qt 0
# Keep the first cue within hearing range of the actual camp.
execute positioned ~ ~1 ~ run function quiet_trace:audio/dispatch {cue:"minecraft:block.gravel.step voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.34 0.72",key:"11",targets:"@a[gamemode=survival,distance=..32]"}
execute unless score #audio_played qt matches 1 run return 0
execute positioned ~ ~1 ~ run particle minecraft:ash ~ ~ ~ 0.12 0.12 0.12 0.002 5 force @a[gamemode=survival,distance=..24]
tag @a[gamemode=survival,distance=..32] add qt_opening_heard
