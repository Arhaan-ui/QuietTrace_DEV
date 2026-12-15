$execute positioned ~$(x) ~ ~$(z) store success score #ap_added qt run forceload add ~ ~
$execute positioned ~$(x) ~ ~$(z) store success score #ap_exists qt run forceload query ~ ~
execute if score #ap_added qt matches 1 run data modify storage quiet_trace:route tickets append from storage quiet_trace:route point
execute if score #ap_exists qt matches 0 run scoreboard players set #ap_failed qt 1
