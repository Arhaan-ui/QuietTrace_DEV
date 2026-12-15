execute store result score #fg_now qt run time query gametime
execute unless score #fg_boot qt = #fg_epoch qt run return run function quiet_trace:encounter/flood/reset
execute unless score #fg_now qt = #fg_next qt run return run function quiet_trace:encounter/flood/reset
scoreboard players add #fg_next qt 1
scoreboard players add #fg_age qt 1
execute if score #fg_age qt matches 2400.. run return run function quiet_trace:encounter/flood/reset
execute if score #fg_age qt matches 2100 run tellraw @a[gamemode=survival,distance=..36] {text:"Spillway opens in 15 seconds. Close the remaining valves or retry.",color:"yellow"}
execute if score #fg_age qt matches 160 if score #fg_run qt matches 1 run return run function quiet_trace:encounter/flood/low
execute if score #fg_age qt matches 240 if score #fg_run qt matches 3 run return run function quiet_trace:encounter/flood/high
