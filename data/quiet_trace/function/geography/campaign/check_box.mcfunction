# Malformed reserves fail closed. Checks are a disposable copy of the plan.
execute unless data storage quiet_trace:campaign checks[0].minX run scoreboard players set #cp_hit qt 1
execute unless data storage quiet_trace:campaign checks[0].maxX run scoreboard players set #cp_hit qt 1
execute unless data storage quiet_trace:campaign checks[0].minZ run scoreboard players set #cp_hit qt 1
execute unless data storage quiet_trace:campaign checks[0].maxZ run scoreboard players set #cp_hit qt 1
execute if score #cp_hit qt matches 1 run return 0
execute store result score #cp_ax qt run data get storage quiet_trace:campaign checks[0].minX
execute store result score #cp_bx qt run data get storage quiet_trace:campaign checks[0].maxX
execute store result score #cp_az qt run data get storage quiet_trace:campaign checks[0].minZ
execute store result score #cp_bz qt run data get storage quiet_trace:campaign checks[0].maxZ
execute if score #cp_ax qt > #cp_bx qt run scoreboard players set #cp_hit qt 1
execute if score #cp_az qt > #cp_bz qt run scoreboard players set #cp_hit qt 1
execute if score #cp_ax qt <= #cp_maxx qt if score #cp_bx qt >= #cp_minx qt if score #cp_az qt <= #cp_maxz qt if score #cp_bz qt >= #cp_minz qt run scoreboard players set #cp_hit qt 1
data remove storage quiet_trace:campaign checks[0]
execute if score #cp_hit qt matches 0 if data storage quiet_trace:campaign checks[0] run function quiet_trace:geography/campaign/check_box
