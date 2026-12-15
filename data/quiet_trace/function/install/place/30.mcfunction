execute if score #placed_30 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_mirror_observatory,distance=..2,limit=1] run scoreboard players set #conflict_30 qt 1
execute if score #conflict_30 qt matches 1 run return 0
# MIRROR_OBSERVATORY: clear the selected plot, build detailed structure and connect the surface rail causeway.
function quiet_trace:install/clear_surface_plot
function quiet_trace:install/foundation/surface
function quiet_trace:sites/mirror_observatory/build
execute if entity @e[type=minecraft:marker,tag=qt_mirror_observatory,distance=..2,limit=1] run scoreboard players set #placed_30 qt 1
forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 800 run function quiet_trace:rail/link/surface_mirror_observatory_800
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 928 run function quiet_trace:rail/link/surface_mirror_observatory_928
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1056 run function quiet_trace:rail/link/surface_mirror_observatory_1056
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1184 run function quiet_trace:rail/link/surface_mirror_observatory_1184
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1312 run function quiet_trace:rail/link/surface_mirror_observatory_1312
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1440 run function quiet_trace:rail/link/surface_mirror_observatory_1440
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1568 run function quiet_trace:rail/link/surface_mirror_observatory_1568
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1696 run function quiet_trace:rail/link/surface_mirror_observatory_1696
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1824 run function quiet_trace:rail/link/surface_mirror_observatory_1824
execute if score #placed_30 qt matches 1.. run forceload add ~ ~
