execute unless score #v18 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v18 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
function quiet_trace:audio/request {cue:"minecraft:block.copper_bulb.turn_on voice @a[gamemode=survival,distance=..36] ~18 ~17 ~-8 0.18 0.58",key:"7",targets:"@a[gamemode=survival,distance=..36]"}
