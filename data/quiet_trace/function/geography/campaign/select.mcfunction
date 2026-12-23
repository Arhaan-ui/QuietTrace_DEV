execute if score #cp_stage qt matches 32.. run return run function quiet_trace:geography/campaign/complete
scoreboard players set #cp_limit qt 217
execute if data storage quiet_trace:campaign plan.import run scoreboard players set #cp_limit qt 1
execute if score #cp_try qt >= #cp_limit qt run return run function quiet_trace:geography/campaign/exhausted
scoreboard players set #cp_reason qt 0
scoreboard players set #cp_wet qt 0
scoreboard players set #cp_deep qt 0
data remove storage quiet_trace:campaign work.firstFailure
function quiet_trace:geography/campaign/generated/select_site
scoreboard players operation #cp_index qt = #cp_try qt
execute store result storage quiet_trace:campaign work.index int 1 run scoreboard players get #cp_index qt
execute unless data storage quiet_trace:campaign plan.import run function quiet_trace:geography/campaign/position_candidate
execute if data storage quiet_trace:campaign plan.import run function quiet_trace:geography/campaign/import/position
data modify storage quiet_trace:campaign work.result set value {facing:"authored",bounds:{}}
data modify storage quiet_trace:campaign work.result.stage set from storage quiet_trace:campaign work.stage
data modify storage quiet_trace:campaign work.result.builder set from storage quiet_trace:campaign work.builder
data modify storage quiet_trace:campaign work.result.mode set from storage quiet_trace:campaign work.mode
execute store result storage quiet_trace:campaign work.result.x int 1 run scoreboard players get #cp_x qt
execute store result storage quiet_trace:campaign work.result.z int 1 run scoreboard players get #cp_z qt
execute store result score #cp_minx qt run data get storage quiet_trace:campaign work.bounds.minX
execute store result score #cp_maxx qt run data get storage quiet_trace:campaign work.bounds.maxX
execute store result score #cp_minz qt run data get storage quiet_trace:campaign work.bounds.minZ
execute store result score #cp_maxz qt run data get storage quiet_trace:campaign work.bounds.maxZ
scoreboard players operation #cp_minx qt += #cp_x qt
scoreboard players operation #cp_maxx qt += #cp_x qt
scoreboard players operation #cp_minz qt += #cp_z qt
scoreboard players operation #cp_maxz qt += #cp_z qt
execute store result storage quiet_trace:campaign work.result.bounds.minX int 1 run scoreboard players get #cp_minx qt
execute store result storage quiet_trace:campaign work.result.bounds.maxX int 1 run scoreboard players get #cp_maxx qt
execute store result storage quiet_trace:campaign work.result.bounds.minZ int 1 run scoreboard players get #cp_minz qt
execute store result storage quiet_trace:campaign work.result.bounds.maxZ int 1 run scoreboard players get #cp_maxz qt
data modify storage quiet_trace:campaign checks set from storage quiet_trace:campaign plan.reserves
execute if data storage quiet_trace:campaign plan.sites[0] run data modify storage quiet_trace:campaign checks append from storage quiet_trace:campaign plan.sites[].bounds
scoreboard players set #cp_hit qt 0
execute unless score #cp_minx qt matches -29999900..29999900 run scoreboard players set #cp_hit qt 1
execute unless score #cp_maxx qt matches -29999900..29999900 run scoreboard players set #cp_hit qt 1
execute unless score #cp_minz qt matches -29999900..29999900 run scoreboard players set #cp_hit qt 1
execute unless score #cp_maxz qt matches -29999900..29999900 run scoreboard players set #cp_hit qt 1
execute if data storage quiet_trace:campaign checks[64] run scoreboard players set #cp_hit qt 1
execute if data storage quiet_trace:campaign checks[0] run function quiet_trace:geography/campaign/check_box
execute if score #cp_hit qt matches 1 run return run function quiet_trace:geography/campaign/reject
scoreboard players set #cp_sample qt 0
scoreboard players set #cp_state qt 2
