data modify storage quiet_trace:campaign rail_link.status set value "built"
scoreboard players set #cr_state qt 0
tellraw @a {text:"Level rail link built. Traversal still requires testing.",color:"green"}
