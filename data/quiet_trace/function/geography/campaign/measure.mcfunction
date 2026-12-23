# Runs as the temporary heightmap marker, at its position.
# The no-leaves heightmap excludes foliage but still lands on natural tree
# trunks. Normalize every site and route sample to the ground beneath a
# contiguous natural-log column before grade, support, and clearance checks.
function quiet_trace:geography/campaign/measure_archive_ground
execute store result score #cp_h qt run data get entity @s Pos[1] 1
scoreboard players set #cp_route_sample qt 0
execute if data storage quiet_trace:campaign work.samples[0].route run scoreboard players set #cp_route_sample qt 1
execute store result score #cp_portdx qt run data get storage quiet_trace:campaign work.port.dx
execute store result score #cp_portdz qt run data get storage quiet_trace:campaign work.port.dz
execute if score #cp_dx qt = #cp_portdx qt if score #cp_dz qt = #cp_portdz qt store result storage quiet_trace:campaign work.port.surfaceY int 1 run scoreboard players get #cp_h qt
execute if score #cp_dx qt = #cp_portdx qt if score #cp_dz qt = #cp_portdz qt run scoreboard players operation #cp_route_prev qt = #cp_h qt
execute if score #cp_sample qt matches 0 run scoreboard players operation #cp_y qt = #cp_h qt
execute if score #cp_sample qt matches 0 run scoreboard players operation #cp_center_y qt = #cp_h qt
execute if score #cp_sample qt matches 0 run scoreboard players operation #cp_min_h qt = #cp_h qt
execute if score #cp_sample qt matches 0 run scoreboard players operation #cp_max_h qt = #cp_h qt
scoreboard players operation #cp_delta qt = #cp_h qt
scoreboard players operation #cp_delta qt -= #cp_y qt
scoreboard players set #cp_bad qt 0
scoreboard players set #cp_reason qt 0
scoreboard players set #cp_shaft qt 0
scoreboard players set #cp_pier qt 0
execute if score #cp_dx qt matches 0 if score #cp_dz qt matches 0 run scoreboard players set #cp_pier qt 1
execute if score #cp_dx qt matches -48 if score #cp_dz qt matches -32 run scoreboard players set #cp_pier qt 1
execute if score #cp_dx qt matches -48 if score #cp_dz qt matches 32 run scoreboard players set #cp_pier qt 1
execute if score #cp_dx qt matches 48 if score #cp_dz qt matches -32 run scoreboard players set #cp_pier qt 1
execute if score #cp_dx qt matches 48 if score #cp_dz qt matches 32 run scoreboard players set #cp_pier qt 1
execute if score #cp_dx qt matches -10..10 if score #cp_dz qt matches -55..-27 run scoreboard players set #cp_shaft qt 1
execute if score #cp_stage qt matches 27 run scoreboard players set #cp_shaft qt 0
execute if score #cp_stage qt matches 27 if score #cp_dx qt matches 8..47 if score #cp_dz qt matches -22..-14 run scoreboard players set #cp_shaft qt 1
execute if score #cp_stage qt matches 27 if score #cp_dx qt matches 42..50 if score #cp_dz qt matches -13..3 run scoreboard players set #cp_shaft qt 1
execute if data storage quiet_trace:campaign work{mode:"surface"} run function quiet_trace:geography/campaign/measure_surface
execute if data storage quiet_trace:campaign work{mode:"underground"} run function quiet_trace:geography/campaign/measure_underground
# Preserve the first failing sampled column in this candidate for actionable
# diagnostics. The marker is still at the exact world-space heightmap sample.
execute if score #cp_bad qt matches 1 unless data storage quiet_trace:campaign work.firstFailure run data modify storage quiet_trace:campaign work.firstFailure set value {}
execute if score #cp_bad qt matches 1 unless data storage quiet_trace:campaign work.firstFailure.x store result storage quiet_trace:campaign work.firstFailure.x int 1 run data get entity @s Pos[0] 1
execute if score #cp_bad qt matches 1 unless data storage quiet_trace:campaign work.firstFailure.y store result storage quiet_trace:campaign work.firstFailure.y int 1 run data get entity @s Pos[1] 1
execute if score #cp_bad qt matches 1 unless data storage quiet_trace:campaign work.firstFailure.z store result storage quiet_trace:campaign work.firstFailure.z int 1 run data get entity @s Pos[2] 1
execute if score #cp_bad qt matches 1 unless data storage quiet_trace:campaign work.firstFailure.reason store result storage quiet_trace:campaign work.firstFailure.reason int 1 run scoreboard players get #cp_reason qt
execute if score #cp_bad qt matches 1 unless data storage quiet_trace:campaign work.firstFailure.stage store result storage quiet_trace:campaign work.firstFailure.stage int 1 run scoreboard players get #cp_stage qt
execute if score #cp_bad qt matches 1 unless data storage quiet_trace:campaign work.firstFailure.sample store result storage quiet_trace:campaign work.firstFailure.sample int 1 run scoreboard players get #cp_sample qt
scoreboard players set #cp_measured qt 1
kill @s
