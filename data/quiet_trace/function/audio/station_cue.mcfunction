scoreboard players set #station_audio_latch qt 1
execute if block ~0 ~1 ~2 minecraft:note_block run return 0
function quiet_trace:audio/request {cue:"minecraft:block.bell.use voice @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.35 0.72",key:"4",targets:"@a[gamemode=survival,distance=..30]"}
