# Keep owned chunks loaded for this candidate to avoid repeated chunk reloads.
# Existing forced chunks are borrowed, never added to the ownership list.
execute unless data storage quiet_trace:campaign survey_owned run data modify storage quiet_trace:campaign survey_owned set value []
$execute in minecraft:overworld positioned $(x) 0 $(z) store success score #cp_forced qt run forceload query ~ ~
$execute in minecraft:overworld positioned $(x) 0 $(z) if score #cp_forced qt matches 0 store success score #cp_own qt run forceload add ~ ~
execute if score #cp_forced qt matches 0 if score #cp_own qt matches 1 run data modify storage quiet_trace:campaign survey_owned append from storage quiet_trace:campaign work.probe
execute if score #cp_forced qt matches 0 if score #cp_own qt matches 0 run function quiet_trace:geography/campaign/release_all
execute if score #cp_forced qt matches 0 if score #cp_own qt matches 0 run scoreboard players set #cp_state qt 6
scoreboard players set #cp_own qt 0
