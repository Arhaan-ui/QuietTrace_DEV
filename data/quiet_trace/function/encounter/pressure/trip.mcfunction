scoreboard players set @s qt -80
scoreboard players set @s qt_echo 0
fill ~-4 ~9 ~-17 ~-4 ~9 ~-17 minecraft:shroomlight replace minecraft:verdant_froglight
fill ~4 ~9 ~-17 ~4 ~9 ~-17 minecraft:shroomlight replace minecraft:verdant_froglight
tellraw @a[gamemode=survival,distance=..32] {text:"The recorder shook loose. Check the four lamps. Try again in four seconds. Hold the green wool for the last two seconds.",color:"red"}
execute positioned ~0 ~3 ~-24 run function quiet_trace:audio/dispatch {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..32] ~ ~ ~ 1.5 0.52",key:"13",targets:"@a[gamemode=survival,distance=..32]"}
