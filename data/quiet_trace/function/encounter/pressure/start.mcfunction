scoreboard players operation @s qt_audio_epoch = #audio_epoch qt
scoreboard players set @s qt 500
scoreboard players set @s qt_echo 0
tellraw @a[gamemode=survival,distance=..32] {text:"25 seconds. Follow either yellow path upstairs. Keep one person on the green wool until the vibration stops.",color:"yellow"}
title @a[gamemode=survival,distance=..32] actionbar {text:"Climb the yellow stairs. Stand on the green wool.",color:"yellow"}
execute positioned ~0 ~2 ~10 run function quiet_trace:audio/dispatch {cue:"minecraft:block.piston.contract voice @a[gamemode=survival,distance=..32] ~ ~ ~ 1.15 0.62",key:"23",targets:"@a[gamemode=survival,distance=..32]"}
