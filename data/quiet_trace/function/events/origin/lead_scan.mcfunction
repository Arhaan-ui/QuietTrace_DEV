# The origin marker is removed as soon as the survey case is activated.
execute if score #originfound qt matches 1.. as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run forceload remove ~ ~
execute if score #originfound qt matches 1.. run kill @e[type=minecraft:marker,tag=qt_origin]
execute if score #originfound qt matches 0 if score #leadcd qt matches 1.. run scoreboard players remove #leadcd qt 1
execute in minecraft:overworld if score #originfound qt matches 0 if score #leadcd qt matches 0 if entity @a[gamemode=survival,distance=..40] store result score #leadroll qt run random value 1..100
execute in minecraft:overworld if score #originfound qt matches 0 if score #leadcd qt matches 0 if score #leadroll qt matches 1..25 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~160 ~1 ~96 positioned over motion_blocking_no_leaves run function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.95 0.52",key:"1",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #originfound qt matches 0 if score #leadcd qt matches 0 if score #leadroll qt matches 1..25 run scoreboard players set #leadcd qt 4
