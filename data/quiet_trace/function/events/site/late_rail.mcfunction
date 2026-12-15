execute store result score #late_site_sound qt run random value 1..3
execute if score #late_site_sound qt matches 1 run function quiet_trace:audio/dispatch {cue:"minecraft:entity.minecart.riding voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.42",key:"32",targets:"@a[gamemode=survival,distance=..28]"}
execute if score #late_site_sound qt matches 2 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.12 0.48",key:"5",targets:"@a[gamemode=survival,distance=..28]"}
execute if score #late_site_sound qt matches 3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.bass voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.36",key:"17",targets:"@a[gamemode=survival,distance=..28]"}
