# Load one candidate, then allow terrain generation before sampling it.
execute unless score #terrain_phase qt matches 2 run return run function quiet_trace:install/terrain/10_load_17
execute if score #terrain_wait qt matches 1.. run return 0
scoreboard players set #terrain_blocked qt 0
execute positioned ~3092 ~ ~3484 positioned over motion_blocking_no_leaves if entity @e[type=minecraft:marker,tag=qt_site,distance=..80,limit=1] run scoreboard players set #terrain_blocked qt 1
execute if score #terrain_blocked qt matches 0 if score #terrain_ticket_failed qt matches 0 positioned ~3092 ~ ~3484 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute if score #placed_10 qt matches 1.. positioned ~3092 ~ ~3484 positioned over motion_blocking_no_leaves positioned ~ ~-40 ~ as @e[type=minecraft:marker,tag=qt_settlement,distance=..100,limit=1] run data modify storage quiet_trace:placement sites.site_10 set from entity @s Pos
execute positioned ~3092 ~ ~3484 run function quiet_trace:install/terrain/tickets_64_remove
scoreboard players set #terrain_phase qt 0
scoreboard players set #terrain_index qt 18
function quiet_trace:install/terrain/finish_10
