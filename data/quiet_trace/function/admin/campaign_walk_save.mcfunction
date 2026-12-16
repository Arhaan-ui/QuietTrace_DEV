# Archive the completed link before surveying another. Never discards a partial build.
execute unless score #cw_state qt matches 0 run return 0
execute unless data storage quiet_trace:campaign walk{status:"built"} run return 0
execute unless data storage quiet_trace:campaign walk_links run data modify storage quiet_trace:campaign walk_links set value []
scoreboard players set #cw_saved qt 0
execute store success score #cw_saved qt run data modify storage quiet_trace:campaign walk_links append from storage quiet_trace:campaign walk
execute unless score #cw_saved qt matches 1 run return 0
data remove storage quiet_trace:campaign walk
data remove storage quiet_trace:campaign walk_input
