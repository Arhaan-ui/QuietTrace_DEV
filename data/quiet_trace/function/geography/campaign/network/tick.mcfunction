execute if score #cn_state qt matches 3 if score #cp_install qt matches 1 run return run function quiet_trace:install/native/finish
execute unless score #cn_state qt matches 1 run return 0
execute if score #cn_mode qt matches 1 run return run function quiet_trace:geography/campaign/network/rail/tick
execute if data storage quiet_trace:campaign walk{status:"rejected"} run return run function quiet_trace:geography/campaign/network/blocked
execute if data storage quiet_trace:campaign walk{status:"partial_requires_inspection"} run return run function quiet_trace:geography/campaign/network/blocked
execute if score #cn_preflight qt matches 1 if score #cw_state qt matches 3 if data storage quiet_trace:campaign walk{status:"surveyed"} run return run function quiet_trace:geography/campaign/network/preflight_walk
execute if score #cn_preflight qt matches 0 if score #cw_state qt matches 3 if data storage quiet_trace:campaign walk{status:"surveyed"} run return run function quiet_trace:admin/campaign_walk_build
execute if score #cw_state qt matches 1..2 if data storage quiet_trace:campaign walk run return 0
execute if score #cw_state qt matches 4..6 if data storage quiet_trace:campaign walk run return 0
execute if score #cw_state qt matches 0 if data storage quiet_trace:campaign walk{status:"built"} run function quiet_trace:admin/campaign_walk_save
execute if score #cw_state qt matches 0 unless data storage quiet_trace:campaign walk run return run function quiet_trace:geography/campaign/network/advance
