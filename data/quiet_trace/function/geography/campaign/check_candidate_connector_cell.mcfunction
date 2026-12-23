# Macro: validate exact planned connector feet coordinates without writing blocks.
scoreboard players set #cw_survey qt 1
scoreboard players set #cw_allow_bridge qt 1
scoreboard players set #cw_cell qt 0
scoreboard players set #cw_bad qt 0
$execute positioned $(x) $(y) $(z) if loaded ~ ~ ~ run function quiet_trace:geography/campaign/walk/cell
execute unless score #cw_cell qt matches 1 run scoreboard players set #cp_reason qt 7
$execute unless score #cw_cell qt matches 1 run data modify storage quiet_trace:campaign work.firstFailure set value {x:$(x),y:$(y),z:$(z),reason:7}
execute unless score #cw_cell qt matches 1 store result storage quiet_trace:campaign work.firstFailure.stage int 1 run data get storage quiet_trace:campaign work.result.stage
scoreboard players set #cw_bridge qt 0
scoreboard players set #cw_allow_bridge qt 0
scoreboard players set #cw_survey qt 0
