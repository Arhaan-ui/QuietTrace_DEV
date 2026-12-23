# Do not build a single remote site until every canonical route edge has a
# terrain-approved plan. Incomplete or failed surveys remain paused for review.
execute if score #cp_install qt matches 1 unless data storage quiet_trace:campaign network.plannedEdges[31] run return run function quiet_trace:geography/campaign/network/blocked
execute unless score #cp_install qt matches 1 unless data storage quiet_trace:campaign network.plannedEdges[30] run return run function quiet_trace:geography/campaign/network/blocked
# This is the only transition to clear: it occurs after the final candidate's
# scan and commit have returned through network/advance with the complete count.
execute if score #cp_install qt matches 1 if score #cn_edge qt matches 32 if data storage quiet_trace:campaign network{candidateReservation:[]} run data modify storage quiet_trace:campaign network.conflictValidation set value "clear"
execute unless score #cp_install qt matches 1 if score #cn_edge qt matches 31 if data storage quiet_trace:campaign network{candidateReservation:[]} run data modify storage quiet_trace:campaign network.conflictValidation set value "clear"
execute unless data storage quiet_trace:campaign network{conflictValidation:"clear"} run return run function quiet_trace:geography/campaign/network/blocked
scoreboard players set #cn_preflight qt 0
scoreboard players set #cn_preflight_done qt 1
scoreboard players set #cn_state qt 4
data modify storage quiet_trace:campaign network.status set value "preflight_complete"
data modify storage quiet_trace:campaign network.phase set value "preflight_complete"
data modify storage quiet_trace:campaign plan.status set value "routes_preflighted"
execute if score #cp_install qt matches 0 run tellraw @a {text:"All 31 site-to-site connections passed terrain preflight. No routes or sites were built.",color:"green"}
execute unless score #cp_install qt matches 1 run return 0
scoreboard players set #cp_auto qt 1
scoreboard players set #cp_build_stage qt 4
tellraw @a[tag=qt_installer] {text:"All campaign connections passed terrain preflight. Site construction is beginning.",color:"gray"}
function quiet_trace:geography/campaign/build/next
