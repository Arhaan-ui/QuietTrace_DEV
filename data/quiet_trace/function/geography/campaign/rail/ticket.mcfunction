$execute positioned $(x) 0 $(z) store success score #cr_forced qt run forceload query ~ ~
$execute positioned $(x) 0 $(z) if score #cr_forced qt matches 0 store success score #cr_owned qt run forceload add ~ ~
execute if score #cr_forced qt matches 0 if score #cr_owned qt matches 0 run return run function quiet_trace:geography/campaign/rail/fail
