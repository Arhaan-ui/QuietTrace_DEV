scoreboard players set #trail1 qt 1
function quiet_trace:audio/request {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.95 0.68",key:"1",targets:"@a[gamemode=survival,distance=..24]"}
particle minecraft:end_rod ~ ~2 ~ 0.12 0.16 0.12 0.01 6 force @a[gamemode=survival,distance=..18]
tellraw @a[gamemode=survival,distance=..24] {text:"The first stone answers. The next marker is further along the same straight bearing.",color:"gray"}
