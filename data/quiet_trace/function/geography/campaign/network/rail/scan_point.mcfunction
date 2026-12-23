# Nine cross-sections in the builder's existing X/Z three-by-three corridor.
scoreboard players operation #cn_cell_x qt = #cn_rail_x qt
scoreboard players operation #cn_cell_z qt = #cn_rail_z qt
function quiet_trace:geography/campaign/network/rail/scan_column
scoreboard players operation #cn_cell_x qt = #cn_rail_x qt
scoreboard players add #cn_cell_x qt 1
scoreboard players operation #cn_cell_z qt = #cn_rail_z qt
function quiet_trace:geography/campaign/network/rail/scan_column
scoreboard players operation #cn_cell_x qt = #cn_rail_x qt
scoreboard players remove #cn_cell_x qt 1
scoreboard players operation #cn_cell_z qt = #cn_rail_z qt
function quiet_trace:geography/campaign/network/rail/scan_column
scoreboard players operation #cn_cell_x qt = #cn_rail_x qt
scoreboard players operation #cn_cell_z qt = #cn_rail_z qt
scoreboard players add #cn_cell_z qt 1
function quiet_trace:geography/campaign/network/rail/scan_column
scoreboard players operation #cn_cell_x qt = #cn_rail_x qt
scoreboard players operation #cn_cell_z qt = #cn_rail_z qt
scoreboard players remove #cn_cell_z qt 1
function quiet_trace:geography/campaign/network/rail/scan_column
scoreboard players operation #cn_cell_x qt = #cn_rail_x qt
scoreboard players add #cn_cell_x qt 1
scoreboard players operation #cn_cell_z qt = #cn_rail_z qt
scoreboard players add #cn_cell_z qt 1
function quiet_trace:geography/campaign/network/rail/scan_column
scoreboard players operation #cn_cell_x qt = #cn_rail_x qt
scoreboard players add #cn_cell_x qt 1
scoreboard players operation #cn_cell_z qt = #cn_rail_z qt
scoreboard players remove #cn_cell_z qt 1
function quiet_trace:geography/campaign/network/rail/scan_column
scoreboard players operation #cn_cell_x qt = #cn_rail_x qt
scoreboard players remove #cn_cell_x qt 1
scoreboard players operation #cn_cell_z qt = #cn_rail_z qt
scoreboard players add #cn_cell_z qt 1
function quiet_trace:geography/campaign/network/rail/scan_column
scoreboard players operation #cn_cell_x qt = #cn_rail_x qt
scoreboard players remove #cn_cell_x qt 1
scoreboard players operation #cn_cell_z qt = #cn_rail_z qt
scoreboard players remove #cn_cell_z qt 1
function quiet_trace:geography/campaign/network/rail/scan_column
