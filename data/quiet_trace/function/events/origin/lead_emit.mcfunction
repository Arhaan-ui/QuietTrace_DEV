# Avoid placing or changing any blocks along the approach.
execute unless block ~ ~-1 ~ #quiet_trace:watcher_ground run return 0
execute unless block ~ ~ ~ #quiet_trace:watcher_passable run return 0
function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.35 0.52",key:"1",targets:"@a[gamemode=survival,distance=..32]"}
