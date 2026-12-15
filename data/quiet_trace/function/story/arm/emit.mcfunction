execute unless block ~ ~-1 ~ #quiet_trace:watcher_ground run return 0
execute unless block ~ ~ ~ #quiet_trace:watcher_passable run return 0
function quiet_trace:audio/dispatch {cue:"minecraft:block.gravel.step voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.30 0.72",key:"11",targets:"@a[gamemode=survival,distance=..32]"}
