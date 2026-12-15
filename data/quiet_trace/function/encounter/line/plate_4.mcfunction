# Executed at the detector centre. A retained lamp records each impression.
scoreboard players set #railstep qt 4
scoreboard players set #line_timer qt 0
execute if block ~ ~1 ~2 minecraft:waxed_exposed_copper_bulb run setblock ~ ~1 ~2 minecraft:waxed_exposed_copper_bulb[lit=true]
function quiet_trace:audio/play {cue:"minecraft:block.note_block.harp voice @a[gamemode=survival,distance=..30] ~ ~1 ~2 0.55 1.3348",key:"20",targets:"@a[gamemode=survival,distance=..30]"}
title @a[gamemode=survival,distance=..22] actionbar {text:"IV     Stop ahead     Stay seated",color:"gold"}
