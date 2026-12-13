# Return the lift car and gathered players to the rail-level platform.
clone ~15 ~16 ~-10 ~21 ~18 ~-5 ~15 ~1 ~-10 replace move
execute as @a[gamemode=survival,distance=..24] run tp @s ~18 ~2 ~-8
setblock ~18 ~2 ~-5 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-5 ~1 ~9 minecraft:lever[face=floor,facing=north,powered=false]
scoreboard players set #lift_arrived qt 0
playsound minecraft:block.piston.contract block @a[gamemode=survival,distance=..24] ~18 ~2 ~-8 0.28 0.62
scoreboard players set #soundlock qt 4
tellraw @a[gamemode=survival,distance=..28] {text:"The freight car descends. Its counterweight does not move until the doors close.",color:"gray"}
