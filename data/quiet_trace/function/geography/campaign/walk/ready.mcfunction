scoreboard players operation #cw_delta qt = #cw_prev qt
scoreboard players operation #cw_delta qt -= #cw_by qt
execute unless score #cw_delta qt matches -1..1 run return run function quiet_trace:geography/campaign/walk/fail
data modify storage quiet_trace:campaign walk.status set value "surveyed"
scoreboard players set #cw_state qt 3
