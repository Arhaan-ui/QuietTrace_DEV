# The survey case remains the expedition anchor. The approved camp approach meets it from the north.
# All occupied and adjacent columns passed preflight before any replacement.
execute unless score #opening_fit qt matches 1 run return 0
forceload add ~ ~
function quiet_trace:sites/field_camp/prepare_footprint
summon minecraft:marker ~ ~ ~ {Tags:["qt_origin","qt_first_camp"]}
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:sites/field_camp/build
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:sites/origin/build
