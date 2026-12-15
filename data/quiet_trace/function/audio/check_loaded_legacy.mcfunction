# Inspect loaded legacy structures with redstone-triggered note blocks.
scoreboard players set #legacy_loaded_unsafe qt 0
execute as @e[type=minecraft:marker,tag=qt_station] at @s if block ~0 ~1 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_cabin] at @s if block ~0 ~1 ~0 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_quarry] at @s if block ~-15 ~-12 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_quarry] at @s if block ~-5 ~-12 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_quarry] at @s if block ~5 ~-12 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_quarry] at @s if block ~15 ~-12 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
