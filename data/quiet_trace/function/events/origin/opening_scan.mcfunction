# Guaranteed opening route cue once the group has settled into survival.
# Retry until an approaching player is within the cue's audible range.
execute in minecraft:overworld as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s if entity @a[gamemode=survival,tag=!qt_opening_heard,distance=..24] run function quiet_trace:events/origin/opening_cue
