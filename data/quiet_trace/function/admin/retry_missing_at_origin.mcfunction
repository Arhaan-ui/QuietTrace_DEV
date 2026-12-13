# Retry exactly one earliest missing progressive site per invocation.
scoreboard players set #retry_done qt 0
execute if score #retry_done qt matches 0 unless score #placed_4 qt matches 1.. run function quiet_trace:admin/retry_site_4
execute if score #retry_done qt matches 0 unless score #placed_5 qt matches 1.. run function quiet_trace:admin/retry_site_5
execute if score #retry_done qt matches 0 unless score #placed_6 qt matches 1.. run function quiet_trace:admin/retry_site_6
execute if score #retry_done qt matches 0 unless score #placed_7 qt matches 1.. run function quiet_trace:admin/retry_site_7
execute if score #retry_done qt matches 0 unless score #placed_8 qt matches 1.. run function quiet_trace:admin/retry_site_8
execute if score #retry_done qt matches 0 unless score #placed_9 qt matches 1.. run function quiet_trace:admin/retry_site_9
execute if score #retry_done qt matches 0 unless score #placed_10 qt matches 1.. run function quiet_trace:admin/retry_site_10
execute if score #retry_done qt matches 0 unless score #placed_11 qt matches 1.. run function quiet_trace:admin/retry_site_11
execute if score #retry_done qt matches 0 unless score #placed_12 qt matches 1.. run function quiet_trace:admin/retry_site_12
execute if score #retry_done qt matches 0 unless score #placed_13 qt matches 1.. run function quiet_trace:admin/retry_site_13
execute if score #retry_done qt matches 0 unless score #placed_14 qt matches 1.. run function quiet_trace:admin/retry_site_14
execute if score #retry_done qt matches 0 unless score #placed_15 qt matches 1.. run function quiet_trace:admin/retry_site_15
execute if score #retry_done qt matches 0 unless score #placed_16 qt matches 1.. run function quiet_trace:admin/retry_site_16
execute if score #retry_done qt matches 0 unless score #placed_17 qt matches 1.. run function quiet_trace:admin/retry_site_17
execute if score #retry_done qt matches 0 unless score #placed_18 qt matches 1.. run function quiet_trace:admin/retry_site_18
execute if score #retry_done qt matches 0 unless score #placed_19 qt matches 1.. run function quiet_trace:admin/retry_site_19
execute if score #retry_done qt matches 0 unless score #placed_20 qt matches 1.. run function quiet_trace:admin/retry_site_20
execute if score #retry_done qt matches 0 unless score #placed_21 qt matches 1.. run function quiet_trace:admin/retry_site_21
execute if score #retry_done qt matches 0 unless score #placed_22 qt matches 1.. run function quiet_trace:admin/retry_site_22
execute if score #retry_done qt matches 0 unless score #placed_23 qt matches 1.. run function quiet_trace:admin/retry_site_23
execute if score #retry_done qt matches 0 unless score #placed_24 qt matches 1.. run function quiet_trace:admin/retry_site_24
execute if score #retry_done qt matches 0 unless score #placed_25 qt matches 1.. run function quiet_trace:admin/retry_site_25
execute if score #retry_done qt matches 0 unless score #placed_26 qt matches 1.. run function quiet_trace:admin/retry_site_26
execute if score #retry_done qt matches 0 unless score #placed_27 qt matches 1.. run function quiet_trace:admin/retry_site_27
execute if score #retry_done qt matches 0 unless score #placed_28 qt matches 1.. run function quiet_trace:admin/retry_site_28
execute if score #retry_done qt matches 0 unless score #placed_29 qt matches 1.. run function quiet_trace:admin/retry_site_29
execute if score #retry_done qt matches 0 unless score #placed_30 qt matches 1.. run function quiet_trace:admin/retry_site_30
execute if score #retry_done qt matches 0 unless score #placed_31 qt matches 1.. run function quiet_trace:admin/retry_site_31
function quiet_trace:install/finish
