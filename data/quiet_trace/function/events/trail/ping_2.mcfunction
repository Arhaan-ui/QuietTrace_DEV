# A spatial cue is emitted beyond this cairn, toward the next one and the cabin.
execute positioned ~4 ~1 ~3 run playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,tag=!qt_heard_2,distance=..16] ~ ~ ~ 1.20 0.62
execute positioned ~5 ~1 ~4 run playsound minecraft:block.gravel.step block @a[gamemode=survival,tag=!qt_heard_2,distance=..16] ~ ~ ~ 0.62 0.78
execute positioned ~4 ~1 ~3 run tag @a[gamemode=survival,tag=!qt_heard_2,distance=..16] add qt_heard_2
execute positioned ~5 ~1 ~4 run tag @a[gamemode=survival,tag=!qt_heard_2,distance=..16] add qt_heard_2
