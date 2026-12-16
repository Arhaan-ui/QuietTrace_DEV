execute unless data storage quiet_trace:campaign rail_input.box.minX run scoreboard players set #cr_hit qt 1
execute unless data storage quiet_trace:campaign rail_input.box.maxX run scoreboard players set #cr_hit qt 1
execute unless data storage quiet_trace:campaign rail_input.box.minZ run scoreboard players set #cr_hit qt 1
execute unless data storage quiet_trace:campaign rail_input.box.maxZ run scoreboard players set #cr_hit qt 1
execute if score #cr_hit qt matches 1 run return 0
execute store result score #cr_minx qt run data get storage quiet_trace:campaign rail_input.box.minX
execute store result score #cr_maxx qt run data get storage quiet_trace:campaign rail_input.box.maxX
execute store result score #cr_minz qt run data get storage quiet_trace:campaign rail_input.box.minZ
execute store result score #cr_maxz qt run data get storage quiet_trace:campaign rail_input.box.maxZ
execute if score #cr_minx qt > #cr_maxx qt run scoreboard players set #cr_hit qt 1
execute if score #cr_minz qt > #cr_maxz qt run scoreboard players set #cr_hit qt 1
scoreboard players operation #cr_loz qt = #cr_az qt
scoreboard players operation #cr_loz qt < #cr_bz qt
scoreboard players remove #cr_loz qt 1
scoreboard players operation #cr_hiz qt = #cr_az qt
scoreboard players operation #cr_hiz qt > #cr_bz qt
scoreboard players add #cr_hiz qt 1
execute if score #cr_minx qt <= #cr_bx qt if score #cr_maxx qt >= #cr_ax qt if score #cr_minz qt <= #cr_hiz qt if score #cr_maxz qt >= #cr_loz qt run scoreboard players set #cr_hit qt 1
