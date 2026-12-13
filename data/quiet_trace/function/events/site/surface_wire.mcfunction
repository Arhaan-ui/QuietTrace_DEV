execute store result score #late_site_sound qt run random value 1..3
execute if score #late_site_sound qt matches 1 run playsound minecraft:block.copper_bulb.turn_on block @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.14 0.74
execute if score #late_site_sound qt matches 2 run playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.10 0.66
execute if score #late_site_sound qt matches 3 run playsound minecraft:block.note_block.bell block @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.12 0.82
