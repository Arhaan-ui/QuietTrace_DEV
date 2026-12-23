execute if data storage quiet_trace:campaign work{mode:"surface"} run function quiet_trace:geography/campaign/grade_datum
execute if score #cp_reason qt matches 4 run return run function quiet_trace:geography/campaign/reject
execute if data storage quiet_trace:campaign work{mode:"surface"} unless score #cp_y qt matches -50..280 run scoreboard players set #cp_reason qt 5
execute if data storage quiet_trace:campaign work{mode:"surface"} if score #cp_wet qt matches 1 if score #cp_y qt matches ..-17 run scoreboard players set #cp_reason qt 5
execute if score #cp_reason qt matches 5 run return run function quiet_trace:geography/campaign/reject
# Test the network's exact two-block site connector at the final builder port
# elevation before accepting this candidate. Natural-height samples alone do
# not prove the authored station/structure handoff is clear.
function quiet_trace:geography/campaign/check_candidate_connector
execute if score #cp_reason qt matches 7 run return run function quiet_trace:geography/campaign/reject
execute if score #cp_stage qt matches 4 store result score #cp_sx qt run data get storage quiet_trace:campaign work.candidateOffset.x
execute if score #cp_stage qt matches 4 store result score #cp_sz qt run data get storage quiet_trace:campaign work.candidateOffset.z
execute if score #cp_stage qt matches 4 store result storage quiet_trace:campaign plan.shift.x int 1 run scoreboard players get #cp_sx qt
execute if score #cp_stage qt matches 4 store result storage quiet_trace:campaign plan.shift.z int 1 run scoreboard players get #cp_sz qt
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
execute if data storage quiet_trace:campaign work{mode:"underground"} if data storage quiet_trace:campaign work.port.surfaceY run data modify storage quiet_trace:campaign work.result.port.y set from storage quiet_trace:campaign work.port.surfaceY
execute if score #cp_stage qt matches 14 run function quiet_trace:geography/campaign/save_junction_port
execute if data storage quiet_trace:campaign work.railPorts[0] run function quiet_trace:geography/campaign/save_rail_ports
data modify storage quiet_trace:campaign plan.sites append from storage quiet_trace:campaign work.result
scoreboard players add #cp_stage qt 1
scoreboard players set #cp_try qt 0
scoreboard players set #cp_state qt 1
function quiet_trace:geography/campaign/release_all
