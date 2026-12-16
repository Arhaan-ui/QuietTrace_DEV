execute unless data storage quiet_trace:campaign build{outcome:"placed"} run return run scoreboard players set #cp_state qt 14
scoreboard players set #cp_state qt 4
data modify storage quiet_trace:campaign plan.status set value "partial"
execute if score #cp_auto qt matches 1 run scoreboard players add #cp_build_stage qt 1
execute if score #cp_auto qt matches 1 run return run function quiet_trace:geography/campaign/build/next
tellraw @a {text:"Surveyed site placement finished. Route integration remains pending.",color:"yellow"}
