data modify storage quiet_trace:campaign walk set value {path:[],status:"surveying"}
execute if score #cw_allow_bridge qt matches 1 run data modify storage quiet_trace:campaign walk.allowBridge set value 1
scoreboard players set #cw_span qt 0
execute store result storage quiet_trace:campaign walk.from int 1 run scoreboard players get #cw_from qt
execute store result storage quiet_trace:campaign walk.to int 1 run scoreboard players get #cw_to qt
execute unless data storage quiet_trace:campaign walk_input.a.port.x run return run function quiet_trace:geography/campaign/walk/fail
execute unless data storage quiet_trace:campaign walk_input.b.port.x run return run function quiet_trace:geography/campaign/walk/fail
data modify storage quiet_trace:campaign walk.a set from storage quiet_trace:campaign walk_input.a.port
data modify storage quiet_trace:campaign walk.b set from storage quiet_trace:campaign walk_input.b.port
execute if score #cn_preflight qt matches 1 run function quiet_trace:geography/campaign/network/conflict/prepare_walk_connectors
execute store result score #cw_ax qt run data get storage quiet_trace:campaign walk.a.x
execute store result score #cw_az qt run data get storage quiet_trace:campaign walk.a.z
execute store result score #cw_ay qt run data get storage quiet_trace:campaign walk.a.y
execute store result score #cw_bx qt run data get storage quiet_trace:campaign walk.b.x
execute store result score #cw_bz qt run data get storage quiet_trace:campaign walk.b.z
execute store result score #cw_by qt run data get storage quiet_trace:campaign walk.b.y
execute store result score #cw_a_sitez qt run data get storage quiet_trace:campaign walk_input.a.z
execute store result score #cw_b_sitez qt run data get storage quiet_trace:campaign walk_input.b.z
execute if score #cw_variant qt matches 9..16 store result score #cw_ax qt run data get storage quiet_trace:campaign walk.b.x
execute if score #cw_variant qt matches 9..16 store result score #cw_az qt run data get storage quiet_trace:campaign walk.b.z
execute if score #cw_variant qt matches 9..16 store result score #cw_ay qt run data get storage quiet_trace:campaign walk.b.y
execute if score #cw_variant qt matches 9..16 store result score #cw_bx qt run data get storage quiet_trace:campaign walk.a.x
execute if score #cw_variant qt matches 9..16 store result score #cw_bz qt run data get storage quiet_trace:campaign walk.a.z
execute if score #cw_variant qt matches 9..16 store result score #cw_by qt run data get storage quiet_trace:campaign walk.a.y
execute if score #cw_variant qt matches 9..16 store result score #cw_a_sitez qt run data get storage quiet_trace:campaign walk_input.b.z
execute if score #cw_variant qt matches 9..16 store result score #cw_b_sitez qt run data get storage quiet_trace:campaign walk_input.a.z
execute if score #cw_variant qt matches 35..36 store result score #cw_ax qt run data get storage quiet_trace:campaign walk.b.x
execute if score #cw_variant qt matches 35..36 store result score #cw_az qt run data get storage quiet_trace:campaign walk.b.z
execute if score #cw_variant qt matches 35..36 store result score #cw_ay qt run data get storage quiet_trace:campaign walk.b.y
execute if score #cw_variant qt matches 35..36 store result score #cw_bx qt run data get storage quiet_trace:campaign walk.a.x
execute if score #cw_variant qt matches 35..36 store result score #cw_bz qt run data get storage quiet_trace:campaign walk.a.z
execute if score #cw_variant qt matches 35..36 store result score #cw_by qt run data get storage quiet_trace:campaign walk.a.y
execute if score #cw_variant qt matches 35..36 store result score #cw_a_sitez qt run data get storage quiet_trace:campaign walk_input.b.z
execute if score #cw_variant qt matches 35..36 store result score #cw_b_sitez qt run data get storage quiet_trace:campaign walk_input.a.z
execute if score #cw_variant qt matches 39..40 store result score #cw_ax qt run data get storage quiet_trace:campaign walk.b.x
execute if score #cw_variant qt matches 39..40 store result score #cw_az qt run data get storage quiet_trace:campaign walk.b.z
execute if score #cw_variant qt matches 39..40 store result score #cw_ay qt run data get storage quiet_trace:campaign walk.b.y
execute if score #cw_variant qt matches 39..40 store result score #cw_bx qt run data get storage quiet_trace:campaign walk.a.x
execute if score #cw_variant qt matches 39..40 store result score #cw_bz qt run data get storage quiet_trace:campaign walk.a.z
execute if score #cw_variant qt matches 39..40 store result score #cw_by qt run data get storage quiet_trace:campaign walk.a.y
execute if score #cw_variant qt matches 39..40 store result score #cw_a_sitez qt run data get storage quiet_trace:campaign walk_input.b.z
execute if score #cw_variant qt matches 39..40 store result score #cw_b_sitez qt run data get storage quiet_trace:campaign walk_input.a.z
execute if score #cw_variant qt matches 25..32 store result score #cw_ax qt run data get storage quiet_trace:campaign walk.b.x
execute if score #cw_variant qt matches 25..32 store result score #cw_az qt run data get storage quiet_trace:campaign walk.b.z
execute if score #cw_variant qt matches 25..32 store result score #cw_ay qt run data get storage quiet_trace:campaign walk.b.y
execute if score #cw_variant qt matches 25..32 store result score #cw_bx qt run data get storage quiet_trace:campaign walk.a.x
execute if score #cw_variant qt matches 25..32 store result score #cw_bz qt run data get storage quiet_trace:campaign walk.a.z
execute if score #cw_variant qt matches 25..32 store result score #cw_by qt run data get storage quiet_trace:campaign walk.a.y
execute if score #cw_variant qt matches 25..32 store result score #cw_a_sitez qt run data get storage quiet_trace:campaign walk_input.b.z
execute if score #cw_variant qt matches 25..32 store result score #cw_b_sitez qt run data get storage quiet_trace:campaign walk_input.a.z
scoreboard players set #cw_order qt 0
execute if score #cw_variant qt matches 17..32 run scoreboard players set #cw_order qt 1
execute if score #cw_variant qt matches 41..49 run scoreboard players set #cw_order qt 2
execute if score #cw_variant qt matches 17..24 if data storage quiet_trace:campaign network.detourSite.bounds run scoreboard players set #cw_order qt 4
execute if score #cw_variant qt matches 45..49 if data storage quiet_trace:campaign network.terrainObstacle.bounds run scoreboard players set #cw_order qt 4
execute if score #cw_variant qt matches 49 if data storage quiet_trace:campaign network.detourSite.bounds run scoreboard players set #cw_order qt 4
execute if score #cw_order qt matches 4 if score #cw_variant qt matches 17..24 if data storage quiet_trace:campaign network.detourSite.bounds run data modify storage quiet_trace:campaign walk.detour.bounds set from storage quiet_trace:campaign network.detourSite.bounds
execute if score #cw_order qt matches 4 if score #cw_variant qt matches 45..48 if data storage quiet_trace:campaign network.terrainObstacle.bounds run data modify storage quiet_trace:campaign walk.detour.bounds set from storage quiet_trace:campaign network.terrainObstacle.bounds
execute if score #cw_order qt matches 4 if score #cw_variant qt matches 49 run function quiet_trace:geography/campaign/network/prepare_detour_bounds
scoreboard players set #cw_as qt -1
scoreboard players set #cw_bs qt -1
execute if score #cw_az qt > #cw_a_sitez qt run scoreboard players set #cw_as qt 1
execute if score #cw_bz qt > #cw_b_sitez qt run scoreboard players set #cw_bs qt 1
scoreboard players set #cw_two qt 2
scoreboard players operation #cw_aoutz qt = #cw_as qt
scoreboard players operation #cw_aoutz qt *= #cw_two qt
scoreboard players operation #cw_aoutz qt += #cw_az qt
scoreboard players operation #cw_boutz qt = #cw_bs qt
scoreboard players operation #cw_boutz qt *= #cw_two qt
scoreboard players operation #cw_boutz qt += #cw_bz qt
execute if score #cw_order qt matches 1 run return run function quiet_trace:geography/campaign/walk/start_x
execute if score #cw_order qt matches 2 run return run function quiet_trace:geography/campaign/walk/start_early
execute if score #cw_order qt matches 4 run return run function quiet_trace:geography/campaign/walk/start_detour

# Same-column links are valid: the planner routes out to a bounded offset and
# returns along the shared geographic axis instead of rejecting the edge.
scoreboard players operation #cw_x qt = #cw_ax qt
scoreboard players operation #cw_z qt = #cw_aoutz qt
scoreboard players operation #cw_endz qt = #cw_boutz qt
execute if score #cw_as qt matches 1 if score #cw_bs qt matches -1 if score #cw_endz qt < #cw_z qt run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_as qt matches -1 if score #cw_bs qt matches 1 if score #cw_endz qt > #cw_z qt run return run function quiet_trace:geography/campaign/walk/fail
scoreboard players operation #cw_via qt = #cw_z qt
execute if score #cw_as qt matches 1 run scoreboard players operation #cw_via qt > #cw_endz qt
execute if score #cw_as qt matches -1 run scoreboard players operation #cw_via qt < #cw_endz qt
execute if score #cw_as qt = #cw_bs qt if score #cw_as qt matches 1 run scoreboard players add #cw_via qt 8
execute if score #cw_as qt = #cw_bs qt if score #cw_as qt matches -1 run scoreboard players remove #cw_via qt 8
# Fine terrain-contour alternatives use 4-block offsets around the first tested corridor.
# Reverse candidates target the same authored outward corridor from the destination port.
execute if score #cw_variant qt matches 35..36 run scoreboard players operation #cw_via qt = #cw_boutz qt
execute if score #cw_variant qt matches 35..36 run scoreboard players add #cw_via qt 10
execute if score #cw_variant qt matches 39..40 run scoreboard players operation #cw_via qt = #cw_boutz qt
execute if score #cw_variant qt matches 39..40 run scoreboard players add #cw_via qt 10
# If natural terrain rejects the straight dogleg, try bounded parallel corridors.
scoreboard players set #cw_offset qt 0
execute if score #cw_variant qt matches 1 run scoreboard players set #cw_offset qt -8
execute if score #cw_variant qt matches 2 run scoreboard players set #cw_offset qt 8
execute if score #cw_variant qt matches 3 run scoreboard players set #cw_offset qt -16
execute if score #cw_variant qt matches 4 run scoreboard players set #cw_offset qt 16
execute if score #cw_variant qt matches 5 run scoreboard players set #cw_offset qt -24
execute if score #cw_variant qt matches 6 run scoreboard players set #cw_offset qt 24
execute if score #cw_variant qt matches 7 run scoreboard players set #cw_offset qt -32
execute if score #cw_variant qt matches 8 run scoreboard players set #cw_offset qt 32
execute if score #cw_variant qt matches 10 run scoreboard players set #cw_offset qt -8
execute if score #cw_variant qt matches 11 run scoreboard players set #cw_offset qt 8
execute if score #cw_variant qt matches 12 run scoreboard players set #cw_offset qt -16
execute if score #cw_variant qt matches 13 run scoreboard players set #cw_offset qt 16
execute if score #cw_variant qt matches 14 run scoreboard players set #cw_offset qt -24
execute if score #cw_variant qt matches 15 run scoreboard players set #cw_offset qt 24
execute if score #cw_variant qt matches 16 run scoreboard players set #cw_offset qt -32
execute if score #cw_variant qt matches 33 run scoreboard players set #cw_offset qt -4
execute if score #cw_variant qt matches 34 run scoreboard players set #cw_offset qt 4
execute if score #cw_variant qt matches 35 run scoreboard players set #cw_offset qt -4
execute if score #cw_variant qt matches 36 run scoreboard players set #cw_offset qt 4
execute if score #cw_variant qt matches 37 run scoreboard players set #cw_offset qt -2
execute if score #cw_variant qt matches 38 run scoreboard players set #cw_offset qt 2
execute if score #cw_variant qt matches 39 run scoreboard players set #cw_offset qt -2
execute if score #cw_variant qt matches 40 run scoreboard players set #cw_offset qt 2
scoreboard players operation #cw_via qt += #cw_offset qt
scoreboard players operation #cw_length qt = #cw_via qt
scoreboard players operation #cw_length qt -= #cw_z qt
scoreboard players operation #cw_length qt *= #cw_as qt
scoreboard players operation #cw_dist qt = #cw_bx qt
scoreboard players operation #cw_dist qt -= #cw_ax qt
scoreboard players set #cw_neg qt -1
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_via qt
scoreboard players operation #cw_dist qt -= #cw_endz qt
scoreboard players operation #cw_dist qt *= #cw_as qt
scoreboard players operation #cw_length qt += #cw_dist qt
execute unless score #cw_length qt matches 1..1280 run return run function quiet_trace:geography/campaign/walk/fail
scoreboard players operation #cw_prev qt = #cw_ay qt
scoreboard players set #cw_leg qt 0
scoreboard players set #cw_owned qt 0
scoreboard players set #cw_state qt 1
