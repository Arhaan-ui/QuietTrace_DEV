# Only descend through a contiguous natural log column; all other terrain
# samples retain the existing heightmap result. The step function is bounded.
scoreboard players set @s qt 0
function quiet_trace:geography/campaign/measure_archive_ground_step
