data modify storage quiet_trace:campaign plan.status set value "surveyed"
data remove storage quiet_trace:campaign work
data remove storage quiet_trace:campaign checks
scoreboard players set #cp_state qt 4
tellraw @a {text:"Campaign site survey complete. No structures or routes were built.",color:"green"}
