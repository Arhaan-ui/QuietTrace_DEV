$execute positioned ~$(x) ~ ~$(z) store success score #route_added qt run forceload add ~ ~
$execute positioned ~$(x) ~ ~$(z) store success score #route_exists qt run forceload query ~ ~
execute if score #route_added qt matches 1 run data modify storage quiet_trace:route tickets append from storage quiet_trace:route point
execute if score #route_exists qt matches 0 run scoreboard players set #route_failed qt 1
