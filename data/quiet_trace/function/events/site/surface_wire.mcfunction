execute store result score #late_site_sound qt run random value 1..3
execute if score #late_site_sound qt matches 1 run function quiet_trace:audio/dispatch {cue:"minecraft:block.copper_bulb.turn_on voice @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.14 0.74",key:"7",targets:"@a[gamemode=survival,distance=..30]"}
execute if score #late_site_sound qt matches 2 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.10 0.66",key:"5",targets:"@a[gamemode=survival,distance=..30]"}
execute if score #late_site_sound qt matches 3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.bell voice @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.12 0.82",key:"18",targets:"@a[gamemode=survival,distance=..30]"}
