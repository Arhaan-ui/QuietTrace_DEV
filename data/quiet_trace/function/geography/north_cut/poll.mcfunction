scoreboard players add #nc_age qt 1
execute if data storage quiet_trace:north_cut {candidate:{status:"ticket_failed"}} run return run function quiet_trace:geography/north_cut/reject
execute if score #nc_age qt matches 200.. run data modify storage quiet_trace:north_cut candidate.status set value "load_timeout"
execute if score #nc_age qt matches 200.. run return run function quiet_trace:geography/north_cut/reject
execute unless score #nc_age qt matches 2.. run return 0
execute unless loaded ~-24 ~ ~-17 run return 0
execute unless loaded ~-8 ~ ~-17 run return 0
execute unless loaded ~8 ~ ~-17 run return 0
execute unless loaded ~23 ~ ~-17 run return 0
execute unless loaded ~-24 ~ ~-1 run return 0
execute unless loaded ~-8 ~ ~-1 run return 0
execute unless loaded ~8 ~ ~-1 run return 0
execute unless loaded ~23 ~ ~-1 run return 0
execute unless loaded ~-24 ~ ~15 run return 0
execute unless loaded ~-8 ~ ~15 run return 0
execute unless loaded ~8 ~ ~15 run return 0
execute unless loaded ~23 ~ ~15 run return 0
execute unless loaded ~-24 ~ ~16 run return 0
execute unless loaded ~-8 ~ ~16 run return 0
execute unless loaded ~8 ~ ~16 run return 0
execute unless loaded ~23 ~ ~16 run return 0
execute unless data storage quiet_trace:north_cut {candidate:{status:"surveying"}} positioned over motion_blocking_no_leaves run return run function quiet_trace:geography/north_cut/survey
function quiet_trace:geography/north_cut/survey_row with storage quiet_trace:north_cut candidate
