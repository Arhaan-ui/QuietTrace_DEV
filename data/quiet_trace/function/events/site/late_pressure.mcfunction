execute store result score #late_site_sound qt run random value 1..3
execute if score #late_site_sound qt matches 1 run playsound minecraft:block.copper_bulb.turn_on block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.12 0.46
execute if score #late_site_sound qt matches 2 run playsound minecraft:block.respawn_anchor.ambient block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.09 0.38
execute if score #late_site_sound qt matches 3 run playsound minecraft:block.sculk_sensor.clicking block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.54
