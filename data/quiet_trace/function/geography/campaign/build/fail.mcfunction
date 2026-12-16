data modify storage quiet_trace:campaign build.outcome set value "preflight_failed"
scoreboard players set #cp_auto qt 0
scoreboard players set #cp_state qt 13
tellraw @a {text:"Site preflight failed. No construction was started.",color:"red"}
