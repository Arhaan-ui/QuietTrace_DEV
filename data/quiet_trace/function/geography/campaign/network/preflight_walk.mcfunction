# Incremental atomic scan of every terrain-approved walk sample. Candidate cells
# remain staged until the complete route has passed; then commit is resumable.
execute unless data storage quiet_trace:campaign walk{status:"surveyed"} run return 0
execute if score #cn_probe_phase qt matches 0 run data modify storage quiet_trace:campaign network.candidateReservation set value []
execute if score #cn_probe_phase qt matches 0 run scoreboard players set #cn_probe_index qt 0
execute if score #cn_probe_phase qt matches 0 run scoreboard players set #cn_probe_phase qt 1
execute if score #cn_probe_phase qt matches 1 run return run function quiet_trace:geography/campaign/network/conflict/scan_walk_tick
execute if score #cn_probe_phase qt matches 2 run return run function quiet_trace:geography/campaign/network/conflict/commit_walk_tick
