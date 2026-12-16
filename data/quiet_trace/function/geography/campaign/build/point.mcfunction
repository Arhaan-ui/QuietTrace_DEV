execute store result score #cp_dx qt run data get storage quiet_trace:campaign build.point.dx
execute store result score #cp_dz qt run data get storage quiet_trace:campaign build.point.dz
scoreboard players operation #cp_px qt = #cp_x qt
scoreboard players operation #cp_px qt += #cp_dx qt
scoreboard players operation #cp_pz qt = #cp_z qt
scoreboard players operation #cp_pz qt += #cp_dz qt
data modify storage quiet_trace:campaign build.absolute set value {}
execute store result storage quiet_trace:campaign build.absolute.x int 1 run scoreboard players get #cp_px qt
execute store result storage quiet_trace:campaign build.absolute.z int 1 run scoreboard players get #cp_pz qt
