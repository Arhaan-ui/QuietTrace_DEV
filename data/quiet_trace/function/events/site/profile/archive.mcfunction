# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 78
execute positioned ~-20 ~2 ~-3 run function quiet_trace:audio/dispatch {cue:"minecraft:item.book.page_turn voice @a[gamemode=survival,distance=..19] ~ ~ ~ 0.3 0.64",key:"15",targets:"@a[gamemode=survival,distance=..19]"}
