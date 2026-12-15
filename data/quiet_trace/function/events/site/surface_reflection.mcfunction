execute store result score #late_site_sound qt run random value 1..3
execute if score #late_site_sound qt matches 1 run function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.16 0.48",key:"1",targets:"@a[gamemode=survival,distance=..30]"}
execute if score #late_site_sound qt matches 2 run function quiet_trace:audio/dispatch {cue:"minecraft:block.glass.break voice @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.10 0.36",key:"10",targets:"@a[gamemode=survival,distance=..30]"}
execute if score #late_site_sound qt matches 3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.pling voice @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.10 0.58",key:"22",targets:"@a[gamemode=survival,distance=..30]"}
