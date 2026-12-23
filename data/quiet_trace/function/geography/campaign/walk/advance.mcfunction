# Z-first dogleg candidate.
execute if score #cw_order qt matches 0 if score #cw_leg qt matches 0 if score #cw_z qt = #cw_via qt run scoreboard players set #cw_leg qt 1
execute if score #cw_order qt matches 0 if score #cw_leg qt matches 1 if score #cw_x qt = #cw_bx qt run scoreboard players set #cw_leg qt 2
execute if score #cw_order qt matches 0 if score #cw_leg qt matches 2 if score #cw_z qt = #cw_endz qt run return run function quiet_trace:geography/campaign/walk/ready
execute if score #cw_order qt matches 0 if score #cw_leg qt matches 0 if score #cw_z qt < #cw_via qt run scoreboard players add #cw_z qt 1
execute if score #cw_order qt matches 0 if score #cw_leg qt matches 0 if score #cw_z qt > #cw_via qt run scoreboard players remove #cw_z qt 1
execute if score #cw_order qt matches 0 if score #cw_leg qt matches 1 if score #cw_x qt < #cw_bx qt run scoreboard players add #cw_x qt 1
execute if score #cw_order qt matches 0 if score #cw_leg qt matches 1 if score #cw_x qt > #cw_bx qt run scoreboard players remove #cw_x qt 1
execute if score #cw_order qt matches 0 if score #cw_leg qt matches 2 if score #cw_z qt < #cw_endz qt run scoreboard players add #cw_z qt 1
execute if score #cw_order qt matches 0 if score #cw_leg qt matches 2 if score #cw_z qt > #cw_endz qt run scoreboard players remove #cw_z qt 1

# X-first dogleg candidate.
execute if score #cw_order qt matches 1 if score #cw_leg qt matches 0 if score #cw_x qt = #cw_via qt run scoreboard players set #cw_leg qt 1
execute if score #cw_order qt matches 1 if score #cw_leg qt matches 1 if score #cw_z qt = #cw_boutz qt run scoreboard players set #cw_leg qt 2
execute if score #cw_order qt matches 1 if score #cw_leg qt matches 2 if score #cw_x qt = #cw_bx qt run return run function quiet_trace:geography/campaign/walk/ready
execute if score #cw_order qt matches 1 if score #cw_leg qt matches 0 if score #cw_x qt < #cw_via qt run scoreboard players add #cw_x qt 1
execute if score #cw_order qt matches 1 if score #cw_leg qt matches 0 if score #cw_x qt > #cw_via qt run scoreboard players remove #cw_x qt 1
execute if score #cw_order qt matches 1 if score #cw_leg qt matches 1 if score #cw_z qt < #cw_boutz qt run scoreboard players add #cw_z qt 1
execute if score #cw_order qt matches 1 if score #cw_leg qt matches 1 if score #cw_z qt > #cw_boutz qt run scoreboard players remove #cw_z qt 1
execute if score #cw_order qt matches 1 if score #cw_leg qt matches 2 if score #cw_x qt < #cw_bx qt run scoreboard players add #cw_x qt 1
execute if score #cw_order qt matches 1 if score #cw_leg qt matches 2 if score #cw_x qt > #cw_bx qt run scoreboard players remove #cw_x qt 1

# Four-leg candidate: leave the source corridor, cross to a surveyed parallel, then approach the destination.
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 0 if score #cw_z qt = #cw_bendz qt run scoreboard players set #cw_leg qt 1
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 1 if score #cw_x qt = #cw_via qt run scoreboard players set #cw_leg qt 2
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 2 if score #cw_z qt = #cw_boutz qt run scoreboard players set #cw_leg qt 3
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 3 if score #cw_x qt = #cw_bx qt run return run function quiet_trace:geography/campaign/walk/ready
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 0 if score #cw_z qt < #cw_bendz qt run scoreboard players add #cw_z qt 1
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 0 if score #cw_z qt > #cw_bendz qt run scoreboard players remove #cw_z qt 1
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 1 if score #cw_x qt < #cw_via qt run scoreboard players add #cw_x qt 1
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 1 if score #cw_x qt > #cw_via qt run scoreboard players remove #cw_x qt 1
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 2 if score #cw_z qt < #cw_boutz qt run scoreboard players add #cw_z qt 1
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 2 if score #cw_z qt > #cw_boutz qt run scoreboard players remove #cw_z qt 1
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 3 if score #cw_x qt < #cw_bx qt run scoreboard players add #cw_x qt 1
execute if score #cw_order qt matches 2 if score #cw_leg qt matches 3 if score #cw_x qt > #cw_bx qt run scoreboard players remove #cw_x qt 1

# Seven-leg site-aware detour. Each leg remains one-block sampled by the same
# scanner used for ordinary routes; advancing a waypoint does not skip a cell.
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 0 if score #cw_x qt = #cw_source_exit_x qt run scoreboard players set #cw_leg qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 1 if score #cw_z qt = #cw_az qt run scoreboard players set #cw_leg qt 2
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 2 if score #cw_x qt = #cw_detour_entry_x qt run scoreboard players set #cw_leg qt 3
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 3 if score #cw_z qt = #cw_crossz qt run scoreboard players set #cw_leg qt 4
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 4 if score #cw_x qt = #cw_detour_exit_x qt run scoreboard players set #cw_leg qt 5
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 5 if score #cw_z qt = #cw_endz qt run scoreboard players set #cw_leg qt 6
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 6 if score #cw_x qt = #cw_bx qt run scoreboard players set #cw_leg qt 7
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 7 if score #cw_z qt = #cw_joinz qt run return run function quiet_trace:geography/campaign/walk/ready
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 0 if score #cw_x qt < #cw_source_exit_x qt run scoreboard players add #cw_x qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 0 if score #cw_x qt > #cw_source_exit_x qt run scoreboard players remove #cw_x qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 1 if score #cw_z qt < #cw_az qt run scoreboard players add #cw_z qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 1 if score #cw_z qt > #cw_az qt run scoreboard players remove #cw_z qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 2 if score #cw_x qt < #cw_detour_entry_x qt run scoreboard players add #cw_x qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 2 if score #cw_x qt > #cw_detour_entry_x qt run scoreboard players remove #cw_x qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 3 if score #cw_z qt < #cw_crossz qt run scoreboard players add #cw_z qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 3 if score #cw_z qt > #cw_crossz qt run scoreboard players remove #cw_z qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 4 if score #cw_x qt < #cw_detour_exit_x qt run scoreboard players add #cw_x qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 4 if score #cw_x qt > #cw_detour_exit_x qt run scoreboard players remove #cw_x qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 5 if score #cw_z qt < #cw_endz qt run scoreboard players add #cw_z qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 5 if score #cw_z qt > #cw_endz qt run scoreboard players remove #cw_z qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 6 if score #cw_x qt < #cw_bx qt run scoreboard players add #cw_x qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 6 if score #cw_x qt > #cw_bx qt run scoreboard players remove #cw_x qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 7 if score #cw_z qt < #cw_joinz qt run scoreboard players add #cw_z qt 1
execute if score #cw_order qt matches 4 if score #cw_leg qt matches 7 if score #cw_z qt > #cw_joinz qt run scoreboard players remove #cw_z qt 1
