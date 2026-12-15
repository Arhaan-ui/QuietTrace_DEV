execute if score #installed qt matches 1 run scoreboard players add #tick qt 1
# Short physical pulses are scanned every game tick, but only around nearby players.
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_site] at @s if entity @a[gamemode=survival,distance=..32] run function quiet_trace:sites/interact_scan
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_trail] at @s if entity @a[gamemode=survival,distance=..8] run function quiet_trace:events/trail/interact_scan
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s if block ~0 ~0 ~-1 minecraft:oak_pressure_plate[powered=true] run function quiet_trace:story/opening/activate

execute if score #tick qt matches 20.. run function quiet_trace:clock/second

# The final receiver is a real button. Detect it every game tick so its short powered window cannot be missed.
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] at @s unless block ~ ~-1 ~3 minecraft:stone_button[powered=true] run scoreboard players set #final_button_latch qt 0
execute if score #installed qt matches 1 if score #ending qt matches 0 as @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] at @s if block ~ ~-1 ~3 minecraft:stone_button[powered=true] if score #final_button_latch qt matches 0 run function quiet_trace:story/finale/request

execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_quarry] at @s if entity @a[gamemode=survival,distance=..48] run function quiet_trace:encounter/line_tick
