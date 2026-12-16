# Legacy in-flight surveys may still own a single probe without a list.
$execute unless data storage quiet_trace:campaign survey_owned if score #cp_own qt matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~ ~
scoreboard players set #cp_own qt 0
