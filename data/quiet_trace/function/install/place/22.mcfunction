execute if score #placed_22 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_signal_lab,distance=..2,limit=1] run scoreboard players set #conflict_22 qt 1
execute if score #conflict_22 qt matches 1 run return 0
# SIGNAL_LAB: connected station with validated rail datum and candidate-specific L-route tunnel.
# Seal shoreline stations before the existing excavation and rail link.
execute if score #qt_shaft_wet qt matches 1 unless score #foundation_ready qt matches 1 run function quiet_trace:install/foundation/underground_caisson
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/signal_lab/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_signal_lab,distance=..2,limit=1] run scoreboard players set #placed_22 qt 1
execute if score #placed_22 qt matches 1.. run scoreboard players set #route_site qt 22
execute if score #placed_22 qt matches 1.. positioned ~ ~-40 ~ run function quiet_trace:install/route_stage/start
execute if score #placed_22 qt matches 1.. run scoreboard players operation #prev_z_idx qt = #candidate_z_idx qt
execute if score #placed_22 qt matches 1.. run forceload add ~ ~
