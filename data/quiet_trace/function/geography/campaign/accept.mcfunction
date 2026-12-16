execute if data storage quiet_trace:campaign work{mode:"surface"} run function quiet_trace:geography/campaign/grade_datum
execute if data storage quiet_trace:campaign work{mode:"surface"} unless score #cp_y qt matches -50..280 run scoreboard players set #cp_reason qt 5
execute if data storage quiet_trace:campaign work{mode:"surface"} if score #cp_wet qt matches 1 if score #cp_y qt matches ..-17 run scoreboard players set #cp_reason qt 5
execute if score #cp_reason qt matches 5 run return run function quiet_trace:geography/campaign/reject
function quiet_trace:geography/campaign/stats/record
execute store result storage quiet_trace:campaign work.result.deep int 1 run scoreboard players get #cp_deep qt
execute store result storage quiet_trace:campaign work.result.wet int 1 run scoreboard players get #cp_wet qt
execute store result storage quiet_trace:campaign work.result.surfaceY int 1 run scoreboard players get #cp_center_y qt
execute store result storage quiet_trace:campaign work.result.y int 1 run scoreboard players get #cp_y qt
execute store result score #cp_portx qt run data get storage quiet_trace:campaign work.port.dx
execute store result score #cp_portz qt run data get storage quiet_trace:campaign work.port.dz
scoreboard players operation #cp_portx qt += #cp_x qt
scoreboard players operation #cp_portz qt += #cp_z qt
data modify storage quiet_trace:campaign work.result.port set value {}
execute store result storage quiet_trace:campaign work.result.port.x int 1 run scoreboard players get #cp_portx qt
execute store result storage quiet_trace:campaign work.result.port.z int 1 run scoreboard players get #cp_portz qt
execute store result storage quiet_trace:campaign work.result.port.y int 1 run scoreboard players get #cp_y qt
execute if data storage quiet_trace:campaign work.railPorts[0] run function quiet_trace:geography/campaign/save_rail_ports
data modify storage quiet_trace:campaign plan.sites append from storage quiet_trace:campaign work.result
scoreboard players add #cp_stage qt 1
scoreboard players set #cp_try qt 0
scoreboard players set #cp_state qt 1
function quiet_trace:geography/campaign/release_all
