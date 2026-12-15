execute if score #placed_29 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_relay_hamlet,distance=..2,limit=1] run scoreboard players set #conflict_29 qt 1
execute if score #conflict_29 qt matches 1 run return 0
# RELAY_HAMLET: clear the selected plot, build detailed structure and connect the surface rail causeway.
function quiet_trace:install/clear_surface_plot
function quiet_trace:install/foundation/surface
function quiet_trace:sites/relay_hamlet/build
execute if entity @e[type=minecraft:marker,tag=qt_relay_hamlet,distance=..2,limit=1] run scoreboard players set #placed_29 qt 1
forceload remove ~-40 ~-32 ~40 ~32
execute if score #placed_29 qt matches 1.. if score #candidate_distance qt matches 800 run function quiet_trace:rail/link/surface_relay_hamlet_800
execute if score #placed_29 qt matches 1.. if score #candidate_distance qt matches 928 run function quiet_trace:rail/link/surface_relay_hamlet_928
execute if score #placed_29 qt matches 1.. if score #candidate_distance qt matches 1056 run function quiet_trace:rail/link/surface_relay_hamlet_1056
execute if score #placed_29 qt matches 1.. if score #candidate_distance qt matches 1184 run function quiet_trace:rail/link/surface_relay_hamlet_1184
execute if score #placed_29 qt matches 1.. if score #candidate_distance qt matches 1312 run function quiet_trace:rail/link/surface_relay_hamlet_1312
execute if score #placed_29 qt matches 1.. if score #candidate_distance qt matches 1440 run function quiet_trace:rail/link/surface_relay_hamlet_1440
execute if score #placed_29 qt matches 1.. if score #candidate_distance qt matches 1568 run function quiet_trace:rail/link/surface_relay_hamlet_1568
execute if score #placed_29 qt matches 1.. if score #candidate_distance qt matches 1696 run function quiet_trace:rail/link/surface_relay_hamlet_1696
execute if score #placed_29 qt matches 1.. if score #candidate_distance qt matches 1824 run function quiet_trace:rail/link/surface_relay_hamlet_1824
execute if score #placed_29 qt matches 1.. run forceload add ~ ~
