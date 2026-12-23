# Preserve minimal rejection evidence before another corridor clears walk state.
data modify storage quiet_trace:campaign network.lastAttempt set value {}
execute store result storage quiet_trace:campaign network.lastAttempt.edgeIndex int 1 run scoreboard players get #cn_edge qt
execute store result storage quiet_trace:campaign network.lastAttempt.from int 1 run scoreboard players get #cw_from qt
execute store result storage quiet_trace:campaign network.lastAttempt.to int 1 run scoreboard players get #cw_to qt
execute store result storage quiet_trace:campaign network.lastAttempt.variant int 1 run scoreboard players get #cw_variant qt
data modify storage quiet_trace:campaign network.lastAttempt.status set from storage quiet_trace:campaign walk.status
data modify storage quiet_trace:campaign network.lastAttempt.point set value {}
execute if data storage quiet_trace:campaign walk.point.x run data modify storage quiet_trace:campaign network.lastAttempt.point set from storage quiet_trace:campaign walk.point
execute store result storage quiet_trace:campaign network.lastAttempt.siteHit int 1 run scoreboard players get #cp_hit qt
execute store result storage quiet_trace:campaign network.lastAttempt.checkStage int 1 run scoreboard players get #cw_check_stage qt
execute store result storage quiet_trace:campaign network.lastAttempt.terrainBad int 1 run scoreboard players get #cw_bad qt
execute store result storage quiet_trace:campaign network.lastAttempt.delta int 1 run scoreboard players get #cw_delta qt
execute store result storage quiet_trace:campaign network.lastAttempt.bridge int 1 run scoreboard players get #cw_bridge qt
execute store result storage quiet_trace:campaign network.lastAttempt.bridgeSpan int 1 run scoreboard players get #cw_span qt
data modify storage quiet_trace:campaign network.attempts append from storage quiet_trace:campaign network.lastAttempt
# Preserve the exact intermediate structure that rejected this sampled route.
# Candidate endpoint sites are not blockers; the later detour uses this saved
# surveyed record and still checks every resulting terrain sample normally.
scoreboard players operation #cw_detour_index qt = #cw_check_stage qt
scoreboard players remove #cw_detour_index qt 4
data modify storage quiet_trace:campaign network.detour_input set value {}
execute store result storage quiet_trace:campaign network.detour_input.detourIndex int 1 run scoreboard players get #cw_detour_index qt
execute if score #cp_hit qt matches 1 if score #cw_check_stage qt matches 4..31 unless score #cw_check_stage qt = #cw_from qt unless score #cw_check_stage qt = #cw_to qt run function quiet_trace:geography/campaign/network/capture_detour with storage quiet_trace:campaign network.detour_input
execute if score #cw_bad qt matches 1 unless score #cp_hit qt matches 1 if data storage quiet_trace:campaign network.lastAttempt.point.x run function quiet_trace:geography/campaign/network/capture_terrain_obstacle
