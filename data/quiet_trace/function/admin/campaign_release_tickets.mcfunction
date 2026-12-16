# Use after inspecting an interrupted construction. Never reruns a builder.
execute unless score #cp_state qt matches 15 run return 0
data modify storage quiet_trace:campaign build.outcome set value "interrupted"
scoreboard players set #cp_auto qt 0
scoreboard players set #cp_state qt 13
tellraw @s {text:"Releasing campaign-owned chunk tickets. Construction remains paused.",color:"yellow"}
