# The trail is one ordered field survey. A later marker cannot register first.
execute if entity @s[tag=qt_trail_1] if score #originfound qt matches 1.. if score #trail1 qt matches 0 if block ~1 ~1 ~0 minecraft:stone_pressure_plate[powered=true] run function quiet_trace:story/trail/one
execute if entity @s[tag=qt_trail_2] if score #trail1 qt matches 1 if score #trail2 qt matches 0 if block ~1 ~1 ~0 minecraft:stone_pressure_plate[powered=true] run function quiet_trace:story/trail/two
execute if entity @s[tag=qt_trail_3] if score #trail2 qt matches 1 if score #trail3 qt matches 0 if block ~1 ~1 ~0 minecraft:stone_pressure_plate[powered=true] run function quiet_trace:story/trail/three
execute if entity @s[tag=qt_trail_3] if score #trail3 qt matches 1 if data storage quiet_trace:geography cabin.x as @a[gamemode=survival,distance=..12,tag=!qt_cabin_guided] run function quiet_trace:story/arm/join
