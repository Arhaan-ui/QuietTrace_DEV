scoreboard players set #lift_call qt 1
execute unless score #lift_phase qt matches 0 run return run title @a[gamemode=survival,distance=..36] actionbar {text:"Lift in use. Wait for the lower light.",color:"gold"}
execute unless block ~13 ~18 ~-6 minecraft:lever[powered=true] run return run title @a[gamemode=survival,distance=..36] actionbar {text:"Pull the high brake down. Climb both flights.",color:"gold"}
execute unless block ~13 ~2 ~-6 minecraft:lever[powered=true] run return run title @a[gamemode=survival,distance=..36] actionbar {text:"Pull the low brake down beside the car.",color:"gold"}
scoreboard players add #lift_id qt 1
scoreboard players set #lift_count qt 0
execute align xyz positioned ~16 ~1 ~-11 as @a[gamemode=survival,dx=4,dy=1,dz=4] at @s if block ~ ~-1 ~ minecraft:waxed_cut_copper unless data entity @s RootVehicle run function quiet_trace:encounter/lift/board
execute if score #lift_count qt matches 0 run return run title @a[gamemode=survival,distance=..36] actionbar {text:"Stand on the copper floor and press gold.",color:"gold"}
scoreboard players set #lift_phase qt 1
scoreboard players set #lift_dirty qt 1
scoreboard players set #lift_time qt 0
scoreboard players set #lift_hold qt 0
scoreboard players set #lift_away qt 0
title @a[gamemode=survival,distance=..36] actionbar {text:"Up in 3 seconds. Stay on copper. At the stop move together onto teal.",color:"gold"}
function quiet_trace:audio/dispatch {cue:"minecraft:block.piston.extend voice @a[gamemode=survival,distance=..36] ~18 ~3 ~-12 0.48 0.68",key:"24",targets:"@a[gamemode=survival,distance=..36]"}
