execute store result score #watch_sound qt run random value 1..2
execute if score #watch_sound qt matches 1 run function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..32] ~ ~2 ~ 0.16 0.46",key:"1",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #watch_sound qt matches 2 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.bell voice @a[gamemode=survival,distance=..32] ~ ~2 ~ 0.11 0.54",key:"18",targets:"@a[gamemode=survival,distance=..32]"}
