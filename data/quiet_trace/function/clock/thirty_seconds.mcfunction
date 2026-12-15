scoreboard players set #sec30 qt 0
execute if score #installed qt matches 1 if score #active qt matches 600.. run function quiet_trace:events/watcher_scan
execute if score #installed qt matches 1 if score #active qt matches 300.. if score #originfound qt matches 0 run function quiet_trace:events/origin/lead_scan

execute if score #installed qt matches 1 run function quiet_trace:events/watcher/field_scan
