execute store result score #watch_sound qt run random value 1..3
execute if score #watch_sound qt matches 1 run playsound minecraft:block.gravel.step block @a[gamemode=survival,distance=..28] ^1 ^0 ^-5 0.28 0.68
execute if score #watch_sound qt matches 2 run playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..28] ^-1 ^0 ^-5 0.18 0.48
execute if score #watch_sound qt matches 3 run playsound minecraft:block.sculk_sensor.clicking block @a[gamemode=survival,distance=..28] ^0 ^0 ^-6 0.14 0.60
execute positioned ^0 ^0 ^-6 run function quiet_trace:events/field/source_spawn
scoreboard players set #soundlock qt 9
