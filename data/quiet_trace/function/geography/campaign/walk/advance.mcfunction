execute if score #cw_leg qt matches 0 if score #cw_z qt = #cw_via qt run scoreboard players set #cw_leg qt 1
execute if score #cw_leg qt matches 1 if score #cw_x qt = #cw_bx qt run scoreboard players set #cw_leg qt 2
execute if score #cw_leg qt matches 2 if score #cw_z qt = #cw_endz qt run return run function quiet_trace:geography/campaign/walk/ready
execute if score #cw_leg qt matches 0 if score #cw_z qt < #cw_via qt run scoreboard players add #cw_z qt 1
execute if score #cw_leg qt matches 0 if score #cw_z qt > #cw_via qt run scoreboard players remove #cw_z qt 1
execute if score #cw_leg qt matches 1 if score #cw_x qt < #cw_bx qt run scoreboard players add #cw_x qt 1
execute if score #cw_leg qt matches 1 if score #cw_x qt > #cw_bx qt run scoreboard players remove #cw_x qt 1
execute if score #cw_leg qt matches 2 if score #cw_z qt < #cw_endz qt run scoreboard players add #cw_z qt 1
execute if score #cw_leg qt matches 2 if score #cw_z qt > #cw_endz qt run scoreboard players remove #cw_z qt 1
