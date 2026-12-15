execute positioned ~-21 ~-12 ~ unless entity @s[distance=..0.82] run return run function quiet_trace:encounter/line/fault
data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
scoreboard players add #line_timer qt 1
execute if score #line_timer qt matches 601.. run return run function quiet_trace:encounter/line/fault
execute unless score #audio_owner qt matches 0 run return 0
execute unless score #audio_busy qt matches 0 run return 0
function quiet_trace:audio/check_legacy
execute if score #legacy_audio_unsafe qt matches 1 run tellraw @a[distance=..32] {text:"An operator must inspect the old sound circuits before dispatch.",color:"gold"}
execute if score #legacy_audio_unsafe qt matches 1 run return run function quiet_trace:encounter/line/reset
function quiet_trace:encounter/line/restore
execute unless block ~18 ~-12 ~ minecraft:powered_rail[powered=false] run return run function quiet_trace:encounter/line/fault
execute unless block ~18 ~-11 ~-2 minecraft:stone_button run return run function quiet_trace:encounter/line/fault
execute unless block ~-21 ~-13 ~ minecraft:polished_blackstone run return run function quiet_trace:encounter/line/fault
scoreboard players set #audio_owner qt 1
function quiet_trace:audio/stop_owned
scoreboard players set #line_phase qt 1
scoreboard players set #line_timer qt 0
setblock ~-21 ~-13 ~ minecraft:redstone_block
data merge entity @s {Motion:[0.2d,0.0d,0.0d]}
tellraw @a[gamemode=survival,distance=..34] {text:"Keep the track clear. Four lamps, then a stop. Stay seated at the stop. Wait for the return signal before pressing the red brake.",color:"yellow"}
