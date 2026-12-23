# Mirror the exact air-only support placements in walk/place_at. The planner
# stages support cells only where the builder will replace air with deepslate.
data modify storage quiet_trace:campaign network.supportProbe set from storage quiet_trace:campaign network.conflictProbe
data modify storage quiet_trace:campaign network.supportProbe.offset set value -2
$execute unless score #cn_state qt matches 2 positioned $(x) $(footY) $(z) if block ~ ~-2 ~ minecraft:air run function quiet_trace:geography/campaign/network/conflict/stage_walk_support with storage quiet_trace:campaign network.supportProbe
$execute unless score #cn_state qt matches 2 positioned $(x) $(footY) $(z) if block ~ ~-2 ~ #quiet_trace:campaign_clearable if block ~ ~-3 ~ #quiet_trace:campaign_bearing run function quiet_trace:geography/campaign/network/conflict/stage_walk_support with storage quiet_trace:campaign network.supportProbe
data modify storage quiet_trace:campaign network.supportProbe.offset set value -3
$execute unless score #cn_state qt matches 2 positioned $(x) $(footY) $(z) if block ~ ~-3 ~ minecraft:air run function quiet_trace:geography/campaign/network/conflict/stage_walk_support with storage quiet_trace:campaign network.supportProbe
data modify storage quiet_trace:campaign network.supportProbe.offset set value -4
$execute unless score #cn_state qt matches 2 positioned $(x) $(footY) $(z) if block ~ ~-3 ~ minecraft:air if block ~ ~-4 ~ minecraft:air run function quiet_trace:geography/campaign/network/conflict/stage_walk_support with storage quiet_trace:campaign network.supportProbe
