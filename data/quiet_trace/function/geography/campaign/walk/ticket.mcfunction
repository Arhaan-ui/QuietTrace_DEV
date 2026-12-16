scoreboard players set #cw_owned qt 0
scoreboard players set #cw_age qt 0
$execute in minecraft:overworld positioned $(x) 0 $(z) store success score #cw_forced qt run forceload query ~ ~
$execute in minecraft:overworld positioned $(x) 0 $(z) if score #cw_forced qt matches 0 store success score #cw_owned qt run forceload add ~ ~
execute if score #cw_forced qt matches 0 if score #cw_owned qt matches 0 run function quiet_trace:geography/campaign/walk/fail
