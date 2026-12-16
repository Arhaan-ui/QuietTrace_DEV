# Survey rejections happen before construction, so a new offset is safe to try.
# A built or partially built edge is never routed automatically.
execute unless score #cp_state qt matches 4 run return 0
execute unless score #cn_state qt matches 1 run return 0
execute unless score #cw_state qt matches 0 run return 0
execute unless score #cw_variant qt matches ..39 unless score #cw_variant qt matches 41..49 run return 0
execute unless data storage quiet_trace:campaign walk{status:"rejected"} run return 0
scoreboard players operation #cw_route_next qt = #cw_variant qt
execute if score #cw_route_next qt matches 0 run scoreboard players set #cw_variant qt 41
execute if score #cw_route_next qt matches 41..48 run scoreboard players add #cw_variant qt 1
execute if score #cw_route_next qt matches 49 run scoreboard players set #cw_variant qt 1
execute if score #cw_route_next qt matches 1..39 run scoreboard players add #cw_variant qt 1
data remove storage quiet_trace:campaign walk
data remove storage quiet_trace:campaign walk_input
data modify storage quiet_trace:campaign network.status set value "building"
function quiet_trace:geography/campaign/network/dispatch
