function quiet_trace:geography/campaign/generated/offset with storage quiet_trace:campaign work
data remove storage quiet_trace:campaign work.port.surfaceY
execute store result score #cp_dx qt run data get storage quiet_trace:campaign work.offset.x
execute store result score #cp_dz qt run data get storage quiet_trace:campaign work.offset.z
function quiet_trace:geography/campaign/reflect
data modify storage quiet_trace:campaign work.candidateOffset set value {}
execute store result storage quiet_trace:campaign work.candidateOffset.x int 1 run scoreboard players get #cp_dx qt
execute store result storage quiet_trace:campaign work.candidateOffset.z int 1 run scoreboard players get #cp_dz qt
execute store result score #cp_x qt run data get storage quiet_trace:campaign work.dx
execute store result score #cp_z qt run data get storage quiet_trace:campaign work.dz
scoreboard players operation #cp_x qt += #cp_ox qt
scoreboard players operation #cp_x qt += #cp_dx qt
scoreboard players operation #cp_z qt += #cp_oz qt
scoreboard players operation #cp_z qt += #cp_dz qt
execute if data storage quiet_trace:campaign plan.shift.x store result score #cp_sx qt run data get storage quiet_trace:campaign plan.shift.x
execute if data storage quiet_trace:campaign plan.shift.z store result score #cp_sz qt run data get storage quiet_trace:campaign plan.shift.z
scoreboard players operation #cp_x qt += #cp_sx qt
scoreboard players operation #cp_z qt += #cp_sz qt
