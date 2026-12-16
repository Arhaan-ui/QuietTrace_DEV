data modify storage quiet_trace:campaign walk.status set value "built"
scoreboard players set #cw_state qt 0
tellraw @a {text:"Walking pilot completed. Inspect the route in game.",color:"green"}
