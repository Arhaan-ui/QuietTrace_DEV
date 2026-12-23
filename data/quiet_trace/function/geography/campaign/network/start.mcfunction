execute if score #cn_state qt matches 1..3 run return 0
execute unless score #cp_state qt matches 4 run return 0
execute if score #cw_state qt matches 1..6 run return 0
execute unless data storage quiet_trace:campaign plan.sites[27] run return 0
execute if score #cp_install qt matches 1 unless entity @e[type=minecraft:marker,tag=qt_origin,limit=1] run return run function quiet_trace:geography/campaign/network/blocked
execute if score #cp_install qt matches 1 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:geography/campaign/save_opening_port
scoreboard players set #cn_state qt 1
scoreboard players set #cn_edge qt 0
scoreboard players set #cw_variant qt 0
execute unless score #cn_preflight_done qt matches 1 run scoreboard players set #cn_preflight qt 1
execute if score #cn_preflight_done qt matches 1 run scoreboard players set #cn_preflight qt 0
execute unless score #cn_preflight_done qt matches 1 run data modify storage quiet_trace:campaign network set value {status:"preflighting",phase:"preflight",edge:0,plannedEdges:[],reservations:[],candidateReservation:[],conflictValidation:"pending",attempts:[]}
execute unless score #cn_preflight_done qt matches 1 run scoreboard players set #cn_probe_phase qt 0
execute unless score #cn_preflight_done qt matches 1 run scoreboard players set #cn_rail_phase qt 0
execute unless score #cn_preflight_done qt matches 1 run scoreboard players set #cn_rail_index qt 0
execute if score #cn_preflight_done qt matches 1 run data modify storage quiet_trace:campaign network.status set value "building_routes"
execute if score #cn_preflight_done qt matches 1 run data modify storage quiet_trace:campaign network.phase set value "build"
execute if score #cn_preflight_done qt matches 1 run data modify storage quiet_trace:campaign network.edge set value 0
execute if score #cn_preflight_done qt matches 1 run data modify storage quiet_trace:campaign network.attempts set value []
function quiet_trace:geography/campaign/generated/network_edges
execute if score #cn_preflight qt matches 1 if score #cp_install qt matches 1 run tellraw @a[tag=qt_installer] {text:"All campaign connections are being terrain-surveyed before remote construction.",color:"gray"}
execute if score #cn_preflight qt matches 1 if score #cp_install qt matches 0 run tellraw @a {text:"Surveying all campaign connections; no routes or sites are being built.",color:"gray"}
execute if score #cn_preflight qt matches 0 run tellraw @a {text:"Building the preflighted campaign route network.",color:"gray"}
function quiet_trace:geography/campaign/network/dispatch
