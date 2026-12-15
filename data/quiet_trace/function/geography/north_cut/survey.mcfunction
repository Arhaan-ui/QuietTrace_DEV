execute if entity @e[type=minecraft:marker,tag=qt_site,distance=..80] run data modify storage quiet_trace:north_cut candidate.status set value "occupied"
execute if data storage quiet_trace:north_cut {candidate:{status:"occupied"}} run return run function quiet_trace:geography/north_cut/reject
scoreboard players set #nc_bad qt 0
scoreboard players set #nc_check_ground qt 0
function quiet_trace:geography/north_cut/read_ground
execute if score #nc_bad qt matches 1 run return run function quiet_trace:geography/north_cut/assess
scoreboard players operation #nc_floor qt = #nc_y qt
scoreboard players operation #nc_ceil qt = #nc_y qt
scoreboard players operation #nc_scan_z qt = #nc_z qt
scoreboard players remove #nc_scan_z qt 16
scoreboard players set #nc_row qt 0
data modify storage quiet_trace:north_cut candidate.status set value "surveying"
