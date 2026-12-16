execute unless data storage quiet_trace:campaign work.samples[0] run return run function quiet_trace:geography/campaign/accept
execute store result score #cp_dx qt run data get storage quiet_trace:campaign work.samples[0].dx
execute store result score #cp_dz qt run data get storage quiet_trace:campaign work.samples[0].dz
scoreboard players operation #cp_px qt = #cp_x qt
scoreboard players operation #cp_px qt += #cp_dx qt
scoreboard players operation #cp_pz qt = #cp_z qt
scoreboard players operation #cp_pz qt += #cp_dz qt
data modify storage quiet_trace:campaign work.probe set value {}
execute store result storage quiet_trace:campaign work.probe.x int 1 run scoreboard players get #cp_px qt
execute store result storage quiet_trace:campaign work.probe.z int 1 run scoreboard players get #cp_pz qt
scoreboard players set #cp_own qt 0
scoreboard players set #cp_age qt 0
function quiet_trace:geography/campaign/ticket with storage quiet_trace:campaign work.probe
execute if score #cp_state qt matches 2 run scoreboard players set #cp_state qt 3
