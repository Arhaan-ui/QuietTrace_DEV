# 0 idle, 1 warning, 2 low, 3 rising, 4 high, 5 dry record, 6 pending drain.
execute if score #v22 qt matches 1.. run return 0
execute unless score #fg_run qt matches 0..6 run scoreboard players set #fg_run qt 0
execute if score #fg_run qt matches 1..4 unless entity @a[gamemode=survival,distance=..36] run scoreboard players set #fg_run qt 6
execute unless score #fg_run qt matches 6 unless entity @a[gamemode=survival,distance=..36] run return 0
execute unless function quiet_trace:encounter/flood/loaded run return 0
execute if score #fg_run qt matches 6 run return run function quiet_trace:encounter/flood/reset
execute if score #fg_run qt matches 1..4 run function quiet_trace:encounter/flood/clock
# A rising edge is consumed even if the valve was early. The next press is always independent.
execute unless block ~-12 ~6 ~-15 minecraft:stone_button[powered=true] run scoreboard players set #fg_nw qt 0
execute if block ~-12 ~6 ~-15 minecraft:stone_button[powered=true] unless score #fg_nw qt matches 1 run function quiet_trace:encounter/flood/nw
execute unless block ~12 ~6 ~15 minecraft:stone_button[powered=true] run scoreboard players set #fg_se qt 0
execute if block ~12 ~6 ~15 minecraft:stone_button[powered=true] unless score #fg_se qt matches 1 run function quiet_trace:encounter/flood/se
execute unless block ~12 ~6 ~-15 minecraft:stone_button[powered=true] run scoreboard players set #fg_ne qt 0
execute if block ~12 ~6 ~-15 minecraft:stone_button[powered=true] unless score #fg_ne qt matches 1 run function quiet_trace:encounter/flood/ne
execute unless block ~-12 ~6 ~15 minecraft:stone_button[powered=true] run scoreboard players set #fg_sw qt 0
execute if block ~-12 ~6 ~15 minecraft:stone_button[powered=true] unless score #fg_sw qt matches 1 run function quiet_trace:encounter/flood/sw
execute unless block ~0 ~6 ~15 minecraft:stone_button[powered=true] run scoreboard players set #fg_key qt 0
execute if block ~0 ~6 ~15 minecraft:stone_button[powered=true] unless score #fg_key qt matches 1 run function quiet_trace:encounter/flood/key
execute if score #fg_run qt matches 2 if score #flood_nw qt matches 1 if score #flood_se qt matches 1 run function quiet_trace:encounter/flood/rise
execute if score #fg_run qt matches 4 if score #flood_ne qt matches 1 if score #flood_sw qt matches 1 run function quiet_trace:encounter/flood/ready
