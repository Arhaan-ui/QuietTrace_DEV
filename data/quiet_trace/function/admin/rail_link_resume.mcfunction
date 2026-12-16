# Explicit recovery after inspecting and backing up the partial link.
execute unless score #cr_state qt matches 6 run return 0
execute unless score #cp_state qt matches 4 run return 0
execute if score #cw_state qt matches 1..6 run return 0
function quiet_trace:geography/campaign/rail/check_build
execute unless score #cr_ok qt matches 1 run return 0
scoreboard players set #cr_resume qt 1
data modify storage quiet_trace:campaign rail_link.status set value "building"
scoreboard players set #cr_state qt 4
