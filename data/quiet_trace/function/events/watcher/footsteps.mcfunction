execute store result score #watch_sound qt run random value 1..3
execute if score #watch_sound qt matches 1 run function quiet_trace:audio/dispatch {cue:"minecraft:block.gravel.step voice @a[gamemode=survival,distance=..28] ^1 ^0 ^-5 0.28 0.68",key:"11",targets:"@a[gamemode=survival,distance=..28]"}
execute if score #watch_sound qt matches 2 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..28] ^-1 ^0 ^-5 0.18 0.48",key:"5",targets:"@a[gamemode=survival,distance=..28]"}
execute if score #watch_sound qt matches 3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.sculk_sensor.clicking voice @a[gamemode=survival,distance=..28] ^0 ^0 ^-6 0.14 0.60",key:"27",targets:"@a[gamemode=survival,distance=..28]"}
execute positioned ^0 ^0 ^-6 run function quiet_trace:events/field/source_spawn
