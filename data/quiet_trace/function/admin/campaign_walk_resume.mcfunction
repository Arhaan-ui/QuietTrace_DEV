execute if score #cr_state qt matches 1..6 run return 0
# Invoke only after inspecting a paused pilot. The next point is rechecked.
execute unless score #cw_state qt matches 6 run return 0
execute unless data storage quiet_trace:campaign walk.point.x run return 0
execute if score #cw_owned qt matches 1 run function quiet_trace:geography/campaign/walk/release with storage quiet_trace:campaign walk.point
scoreboard players set #cw_state qt 4
data modify storage quiet_trace:campaign walk.status set value "building"
