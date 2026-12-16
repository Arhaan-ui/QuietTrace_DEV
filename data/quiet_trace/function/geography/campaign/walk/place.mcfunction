# Mark before writing so a restart cannot silently repeat a partial operation.
scoreboard players set #cw_state qt 6
execute if score #cw_bad qt matches 1 run return run function quiet_trace:geography/campaign/walk/build_paused
execute if data storage quiet_trace:campaign walk.point{bridge:1} run function quiet_trace:geography/campaign/walk/bridge_place with storage quiet_trace:campaign walk.point
execute unless data storage quiet_trace:campaign walk.point{bridge:1} run function quiet_trace:geography/campaign/walk/place_at with storage quiet_trace:campaign walk.point
function quiet_trace:geography/campaign/walk/release with storage quiet_trace:campaign walk.point
scoreboard players add #cw_index qt 1
scoreboard players set #cw_state qt 4
