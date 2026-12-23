execute unless data storage quiet_trace:campaign plan.search run data modify storage quiet_trace:campaign plan.search set value []
data modify storage quiet_trace:campaign plan.search append value {}
execute store result storage quiet_trace:campaign plan.search[-1].stage int 1 run scoreboard players get #cp_stage qt
execute store result storage quiet_trace:campaign plan.search[-1].attempt int 1 run scoreboard players get #cp_try qt
execute store result storage quiet_trace:campaign plan.search[-1].overlap int 1 run scoreboard players get #cp_fail0 qt
execute store result storage quiet_trace:campaign plan.search[-1].surface int 1 run scoreboard players get #cp_fail1 qt
execute store result storage quiet_trace:campaign plan.search[-1].bearing int 1 run scoreboard players get #cp_fail2 qt
execute store result storage quiet_trace:campaign plan.search[-1].rock int 1 run scoreboard players get #cp_fail3 qt
execute store result storage quiet_trace:campaign plan.search[-1].relief int 1 run scoreboard players get #cp_fail4 qt
execute store result storage quiet_trace:campaign plan.search[-1].height int 1 run scoreboard players get #cp_fail5 qt
execute store result storage quiet_trace:campaign plan.search[-1].approachGrade int 1 run scoreboard players get #cp_fail6 qt
execute store result storage quiet_trace:campaign plan.search[-1].approachCell int 1 run scoreboard players get #cp_fail7 qt
function quiet_trace:geography/campaign/stats/reset
