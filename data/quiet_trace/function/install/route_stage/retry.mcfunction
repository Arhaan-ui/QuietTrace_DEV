# The station already exists. Retry its corridor without rebuilding the site.
scoreboard players operation #prev_z_idx qt = #route_prev_idx qt
scoreboard players operation #candidate_z_idx qt = #route_dest_idx qt
scoreboard players operation #height_delta qt = #route_delta qt
function quiet_trace:install/route_stage/start
scoreboard players set #install_paused qt 0
scoreboard players set #install_pending qt 1
