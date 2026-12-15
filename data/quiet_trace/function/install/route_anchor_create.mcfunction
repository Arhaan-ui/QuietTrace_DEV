execute unless entity @e[type=minecraft:marker,tag=qt_route_origin,distance=..2,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["qt_route_origin"]}
execute store success score #route_anchor_owned qt run forceload query ~ ~
execute if score #route_anchor_owned qt matches 0 store success score #route_anchor_owned qt run forceload add ~ ~
