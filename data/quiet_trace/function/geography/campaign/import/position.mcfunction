scoreboard players operation #ci_index qt = #cp_stage qt
scoreboard players remove #ci_index qt 4
execute store result storage quiet_trace:campaign import_check.index int 1 run scoreboard players get #ci_index qt
function quiet_trace:geography/campaign/import/load_anchor with storage quiet_trace:campaign import_check
