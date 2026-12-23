execute if data storage quiet_trace:campaign rail_link{status:"rejected"} run return run function quiet_trace:geography/campaign/network/blocked
execute if data storage quiet_trace:campaign rail_link{status:"partial_requires_inspection"} run return run function quiet_trace:geography/campaign/network/blocked
execute if data storage quiet_trace:campaign rail_link{status:"surveyed"} if score #cn_preflight qt matches 1 run return run function quiet_trace:geography/campaign/network/preflight_rail
execute if data storage quiet_trace:campaign rail_link{status:"surveyed"} if score #cr_state qt matches 0 run function quiet_trace:admin/rail_link_build
execute if data storage quiet_trace:campaign rail_link{status:"surveyed"} if score #cr_state qt matches 0 run return run function quiet_trace:geography/campaign/network/blocked
execute if score #cr_state qt matches 1..6 run return 0
execute if data storage quiet_trace:campaign rail_link{status:"built"} run function quiet_trace:admin/rail_link_save
execute if data storage quiet_trace:campaign rail_link run return 0
function quiet_trace:geography/campaign/network/advance
