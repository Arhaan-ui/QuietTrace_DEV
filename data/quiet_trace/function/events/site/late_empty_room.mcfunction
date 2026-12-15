execute store result score #late_site_sound qt run random value 1..3
execute if score #late_site_sound qt matches 1 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.hat voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.42",key:"21",targets:"@a[gamemode=survival,distance=..28]"}
execute if score #late_site_sound qt matches 2 run function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.34",key:"1",targets:"@a[gamemode=survival,distance=..28]"}
execute if score #late_site_sound qt matches 3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.12 0.48",key:"13",targets:"@a[gamemode=survival,distance=..28]"}
