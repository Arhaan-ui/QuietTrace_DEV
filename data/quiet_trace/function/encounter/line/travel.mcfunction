# Ignore stale powered states and other carts. Each transition requires the owned vehicle over that plate.
scoreboard players add #line_timer qt 1
execute if score #line_timer qt matches 241.. run return run function quiet_trace:encounter/line/fault
execute if score #railstep qt matches 0 positioned ~-15 ~-12 ~ if entity @s[distance=..0.74] if block ~ ~ ~ minecraft:detector_rail[powered=true] run function quiet_trace:encounter/line/plate_1
execute if score #railstep qt matches 1 positioned ~-5 ~-12 ~ if entity @s[distance=..0.74] if block ~ ~ ~ minecraft:detector_rail[powered=true] run function quiet_trace:encounter/line/plate_2
execute if score #railstep qt matches 2 positioned ~5 ~-12 ~ if entity @s[distance=..0.74] if block ~ ~ ~ minecraft:detector_rail[powered=true] run function quiet_trace:encounter/line/plate_3
execute if score #railstep qt matches 3 positioned ~15 ~-12 ~ if entity @s[distance=..0.74] if block ~ ~ ~ minecraft:detector_rail[powered=true] run function quiet_trace:encounter/line/plate_4
execute if score #railstep qt matches 4 positioned ~18 ~-12 ~ if entity @s[distance=..0.62] at @s if block ~ ~ ~ minecraft:powered_rail[powered=false] run function quiet_trace:encounter/line/park
