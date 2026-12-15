# Check the actual pile toe, allowing caves above the bearing horizon.
execute if block ~ ~-80 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute if block ~ ~-80 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute if block ~ ~-80 ~ minecraft:air run scoreboard players set #qt_site_wet qt 1
execute if block ~ ~-80 ~ minecraft:cave_air run scoreboard players set #qt_site_wet qt 1
execute if block ~ ~-64 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute if block ~ ~-48 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
