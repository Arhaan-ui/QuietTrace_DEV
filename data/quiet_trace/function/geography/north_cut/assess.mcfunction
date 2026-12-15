execute if score #nc_bad qt matches 1 run data modify storage quiet_trace:north_cut candidate.status set value "unsuitable_ground"
execute if score #nc_bad qt matches 1 run return run function quiet_trace:geography/north_cut/reject
scoreboard players operation #nc_grade qt = #nc_ceil qt
scoreboard players operation #nc_grade qt -= #nc_floor qt
execute unless score #nc_grade qt matches 0..12 run data modify storage quiet_trace:north_cut candidate.status set value "too_steep"
execute unless score #nc_grade qt matches 0..12 run return run function quiet_trace:geography/north_cut/reject
execute unless score #nc_ceil qt matches -59..309 run data modify storage quiet_trace:north_cut candidate.status set value "height_limit"
execute unless score #nc_ceil qt matches -59..309 run return run function quiet_trace:geography/north_cut/reject
scoreboard players operation #nc_target qt = #nc_ceil qt
scoreboard players operation #nc_target qt += #nc_floor qt
scoreboard players set #nc_two qt 2
scoreboard players operation #nc_target qt /= #nc_two qt
execute unless score #nc_target qt matches -40..304 run data modify storage quiet_trace:north_cut candidate.status set value "height_limit"
execute unless score #nc_target qt matches -40..304 run return run function quiet_trace:geography/north_cut/reject
execute store result storage quiet_trace:north_cut candidate.y int 1 run scoreboard players get #nc_target qt
function quiet_trace:geography/north_cut/bearing with storage quiet_trace:north_cut candidate
execute if score #nc_bad qt matches 1 run data modify storage quiet_trace:north_cut candidate.status set value "unsupported"
execute if score #nc_bad qt matches 1 run return run function quiet_trace:geography/north_cut/reject
function quiet_trace:geography/north_cut/portals with storage quiet_trace:north_cut candidate
