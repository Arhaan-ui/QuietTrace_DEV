data modify storage quiet_trace:campaign rail_link.status set value "surveyed"
scoreboard players set #cr_state qt 0
tellraw @a {text:"Level rail link surveyed.",color:"green"}
