scoreboard players add #line_timer qt 1
execute if score #line_timer qt matches 121.. run return run function quiet_trace:encounter/line/fault
execute if score #lz_route qt matches 1 positioned ~21 ~-12 ~8 if entity @s[distance=..0.75] if block ~ ~ ~ minecraft:powered_rail[powered=false] run return run function quiet_trace:encounter/line/arrival
execute if score #lz_route qt matches 2 positioned ~23 ~-12 ~ if entity @s[distance=..0.75] run return run function quiet_trace:encounter/line/buffer
