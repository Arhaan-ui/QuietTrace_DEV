execute unless score #cr_state qt matches 0 run return 0
execute unless data storage quiet_trace:campaign rail_link{status:"built"} run return 0
execute unless data storage quiet_trace:campaign rail_links run data modify storage quiet_trace:campaign rail_links set value []
scoreboard players set #cr_saved qt 0
execute store success score #cr_saved qt run data modify storage quiet_trace:campaign rail_links append from storage quiet_trace:campaign rail_link
execute unless score #cr_saved qt matches 1 run return 0
data remove storage quiet_trace:campaign rail_link
data remove storage quiet_trace:campaign rail_input
