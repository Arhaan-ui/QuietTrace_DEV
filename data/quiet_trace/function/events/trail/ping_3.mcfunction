# A spatial cue is emitted beyond this cairn, toward the next one and the cabin.
execute positioned ~4 ~1 ~3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,tag=!qt_heard_3,distance=..16] ~ ~ ~ 1.20 0.62",key:"1",targets:"@a[gamemode=survival,tag=!qt_heard_3,distance=..16]"}
execute positioned ~5 ~1 ~4 run function quiet_trace:audio/dispatch {cue:"minecraft:block.gravel.step voice @a[gamemode=survival,tag=!qt_heard_3,distance=..16] ~ ~ ~ 0.62 0.78",key:"11",targets:"@a[gamemode=survival,tag=!qt_heard_3,distance=..16]"}
execute positioned ~4 ~1 ~3 run tag @a[gamemode=survival,tag=!qt_heard_3,distance=..16] add qt_heard_3
execute positioned ~5 ~1 ~4 run tag @a[gamemode=survival,tag=!qt_heard_3,distance=..16] add qt_heard_3
