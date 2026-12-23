# Route around a surveyed site or the last sampled terrain obstruction. Every
# leg uses the ordinary bounded one-block terrain scanner; no checks are bypassed.
execute unless data storage quiet_trace:campaign walk.detour.bounds run return run function quiet_trace:geography/campaign/walk/fail
execute unless data storage quiet_trace:campaign walk_input.a.bounds run return run function quiet_trace:geography/campaign/walk/fail

# The source egress is one block beyond its declared footprint. The first leg
# stays on the authored outward side of the source port before turning toward
# the blocker, so it cannot cut through the source structure.
execute store result score #cw_detour_minx qt run data get storage quiet_trace:campaign walk_input.a.bounds.minX
execute store result score #cw_detour_maxx qt run data get storage quiet_trace:campaign walk_input.a.bounds.maxX
scoreboard players operation #cw_source_exit_x qt = #cw_detour_minx qt
scoreboard players remove #cw_source_exit_x qt 1
execute if score #cw_bx qt > #cw_ax qt run scoreboard players operation #cw_source_exit_x qt = #cw_detour_maxx qt
execute if score #cw_bx qt > #cw_ax qt run scoreboard players add #cw_source_exit_x qt 1
# One last bounded variant lets the route clear the source structure's terrain
# transition before turning across the bypass lane.
execute if score #cw_variant qt matches 49 if score #cw_bx qt > #cw_ax qt run scoreboard players add #cw_source_exit_x qt 12
execute if score #cw_variant qt matches 49 if score #cw_bx qt < #cw_ax qt run scoreboard players remove #cw_source_exit_x qt 12

# Bracket the actual intermediate structure with a three-block route clearance.
execute store result score #cw_block_minx qt run data get storage quiet_trace:campaign walk.detour.bounds.minX
execute store result score #cw_block_maxx qt run data get storage quiet_trace:campaign walk.detour.bounds.maxX
scoreboard players operation #cw_detour_entry_x qt = #cw_block_maxx qt
scoreboard players add #cw_detour_entry_x qt 3
scoreboard players operation #cw_detour_exit_x qt = #cw_block_minx qt
scoreboard players remove #cw_detour_exit_x qt 3
execute if score #cw_bx qt > #cw_ax qt run scoreboard players operation #cw_detour_entry_x qt = #cw_block_minx qt
execute if score #cw_bx qt > #cw_ax qt run scoreboard players remove #cw_detour_entry_x qt 3
execute if score #cw_bx qt > #cw_ax qt run scoreboard players operation #cw_detour_exit_x qt = #cw_block_maxx qt
execute if score #cw_bx qt > #cw_ax qt run scoreboard players add #cw_detour_exit_x qt 3
# The final terrain candidate crosses the obstruction's destination-side
# clearance instead of repeating the source-side turn. This lets its ordinary
# sampled legs seek a different terrain corridor (for example, around a short
# water channel beside the obstruction) without expanding the retry budget.
execute if score #cw_variant qt matches 49 if score #cw_bx qt > #cw_ax qt run scoreboard players operation #cw_detour_entry_x qt = #cw_block_maxx qt
execute if score #cw_variant qt matches 49 if score #cw_bx qt > #cw_ax qt run scoreboard players add #cw_detour_entry_x qt 3
execute if score #cw_variant qt matches 49 if score #cw_bx qt > #cw_ax qt run scoreboard players operation #cw_detour_exit_x qt = #cw_detour_entry_x qt
execute if score #cw_variant qt matches 49 if score #cw_bx qt > #cw_ax qt run scoreboard players add #cw_detour_exit_x qt 8
execute if score #cw_variant qt matches 49 if score #cw_bx qt < #cw_ax qt run scoreboard players operation #cw_detour_entry_x qt = #cw_block_minx qt
execute if score #cw_variant qt matches 49 if score #cw_bx qt < #cw_ax qt run scoreboard players remove #cw_detour_entry_x qt 3
execute if score #cw_variant qt matches 49 if score #cw_bx qt < #cw_ax qt run scoreboard players operation #cw_detour_exit_x qt = #cw_detour_entry_x qt
execute if score #cw_variant qt matches 49 if score #cw_bx qt < #cw_ax qt run scoreboard players remove #cw_detour_exit_x qt 8
# Reject routes whose source, blocker, destination, or waypoint order overlaps.
execute if score #cw_bx qt > #cw_ax qt if score #cw_source_exit_x qt <= #cw_ax qt run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bx qt > #cw_ax qt if score #cw_source_exit_x qt >= #cw_detour_entry_x qt run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bx qt > #cw_ax qt if score #cw_detour_entry_x qt >= #cw_detour_exit_x qt run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bx qt > #cw_ax qt if score #cw_detour_exit_x qt >= #cw_bx qt run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bx qt < #cw_ax qt if score #cw_source_exit_x qt >= #cw_ax qt run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bx qt < #cw_ax qt if score #cw_source_exit_x qt <= #cw_detour_entry_x qt run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bx qt < #cw_ax qt if score #cw_detour_entry_x qt <= #cw_detour_exit_x qt run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bx qt < #cw_ax qt if score #cw_detour_exit_x qt <= #cw_bx qt run return run function quiet_trace:geography/campaign/walk/fail

# Initialize the destination approach on every attempt. Candidate slots encode
# four bounded offsets on alternating sides of the surveyed blocker.
scoreboard players operation #cw_endz qt = #cw_boutz qt
scoreboard players operation #cw_joinz qt = #cw_bz qt
execute store result score #cw_detour_minz qt run data get storage quiet_trace:campaign walk.detour.bounds.minZ
execute store result score #cw_detour_maxz qt run data get storage quiet_trace:campaign walk.detour.bounds.maxZ
scoreboard players set #cw_detour_margin qt 3
execute if score #cw_variant qt matches 19..20 run scoreboard players set #cw_detour_margin qt 15
execute if score #cw_variant qt matches 21..22 run scoreboard players set #cw_detour_margin qt 25
execute if score #cw_variant qt matches 23..24 run scoreboard players set #cw_detour_margin qt 35
execute if score #cw_variant qt matches 47..48 run scoreboard players set #cw_detour_margin qt 15
execute if score #cw_variant qt matches 49 run scoreboard players set #cw_detour_margin qt 3
scoreboard players operation #cw_crossz qt = #cw_detour_minz qt
scoreboard players operation #cw_crossz qt -= #cw_detour_margin qt
scoreboard players operation #cw_south qt = #cw_crossz qt
scoreboard players operation #cw_north qt = #cw_detour_maxz qt
scoreboard players operation #cw_north qt += #cw_detour_margin qt
execute if score #cw_variant qt matches 18 run scoreboard players operation #cw_crossz qt = #cw_north qt
execute if score #cw_variant qt matches 20 run scoreboard players operation #cw_crossz qt = #cw_north qt
execute if score #cw_variant qt matches 22 run scoreboard players operation #cw_crossz qt = #cw_north qt
execute if score #cw_variant qt matches 24 run scoreboard players operation #cw_crossz qt = #cw_north qt
execute if score #cw_variant qt matches 46 run scoreboard players operation #cw_crossz qt = #cw_north qt
execute if score #cw_variant qt matches 48 run scoreboard players operation #cw_crossz qt = #cw_north qt
execute if score #cw_variant qt matches 49 run scoreboard players operation #cw_crossz qt = #cw_north qt
# Candidate 49 leaves the source egress, reaches the surveyed bypass lane at
# the source boundary, and only then crosses X. Earlier detours returned to the
# authored port row and crossed a 13-block water corridor there.
execute if score #cw_variant qt matches 49 run scoreboard players operation #cw_az qt = #cw_crossz qt

# Bound the complete eight-leg X-Z-X-Z-X-Z-X-Z route before scanning chunks.
scoreboard players set #cw_neg qt -1
scoreboard players set #cw_length qt 0
scoreboard players operation #cw_dist qt = #cw_source_exit_x qt
scoreboard players operation #cw_dist qt -= #cw_ax qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_az qt
scoreboard players operation #cw_dist qt -= #cw_aoutz qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_detour_entry_x qt
scoreboard players operation #cw_dist qt -= #cw_source_exit_x qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_crossz qt
scoreboard players operation #cw_dist qt -= #cw_az qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_detour_exit_x qt
scoreboard players operation #cw_dist qt -= #cw_detour_entry_x qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_endz qt
scoreboard players operation #cw_dist qt -= #cw_crossz qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_bx qt
scoreboard players operation #cw_dist qt -= #cw_detour_exit_x qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_joinz qt
scoreboard players operation #cw_dist qt -= #cw_endz qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
execute unless score #cw_length qt matches 1..1280 run return run function quiet_trace:geography/campaign/walk/fail

scoreboard players set #cw_order qt 4
scoreboard players operation #cw_prev qt = #cw_ay qt
scoreboard players operation #cw_x qt = #cw_ax qt
scoreboard players operation #cw_z qt = #cw_aoutz qt
scoreboard players set #cw_leg qt 0
scoreboard players set #cw_owned qt 0
scoreboard players set #cw_state qt 1
