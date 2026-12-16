execute unless data storage quiet_trace:campaign rail_input.checks[0] run return 0
data modify storage quiet_trace:campaign rail_input.box set from storage quiet_trace:campaign rail_input.checks[0]
function quiet_trace:geography/campaign/rail/check_box
data remove storage quiet_trace:campaign rail_input.checks[0]
execute if score #cr_hit qt matches 0 run function quiet_trace:geography/campaign/rail/check_reserves
