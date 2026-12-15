scoreboard players set #fg_run qt 1
scoreboard players set #fg_age qt 0
scoreboard players operation #fg_boot qt = #fg_epoch qt
execute store result score #fg_next qt run time query gametime
scoreboard players add #fg_next qt 1
tellraw @a[gamemode=survival,distance=..36] {text:"Water in 8 seconds. Follow yellow above the channels. Close both WHITE valves.",color:"yellow"}
