# Record only blocks the rail builder will actually replace while extending
# its centreline footing through air/cave_air, within the existing three-block limit.
$execute positioned $(x) $(y) $(z) if block ~ ~-1 ~ minecraft:air run data modify storage quiet_trace:campaign rail_point.support append value -1
$execute positioned $(x) $(y) $(z) if block ~ ~-1 ~ minecraft:cave_air run data modify storage quiet_trace:campaign rail_point.support append value -1
$execute positioned $(x) $(y) $(z) if block ~ ~-2 ~ minecraft:air run data modify storage quiet_trace:campaign rail_point.support append value -2
$execute positioned $(x) $(y) $(z) if block ~ ~-2 ~ minecraft:cave_air run data modify storage quiet_trace:campaign rail_point.support append value -2
$execute positioned $(x) $(y) $(z) if block ~ ~-3 ~ minecraft:air run data modify storage quiet_trace:campaign rail_point.support append value -3
$execute positioned $(x) $(y) $(z) if block ~ ~-3 ~ minecraft:cave_air run data modify storage quiet_trace:campaign rail_point.support append value -3
