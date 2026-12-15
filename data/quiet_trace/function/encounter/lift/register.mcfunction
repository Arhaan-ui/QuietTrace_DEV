scoreboard players set #lift_log qt 1
execute unless score #lift_phase qt matches 3 run return run title @a[gamemode=survival,distance=..36] actionbar {text:"Log a trip from the lower copper floor first.",color:"gold"}
scoreboard players set #lift_here qt 0
execute align xyz positioned ~16 ~17 ~-11 as @a[gamemode=survival,dx=4,dy=1,dz=4] if score @s qt_lift_session = #lift_id qt at @s unless data entity @s RootVehicle if block ~ ~-1 ~ minecraft:waxed_cut_copper run scoreboard players set #lift_here qt 1
execute if score #lift_here qt matches 0 run return run title @a[gamemode=survival,distance=..36] actionbar {text:"A rider must stand on the upper copper floor.",color:"gold"}
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air replace minecraft:iron_bars
execute if block ~18 ~1 ~0 minecraft:air run setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
execute unless block ~18 ~1 ~0 minecraft:rail run return run title @a[gamemode=survival,distance=..36] actionbar {text:"East gate obstructed. Clear the track before logging.",color:"gold"}
execute unless score #v18 qt matches 1.. run function quiet_trace:story/visit/freight_lift
tellraw @a[gamemode=survival,distance=..36] {text:"The arrival stamp is two minutes early. The east rail is open. Step on red to return.",color:"gray"}
function quiet_trace:encounter/lift/reset
