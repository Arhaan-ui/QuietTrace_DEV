# Import coordinates are proposals. The live terrain survey still checks every site.
scoreboard players set #ci_ok qt 1
execute unless data storage quiet_trace:campaign options.import{version:1} run scoreboard players set #ci_ok qt 0
execute unless data storage quiet_trace:campaign options.import.worldSeed run scoreboard players set #ci_ok qt 0
execute unless data storage quiet_trace:campaign options.import.origin.x run scoreboard players set #ci_ok qt 0
execute unless data storage quiet_trace:campaign options.import.origin.z run scoreboard players set #ci_ok qt 0
execute store result score #ci_x qt run data get storage quiet_trace:campaign options.import.origin.x
execute store result score #ci_z qt run data get storage quiet_trace:campaign options.import.origin.z
execute unless score #ci_x qt = #cp_ox qt run scoreboard players set #ci_ok qt 0
execute unless score #ci_z qt = #cp_oz qt run scoreboard players set #ci_ok qt 0
execute if data storage quiet_trace:campaign options.import.anchors[28] run scoreboard players set #ci_ok qt 0
scoreboard players set #ci_index qt 0
function quiet_trace:geography/campaign/import/validate_next
