scoreboard players set #cw_bad qt 0
function quiet_trace:geography/campaign/walk/clearance
execute if score #cw_bridge qt matches 1 unless data storage quiet_trace:campaign walk.point{bridge:1} run scoreboard players set #cw_bad qt 1
scoreboard players set #cw_measured qt 1
