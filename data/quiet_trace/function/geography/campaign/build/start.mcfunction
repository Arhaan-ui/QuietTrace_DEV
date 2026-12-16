scoreboard players set #cp_layout_ok qt 0
function quiet_trace:geography/campaign/generated/check_layout
execute unless score #cp_layout_ok qt matches 1 run return run tellraw @a {text:"Campaign layout changed. Construction is blocked.",color:"red"}
scoreboard players set #cp_conflict qt 0
function quiet_trace:geography/campaign/generated/already_placed
execute if score #cp_conflict qt matches 1 run return run tellraw @a {text:"Site already placed. No blocks changed.",color:"yellow"}
data modify storage quiet_trace:campaign build set value {owned:[]}
function quiet_trace:geography/campaign/generated/load_site
execute unless data storage quiet_trace:campaign build.site.x run return 0
function quiet_trace:geography/campaign/generated/dispatch/build_config
execute store result score #cp_x qt run data get storage quiet_trace:campaign build.site.x
execute store result score #cp_z qt run data get storage quiet_trace:campaign build.site.z
data modify storage quiet_trace:campaign build.todo set from storage quiet_trace:campaign build.tickets
data modify storage quiet_trace:campaign build.wait set from storage quiet_trace:campaign build.tickets
scoreboard players set #cp_age qt 0
scoreboard players set #cp_seal qt 0
scoreboard players set #cp_batch qt 0
scoreboard players set #cp_abort qt 0
scoreboard players set #cp_state qt 7
