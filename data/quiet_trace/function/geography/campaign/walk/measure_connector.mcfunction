# Probe the exact site-builder connector cell and elevation saved by preflight.
$execute positioned $(x) $(y) $(z) if loaded ~ ~ ~ summon minecraft:marker run function quiet_trace:geography/campaign/walk/measure
