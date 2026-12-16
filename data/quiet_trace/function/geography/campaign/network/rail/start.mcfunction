execute if data storage quiet_trace:campaign rail_link run return run function quiet_trace:geography/campaign/network/blocked
data modify storage quiet_trace:campaign network.rail_input set value {cut:0}
execute store result storage quiet_trace:campaign network.rail_input.from int 1 run scoreboard players get #cw_from qt
execute store result storage quiet_trace:campaign network.rail_input.to int 1 run scoreboard players get #cw_to qt
function quiet_trace:geography/campaign/rail/plan with storage quiet_trace:campaign network.rail_input
execute unless score #cr_state qt matches 1..6 run return run function quiet_trace:geography/campaign/network/blocked
