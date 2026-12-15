execute if score #placed_14 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_crossroads,distance=..2,limit=1] run scoreboard players set #conflict_14 qt 1
execute if score #conflict_14 qt matches 1 run return 0
# Crossroads establishes the first continuous underground rail spine.
# Seal the chamber and entrance before excavation. Sparse water probes can miss
# isolated aquifers that otherwise flood the return passage after block updates.
function quiet_trace:install/foundation/crossroads_shaft
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/crossroads/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_crossroads,distance=..2,limit=1] run scoreboard players set #placed_14 qt 1
execute if score #placed_14 qt matches 1.. run scoreboard players operation #prev_z_idx qt = #candidate_z_idx qt
execute if score #placed_14 qt matches 1.. run forceload add ~ ~

execute if score #placed_14 qt matches 1.. run function quiet_trace:install/route_anchor
# The Listening Place has a separate pedestrian approach to the north mouth.
execute if score #placed_14 qt matches 1.. unless score #approach_done qt matches 1 as @e[type=minecraft:marker,tag=qt_crossroads,limit=1] at @s run function quiet_trace:install/approach/start
# The anchor maps the selected Junction onto its corresponding rail Z slot.
# Retain that slot for the first downstream link.
