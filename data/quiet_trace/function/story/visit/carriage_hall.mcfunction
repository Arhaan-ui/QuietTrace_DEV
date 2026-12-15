execute unless score #v17 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v17 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
function quiet_trace:audio/request {cue:"minecraft:entity.minecart.riding voice @a[gamemode=survival,distance=..36] ~ ~1 ~ 0.16 0.62",key:"32",targets:"@a[gamemode=survival,distance=..36]"}
