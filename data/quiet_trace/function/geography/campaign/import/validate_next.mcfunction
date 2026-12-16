execute if score #ci_index qt matches 28.. run return 0
scoreboard players operation #ci_stage qt = #ci_index qt
scoreboard players add #ci_stage qt 4
execute store result storage quiet_trace:campaign import_check.index int 1 run scoreboard players get #ci_index qt
execute store result storage quiet_trace:campaign import_check.stage int 1 run scoreboard players get #ci_stage qt
function quiet_trace:geography/campaign/import/check_anchor with storage quiet_trace:campaign import_check
scoreboard players add #ci_index qt 1
function quiet_trace:geography/campaign/import/validate_next
