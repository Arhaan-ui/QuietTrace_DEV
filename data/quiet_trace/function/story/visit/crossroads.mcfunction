execute unless score #v11 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v11 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
function quiet_trace:audio/request {cue:"minecraft:block.iron_door.open voice @a[gamemode=survival,distance=..34] ~ ~ ~ 0.20 0.62",key:"12",targets:"@a[gamemode=survival,distance=..34]"}
