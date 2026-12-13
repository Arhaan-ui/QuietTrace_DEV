summon minecraft:marker ~ ~ ~ {Tags:["qt_field_source"]}
execute store result score @e[type=minecraft:marker,tag=qt_field_source,sort=nearest,limit=1] qt_echo run random value 45..110
