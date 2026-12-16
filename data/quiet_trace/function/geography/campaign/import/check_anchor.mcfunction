$execute store result score #ci_read_stage qt run data get storage quiet_trace:campaign options.import.anchors[$(index)].stage
$execute unless score #ci_read_stage qt matches $(stage) run scoreboard players set #ci_ok qt 0
$execute unless data storage quiet_trace:campaign options.import.anchors[$(index)].x run scoreboard players set #ci_ok qt 0
$execute unless data storage quiet_trace:campaign options.import.anchors[$(index)].z run scoreboard players set #ci_ok qt 0
$execute store result score #ci_x qt run data get storage quiet_trace:campaign options.import.anchors[$(index)].x
$execute store result score #ci_z qt run data get storage quiet_trace:campaign options.import.anchors[$(index)].z
execute unless score #ci_x qt matches -29990000..29990000 run scoreboard players set #ci_ok qt 0
execute unless score #ci_z qt matches -29990000..29990000 run scoreboard players set #ci_ok qt 0
