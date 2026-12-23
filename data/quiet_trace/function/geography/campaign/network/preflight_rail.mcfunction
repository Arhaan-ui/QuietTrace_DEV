# Persisted three-phase candidate transaction: scan, commit, finalize.
execute unless data storage quiet_trace:campaign rail_link{status:"surveyed"} run return 0
execute if score #cn_rail_phase qt matches 0 run data modify storage quiet_trace:campaign network.candidateReservation set value []
execute if score #cn_rail_phase qt matches 0 run scoreboard players set #cn_rail_index qt 0
execute if score #cn_rail_phase qt matches 0 run scoreboard players set #cn_rail_phase qt 1
execute if score #cn_rail_phase qt matches 1 run return run function quiet_trace:geography/campaign/network/rail/scan_tick
execute if score #cn_rail_phase qt matches 2 run return run function quiet_trace:geography/campaign/network/rail/commit_tick
execute if score #cn_rail_phase qt matches 3 run return run function quiet_trace:geography/campaign/network/rail/finalize
