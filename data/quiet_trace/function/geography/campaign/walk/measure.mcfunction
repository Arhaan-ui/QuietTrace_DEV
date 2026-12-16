execute store result score #cw_y qt run data get entity @s Pos[1] 1
scoreboard players set #cw_bad qt 0
scoreboard players operation #cw_delta qt = #cw_y qt
scoreboard players operation #cw_delta qt -= #cw_prev qt
# Small dry contour breaks may be regraded by one block; footing and headroom remain mandatory.
# Water remains governed by the separate bridge checks, and grades beyond these limits reject.
execute if score #cw_delta qt matches 2 unless block ~ ~-1 ~ minecraft:water run scoreboard players operation #cw_y qt = #cw_prev qt
execute if score #cw_delta qt matches 2 unless block ~ ~-1 ~ minecraft:water run scoreboard players add #cw_y qt 1
execute if score #cw_delta qt matches 2 unless block ~ ~-1 ~ minecraft:water run tp @s ~ ~-1 ~
execute if score #cw_delta qt matches -2 unless block ~ ~-1 ~ minecraft:water run scoreboard players operation #cw_y qt = #cw_prev qt
execute if score #cw_delta qt matches -2 unless block ~ ~-1 ~ minecraft:water run scoreboard players remove #cw_y qt 1
execute if score #cw_delta qt matches -2 unless block ~ ~-1 ~ minecraft:water run tp @s ~ ~1 ~
# On bridge-enabled links, align a bounded water depression to a one-step deck grade.
execute if score #cw_allow_bridge qt matches 1 if score #cw_delta qt matches -5..-2 if block ~ ~-1 ~ minecraft:water run scoreboard players operation #cw_y qt = #cw_prev qt
execute if score #cw_allow_bridge qt matches 1 if score #cw_delta qt matches -5..-2 if block ~ ~-1 ~ minecraft:water run scoreboard players remove #cw_y qt 1
execute if score #cw_allow_bridge qt matches 1 if score #cw_delta qt matches -2 if block ~ ~-1 ~ minecraft:water run tp @s ~ ~1 ~
execute if score #cw_allow_bridge qt matches 1 if score #cw_delta qt matches -3 if block ~ ~-1 ~ minecraft:water run tp @s ~ ~2 ~
execute if score #cw_allow_bridge qt matches 1 if score #cw_delta qt matches -4 if block ~ ~-1 ~ minecraft:water run tp @s ~ ~3 ~
execute if score #cw_allow_bridge qt matches 1 if score #cw_delta qt matches -5 if block ~ ~-1 ~ minecraft:water run tp @s ~ ~4 ~
# A dry depression up to five blocks deep may use a one-step raised landing.
# The later footing guard requires a bearing block within two blocks below the landing.
execute if score #cw_delta qt matches -5..-3 unless block ~ ~-1 ~ minecraft:water run scoreboard players operation #cw_y qt = #cw_prev qt
execute if score #cw_delta qt matches -5..-3 unless block ~ ~-1 ~ minecraft:water run scoreboard players remove #cw_y qt 1
execute if score #cw_delta qt matches -3 unless block ~ ~-1 ~ minecraft:water run tp @s ~ ~2 ~
execute if score #cw_delta qt matches -4 unless block ~ ~-1 ~ minecraft:water run tp @s ~ ~3 ~
execute if score #cw_delta qt matches -5 unless block ~ ~-1 ~ minecraft:water run tp @s ~ ~4 ~
scoreboard players operation #cw_delta qt = #cw_y qt
scoreboard players operation #cw_delta qt -= #cw_prev qt
execute unless score #cw_delta qt matches -1..1 run scoreboard players set #cw_bad qt 1
function quiet_trace:geography/campaign/walk/clearance
scoreboard players set #cw_measured qt 1
kill @s
