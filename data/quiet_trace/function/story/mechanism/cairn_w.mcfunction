scoreboard players set #cairn_w qt 1
function quiet_trace:audio/request {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..28] ~ ~2 ~ 0.14 0.92",key:"1",targets:"@a[gamemode=survival,distance=..28]"}
particle minecraft:end_rod ~ ~2 ~ 0.08 0.12 0.08 0.01 4 force @a[gamemode=survival,distance=..20]
tellraw @a[gamemode=survival,distance=..20] {text:"One point of the ring registers.",color:"gray"}
