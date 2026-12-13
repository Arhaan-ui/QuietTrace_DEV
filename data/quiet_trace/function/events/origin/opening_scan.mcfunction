# Guaranteed opening route cue once the group has settled into survival.
# Sound is emitted ahead of the survey origin along the first trail toward the distant cabin.
execute in minecraft:overworld as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s if entity @a[gamemode=survival,tag=!qt_opening_heard,distance=..48] run function quiet_trace:events/origin/opening_cue
