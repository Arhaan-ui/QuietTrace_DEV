execute unless score #v14 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v14 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
function quiet_trace:audio/request {cue:"minecraft:block.copper_bulb.turn_on voice @a[gamemode=survival,distance=..34] ~ ~1 ~ 0.28 0.62",key:"7",targets:"@a[gamemode=survival,distance=..34]"}
