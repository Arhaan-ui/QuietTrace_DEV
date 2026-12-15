execute if score #placed_28 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_return_beacon,distance=..2,limit=1] run scoreboard players set #conflict_28 qt 1
execute if score #conflict_28 qt matches 1 run return 0
# RETURN_BEACON: clear the selected plot, build detailed structure and connect the surface rail causeway.
function quiet_trace:install/clear_surface_plot
function quiet_trace:install/terrain/cut_surface_terrace
execute if score #qt_shore_wet qt matches 1 run function quiet_trace:install/foundation/surface_shore
function quiet_trace:install/foundation/surface
function quiet_trace:sites/return_beacon/build
execute if entity @e[type=minecraft:marker,tag=qt_return_beacon,distance=..2,limit=1] run scoreboard players set #placed_28 qt 1
forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_28 qt matches 1.. run forceload add ~ ~
# Build the link only after its corridor chunks have been staged.
execute if score #placed_28 qt matches 1.. run scoreboard players set #route_site qt 28
execute if score #placed_28 qt matches 1.. run function quiet_trace:install/route_stage/start_late
