function quiet_trace:geography/campaign/generated/offset with storage quiet_trace:campaign work
execute store result score #cp_dx qt run data get storage quiet_trace:campaign work.offset.x
execute store result score #cp_dz qt run data get storage quiet_trace:campaign work.offset.z
function quiet_trace:geography/campaign/reflect
execute store result score #cp_x qt run data get storage quiet_trace:campaign work.dx
execute store result score #cp_z qt run data get storage quiet_trace:campaign work.dz
scoreboard players operation #cp_x qt += #cp_ox qt
scoreboard players operation #cp_x qt += #cp_dx qt
scoreboard players operation #cp_z qt += #cp_oz qt
scoreboard players operation #cp_z qt += #cp_dz qt
