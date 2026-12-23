# Candidate cells stay private until every rail sample has passed. The exact
# edge/role key makes replay idempotent if a server stops during commit.
data remove storage quiet_trace:campaign network.conflictCell
execute store result storage quiet_trace:campaign network.commitProbe.index int 1 run scoreboard players get #cn_rail_index qt
function quiet_trace:geography/campaign/network/conflict/load_candidate_cell with storage quiet_trace:campaign network.commitProbe
execute unless data storage quiet_trace:campaign network.conflictCell.x run scoreboard players set #cn_rail_phase qt 3
execute unless data storage quiet_trace:campaign network.conflictCell.x run scoreboard players set #cn_rail_index qt 0
execute unless data storage quiet_trace:campaign network.conflictCell.x run return 0
function quiet_trace:geography/campaign/network/rail/commit_cell with storage quiet_trace:campaign network.conflictCell
scoreboard players add #cn_rail_index qt 1
