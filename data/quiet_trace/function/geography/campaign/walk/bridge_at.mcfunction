# Only water is replaced below the deck. Dry centre points retain the trail surface.
execute if block ~ ~-1 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/bridge_water
execute if block ~ ~ ~ #quiet_trace:campaign_ground run setblock ~ ~ ~ minecraft:air
execute if block ~ ~-2 ~ minecraft:air run setblock ~ ~-2 ~ minecraft:cobbled_deepslate
setblock ~ ~-1 ~ minecraft:gravel
