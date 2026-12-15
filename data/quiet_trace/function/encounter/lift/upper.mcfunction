# Compare admissible destinations for every remaining rider before moving anyone.
scoreboard players set #lift_safe qt 0
execute align xyz positioned ~16 ~9 ~-11 as @a[gamemode=survival,dx=4,dy=1,dz=4] if score @s qt_lift_session = #lift_id qt at @s if block ~ ~-1 ~ minecraft:waxed_oxidized_cut_copper unless data entity @s RootVehicle align xyz positioned ~0.5 ~ ~0.5 if block ~ ~7 ~ minecraft:waxed_cut_copper if block ~ ~8 ~ minecraft:air if block ~ ~9 ~ minecraft:air run scoreboard players add #lift_safe qt 1
execute unless score #lift_safe qt matches 1.. run return run function quiet_trace:encounter/lift/cancel
execute unless score #lift_safe qt = #lift_teal qt run return run function quiet_trace:encounter/lift/cancel
execute align xyz positioned ~16 ~9 ~-11 as @a[gamemode=survival,dx=4,dy=1,dz=4] if score @s qt_lift_session = #lift_id qt at @s if block ~ ~-1 ~ minecraft:waxed_oxidized_cut_copper unless data entity @s RootVehicle align xyz positioned ~0.5 ~ ~0.5 run teleport @s ~ ~8 ~
scoreboard players set #lift_phase qt 3
scoreboard players set #lift_time qt 0
scoreboard players set #lift_hold qt 0
scoreboard players set #lift_away qt 0
execute if block ~18 ~3 ~-13 minecraft:waxed_exposed_copper_bulb run setblock ~18 ~3 ~-13 minecraft:waxed_exposed_copper_bulb[lit=false,powered=false]
execute if block ~18 ~11 ~-13 minecraft:waxed_exposed_copper_bulb run setblock ~18 ~11 ~-13 minecraft:waxed_exposed_copper_bulb[lit=false,powered=false]
execute if block ~18 ~19 ~-13 minecraft:waxed_exposed_copper_bulb run setblock ~18 ~19 ~-13 minecraft:waxed_exposed_copper_bulb[lit=true,powered=false]
title @a[gamemode=survival,distance=..36] actionbar {text:"Upper deck. Stay on copper and press gold to log the trip.",color:"gold"}
function quiet_trace:audio/dispatch {cue:"minecraft:block.piston.contract voice @a[gamemode=survival,distance=..30] ~18 ~18 ~-12 0.52 0.66",key:"23",targets:"@a[gamemode=survival,distance=..30]"}
