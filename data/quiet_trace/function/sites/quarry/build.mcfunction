# Morrow Cut | stage 8. Build from the cavern datum, 40 below the surface.
execute if entity @e[type=minecraft:marker,tag=qt_quarry,distance=..2] run return 0
function quiet_trace:sites/quarry/clearance_0
function quiet_trace:sites/quarry/clearance_1
function quiet_trace:sites/details/quarry
function quiet_trace:sites/details/refine_quarry
function quiet_trace:sites/details/patina_quarry
function quiet_trace:sites/details/relay_hut
function quiet_trace:sites/details/ultra_quarry
function quiet_trace:sites/details/line_zero
function quiet_trace:sites/details/line_zero_finish
function quiet_trace:sites/quarry/descent
execute positioned ~ ~40 ~ run function quiet_trace:sites/quarry/weighhouse
execute positioned ~ ~40 ~ run function quiet_trace:sites/quarry/surface_access

# Publish the aligned site only after both boarding and brake infrastructure exist.
execute if block ~-21 ~-11 ~-2 minecraft:stone_button if block ~18 ~-11 ~-2 minecraft:stone_button if block ~4 ~-12 ~-3 minecraft:ladder if block ~21 ~-12 ~9 minecraft:powered_rail align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_quarry","qt_line_works"]}
execute if entity @e[type=minecraft:marker,tag=qt_quarry,distance=..2,limit=1] positioned ~ ~40 ~ run function quiet_trace:exhibit/quarry_build
execute as @e[type=minecraft:marker,tag=qt_quarry,distance=..2,limit=1] run tag @s add qt_exhibit_quarry
execute as @e[type=minecraft:marker,tag=qt_quarry,distance=..2,limit=1] run tag @s add qt_exhibit
function quiet_trace:sites/quarry/inspection_slit
