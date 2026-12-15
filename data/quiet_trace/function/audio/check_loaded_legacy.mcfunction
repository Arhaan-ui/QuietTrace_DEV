# Inspect loaded legacy structures with redstone-triggered note blocks.
scoreboard players set #legacy_loaded_unsafe qt 0
execute as @e[type=minecraft:marker,tag=qt_station] at @s if block ~0 ~1 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_cabin] at @s if block ~0 ~1 ~0 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_quarry] at @s if block ~-15 ~-12 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_quarry] at @s if block ~-5 ~-12 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_quarry] at @s if block ~5 ~-12 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_quarry] at @s if block ~15 ~-12 ~2 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1

# Older acoustic exhibits may emit native sounds outside the controller.
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~-4 ~-15 ~0 minecraft:sculk_sensor run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~4 ~-15 ~0 minecraft:sculk_sensor run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~0 ~-15 ~-4 minecraft:sculk_sensor run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~0 ~-15 ~4 minecraft:sculk_sensor run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~4 ~-15 ~2 minecraft:sculk_sensor run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~-6 ~-16 ~-6 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~6 ~-16 ~-6 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~-6 ~-16 ~6 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~6 ~-16 ~6 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~-2 ~-15 ~5 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~2 ~-15 ~-5 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~-2 ~-15 ~-8 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_listening] at @s if block ~2 ~-15 ~-8 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_signal_lab] at @s if block ~15 ~1 ~-8 minecraft:sculk_sensor run scoreboard players set #legacy_loaded_unsafe qt 1
execute as @e[type=minecraft:marker,tag=qt_signal_lab] at @s if block ~17 ~1 ~-8 minecraft:note_block run scoreboard players set #legacy_loaded_unsafe qt 1
