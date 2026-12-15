execute unless score #lift_arrived qt matches 1.. run return 0
# Return the lift car and gathered players to the rail-level platform.
clone ~15 ~16 ~-10 ~21 ~18 ~-5 ~15 ~1 ~-10 replace move
execute positioned ~15.3 ~16 ~-9.7 as @a[gamemode=survival,dx=5.4,dy=3,dz=4.4] at @s run tp @s ~ ~-15 ~
setblock ~18 ~2 ~-5 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-5 ~1 ~9 minecraft:lever[face=floor,facing=north,powered=false]
scoreboard players set #lift_arrived qt 0
function quiet_trace:audio/request {cue:"minecraft:block.piston.contract voice @a[gamemode=survival,distance=..24] ~18 ~2 ~-8 0.28 0.62",key:"23",targets:"@a[gamemode=survival,distance=..24]"}
tellraw @a[gamemode=survival,distance=..28] {text:"The freight car descends. Its counterweight does not move until the doors close.",color:"gray"}
