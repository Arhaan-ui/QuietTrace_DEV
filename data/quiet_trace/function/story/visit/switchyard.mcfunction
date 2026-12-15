execute unless score #v16 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v16 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
function quiet_trace:audio/request {cue:"minecraft:entity.minecart.riding voice @a[gamemode=survival,distance=..40] ~ ~1 ~ 0.20 0.58",key:"32",targets:"@a[gamemode=survival,distance=..40]"}
