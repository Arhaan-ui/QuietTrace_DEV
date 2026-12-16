data modify storage quiet_trace:campaign plan.status set value "surveyed"
data remove storage quiet_trace:campaign work
data remove storage quiet_trace:campaign checks
scoreboard players set #cp_state qt 4
execute if score #cp_install qt matches 0 run tellraw @a {text:"Campaign site survey complete. No structures or routes were built.",color:"green"}
execute if score #cp_install qt matches 1 run scoreboard players set #cp_auto qt 1
execute if score #cp_install qt matches 1 run scoreboard players set #cp_build_stage qt 4
execute if score #cp_install qt matches 1 run function quiet_trace:geography/campaign/build/next
