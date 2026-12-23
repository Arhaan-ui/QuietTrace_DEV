data remove storage quiet_trace:campaign network.conflictCell
execute store result storage quiet_trace:campaign network.conflictProbe.index int 1 run scoreboard players get #cn_probe_index qt
function quiet_trace:geography/campaign/network/conflict/load_candidate_cell with storage quiet_trace:campaign network.conflictProbe
execute unless data storage quiet_trace:campaign network.conflictCell.x run return run function quiet_trace:geography/campaign/network/preflight_walk_commit
data modify storage quiet_trace:campaign network.reservations append from storage quiet_trace:campaign network.conflictCell
scoreboard players add #cn_probe_index qt 1
