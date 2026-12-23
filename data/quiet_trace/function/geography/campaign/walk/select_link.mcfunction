execute if score #cr_state qt matches 1..6 run return 0
execute unless score #cp_state qt matches 4 run return 0
execute if score #cw_state qt matches 1..6 run return 0
execute if data storage quiet_trace:campaign walk run return 0
execute unless data storage quiet_trace:campaign plan.sites[27] run return 0
execute unless score #cw_from qt matches 3..31 run return 0
execute unless score #cw_to qt matches 4..31 run return 0
execute if score #cw_from qt matches 3 unless score #cw_to qt matches 4 run return 0
execute if score #cw_from qt matches 3 unless score #cp_install qt matches 1 run return 0
execute if score #cw_from qt = #cw_to qt run return 0
execute if score #cw_from qt matches 14 unless score #cw_to qt matches 13 unless score #cw_to qt matches 15 run return 0
execute if score #cw_to qt matches 14 unless score #cw_from qt matches 13 unless score #cw_from qt matches 15 run return 0
data modify storage quiet_trace:campaign walk_input set value {}
scoreboard players operation #cw_index qt = #cw_from qt
scoreboard players remove #cw_index qt 4
execute if score #cw_from qt matches 3 run scoreboard players set #cw_index qt 0
execute store result storage quiet_trace:campaign walk_input.index int 1 run scoreboard players get #cw_index qt
execute store result storage quiet_trace:campaign walk_input.stage int 1 run scoreboard players get #cw_from qt
function quiet_trace:geography/campaign/walk/load_endpoint with storage quiet_trace:campaign walk_input
execute unless score #cw_endpoint_ok qt matches 1 run return 0
data modify storage quiet_trace:campaign walk_input.a set from storage quiet_trace:campaign walk_input.endpoint
scoreboard players operation #cw_index qt = #cw_to qt
scoreboard players remove #cw_index qt 4
execute store result storage quiet_trace:campaign walk_input.index int 1 run scoreboard players get #cw_index qt
execute store result storage quiet_trace:campaign walk_input.stage int 1 run scoreboard players get #cw_to qt
function quiet_trace:geography/campaign/walk/load_endpoint with storage quiet_trace:campaign walk_input
execute unless score #cw_endpoint_ok qt matches 1 run return 0
data modify storage quiet_trace:campaign walk_input.b set from storage quiet_trace:campaign walk_input.endpoint
execute store result storage quiet_trace:campaign walk_input.from int 1 run scoreboard players get #cw_from qt
execute store result storage quiet_trace:campaign walk_input.to int 1 run scoreboard players get #cw_to qt
scoreboard players set #cw_duplicate qt 0
function quiet_trace:geography/campaign/walk/check_duplicate with storage quiet_trace:campaign walk_input
execute if score #cw_duplicate qt matches 1 run return 0
function quiet_trace:geography/campaign/walk/start
