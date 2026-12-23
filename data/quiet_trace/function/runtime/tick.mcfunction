execute if score #installed qt matches 1 run scoreboard players add #tick qt 1
# Short physical pulses are scanned every game tick, but only around nearby players.
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_site] at @s if entity @a[gamemode=survival,distance=..32] run function quiet_trace:sites/interact_scan
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_tower] at @s positioned ~ ~41 ~ if entity @a[gamemode=survival,distance=..8] at @s unless score #v4 qt matches 1.. if block ~0 ~41 ~1 minecraft:stone_button[powered=true] positioned ~ ~24 ~ run function quiet_trace:story/interaction/tower
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_trail] at @s if entity @a[gamemode=survival,distance=..8] run function quiet_trace:events/trail/interact_scan
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s if block ~0 ~0 ~-1 minecraft:oak_pressure_plate[powered=true] run function quiet_trace:story/opening/activate

execute if score #tick qt matches 20.. run function quiet_trace:clock/second

# The final receiver is a real button. Detect it every game tick so its short powered window cannot be missed.
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] at @s unless block ~ ~-1 ~3 minecraft:stone_button[powered=true] run scoreboard players set #final_button_latch qt 0
execute if score #installed qt matches 1 if score #ending qt matches 0 as @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] at @s if block ~ ~-1 ~3 minecraft:stone_button[powered=true] if score #final_button_latch qt matches 0 run function quiet_trace:story/finale/request

execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_quarry] at @s if entity @a[gamemode=survival,distance=..48] run function quiet_trace:encounter/line_tick

# Dedicated encounter controllers must also see an empty site for recovery.
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_pressure_plant] at @s run function quiet_trace:encounter/pressure/tick
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_lift_works] at @s run function quiet_trace:encounter/lift/tick
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_flood_works] at @s run function quiet_trace:encounter/flood/tick

# Optional local displays in reconstructed service rooms.
execute if score #installed qt matches 1 as @e[type=minecraft:marker,tag=qt_exhibit] at @s run function quiet_trace:exhibit/tick
