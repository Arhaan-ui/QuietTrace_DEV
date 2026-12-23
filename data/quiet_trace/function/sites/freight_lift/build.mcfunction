# Freight Lift, stage 21. Rail datum is forty blocks below the surface.
execute if entity @e[type=minecraft:marker,tag=qt_freight_lift,distance=..2] run return 0
function quiet_trace:sites/freight_lift/hall_shell_0
function quiet_trace:sites/freight_lift/hall_shell_1
function quiet_trace:sites/freight_lift/hall_shell_2
function quiet_trace:sites/freight_lift/hall_shell_3
function quiet_trace:sites/freight_lift/hall_shell_seams_0
function quiet_trace:sites/freight_lift/hall_shell_seams_1
function quiet_trace:sites/freight_lift/hall
function quiet_trace:sites/freight_lift/winding_house
function quiet_trace:sites/freight_lift/approach
function quiet_trace:sites/freight_lift/dispatch_gallery
function quiet_trace:sites/freight_lift/service_room

# Publish after checking both brakes, cage controls, service landing and portal rails.
execute if block ~13 ~2 ~-6 minecraft:lever if block ~13 ~18 ~-6 minecraft:lever if block ~18 ~2 ~-12 minecraft:stone_button if block ~18 ~18 ~-12 minecraft:stone_button if block ~16 ~8 ~-9 minecraft:waxed_oxidized_cut_copper if block ~12 ~16 ~-12 minecraft:red_concrete if block ~-48 ~1 ~ minecraft:rail if block ~48 ~1 ~ minecraft:rail align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_freight_lift","qt_lift_works"]}
function quiet_trace:exhibit/freight_lift_build
execute as @e[type=minecraft:marker,tag=qt_freight_lift,distance=..2,limit=1] run tag @s add qt_exhibit_freight_lift
execute as @e[type=minecraft:marker,tag=qt_freight_lift,distance=..2,limit=1] run tag @s add qt_exhibit
