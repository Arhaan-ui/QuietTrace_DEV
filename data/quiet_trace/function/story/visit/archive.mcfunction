execute unless score #v9 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v9 qt 1
function quiet_trace:audio/request {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..34] ~ ~ ~ 0.22 0.68",key:"13",targets:"@a[gamemode=survival,distance=..34]"}
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
