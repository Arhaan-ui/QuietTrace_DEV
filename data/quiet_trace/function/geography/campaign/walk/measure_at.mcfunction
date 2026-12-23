# Shared site connectors are sampled at their recorded builder-port elevation,
# not at the untouched terrain's highest block. The normal support, clearance,
# and terrain checks still run at that exact cell in `measure`.
scoreboard players set #cw_connector_probe qt 0
$execute if data storage quiet_trace:campaign walk.connectors[0].approach{x:$(x),z:$(z)} run scoreboard players set #cw_connector_probe qt 1
$execute if data storage quiet_trace:campaign walk.connectors[1].approach{x:$(x),z:$(z)} unless data storage quiet_trace:campaign walk.connectors[0].approach{x:$(x),z:$(z)} run scoreboard players set #cw_connector_probe qt 1
$execute if data storage quiet_trace:campaign walk.connectors[0].approach{x:$(x),z:$(z)} run function quiet_trace:geography/campaign/walk/measure_connector with storage quiet_trace:campaign walk.connectors[0].approach
$execute unless data storage quiet_trace:campaign walk.connectors[0].approach{x:$(x),z:$(z)} if data storage quiet_trace:campaign walk.connectors[1].approach{x:$(x),z:$(z)} run function quiet_trace:geography/campaign/walk/measure_connector with storage quiet_trace:campaign walk.connectors[1].approach
execute if score #cw_connector_probe qt matches 0 run function quiet_trace:geography/campaign/walk/measure_ground with storage quiet_trace:campaign walk.point
