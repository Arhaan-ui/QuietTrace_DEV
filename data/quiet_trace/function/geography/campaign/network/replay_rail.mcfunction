# Restore the exact rail cells and endpoint checks certified by preflight.
execute unless data storage quiet_trace:campaign network.edgePlan.rail run return run function quiet_trace:geography/campaign/network/blocked
data remove storage quiet_trace:campaign rail_link
data modify storage quiet_trace:campaign rail_link set from storage quiet_trace:campaign network.edgePlan.rail
execute unless data storage quiet_trace:campaign rail_link{status:"surveyed"} run return run function quiet_trace:geography/campaign/network/blocked
scoreboard players set #cr_state qt 0
