scoreboard players set #trail2 qt 1
function quiet_trace:audio/request {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.95 0.76",key:"1",targets:"@a[gamemode=survival,distance=..24]"}
particle minecraft:end_rod ~ ~2 ~ 0.12 0.16 0.12 0.01 6 force @a[gamemode=survival,distance=..18]
tellraw @a[gamemode=survival,distance=..24] {text:"The second stone answers. One marker remains before the cabin.",color:"gray"}
