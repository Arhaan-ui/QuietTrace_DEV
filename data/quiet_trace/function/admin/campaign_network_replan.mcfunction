# Rebuild only a failed or interrupted, unbuilt campaign route preflight. The saved
# terrain plan and all player progress remain untouched; the graph is surveyed again.
execute unless score #cp_state qt matches 4 run return 0
execute if score #cn_state qt matches 2 unless data storage quiet_trace:campaign network{status:"blocked_requires_inspection"} run return 0
execute if score #cn_state qt matches 1 unless score #cn_preflight qt matches 1 run return 0
execute if score #cn_state qt matches 0 if data storage quiet_trace:campaign network run return 0
execute unless score #cn_state qt matches 0 unless score #cn_state qt matches 1 unless score #cn_state qt matches 2 run return 0
execute unless score #cn_preflight_done qt matches 0 run return 0
execute unless score #cp_build_stage qt matches 0 run return 0
execute unless score #installed qt matches 0 run return 0
execute if data storage quiet_trace:campaign plan.built[0] run return 0
execute unless data storage quiet_trace:campaign plan.sites[27] run return 0
# When resuming after a source change or interrupted preflight, release its
# temporary chunk ticket before clearing the old walk state and rebuilding.
execute if score #cn_state qt matches 1 if score #cw_owned qt matches 1 if data storage quiet_trace:campaign walk.point.x run function quiet_trace:geography/campaign/walk/release with storage quiet_trace:campaign walk.point
scoreboard players set #cn_state qt 0
scoreboard players set #cn_edge qt 0
scoreboard players set #cn_preflight qt 0
scoreboard players set #cw_state qt 0
scoreboard players set #cw_variant qt 0
scoreboard players set #cn_probe_phase qt 0
scoreboard players set #cn_rail_phase qt 0
scoreboard players set #cn_rail_index qt 0
data remove storage quiet_trace:campaign walk
data remove storage quiet_trace:campaign walk_input
data remove storage quiet_trace:campaign network
function quiet_trace:geography/campaign/network/start
