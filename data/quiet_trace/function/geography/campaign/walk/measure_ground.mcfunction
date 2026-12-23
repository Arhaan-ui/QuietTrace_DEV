# Ordinary route points follow the terrain surface; shared site connectors use
# measure_connector so successive links use the same authored elevation.
$execute positioned $(x) 0 $(z) if loaded ~ ~ ~ positioned over motion_blocking_no_leaves summon minecraft:marker run function quiet_trace:geography/campaign/walk/measure
