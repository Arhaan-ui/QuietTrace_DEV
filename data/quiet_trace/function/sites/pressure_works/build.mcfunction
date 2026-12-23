# Pressure Works. The rail datum is the floor. Restore the stair after every excavation.
execute if entity @e[type=minecraft:marker,tag=qt_pressure_works,distance=..2] run return 0
function quiet_trace:sites/pressure_works/vault_shell_0
function quiet_trace:sites/pressure_works/vault_shell_1
function quiet_trace:sites/pressure_works/vault_shell_2
function quiet_trace:sites/pressure_works/vault_shell_3
function quiet_trace:sites/pressure_works/vault_shell_4
function quiet_trace:sites/pressure_works/vault_shell_seams
function quiet_trace:sites/pressure_works/vault
execute positioned ~-11 ~0 ~-10 run function quiet_trace:sites/pressure_works/drum
execute positioned ~-11 ~0 ~10 run function quiet_trace:sites/pressure_works/drum
execute positioned ~11 ~0 ~-10 run function quiet_trace:sites/pressure_works/drum
execute positioned ~11 ~0 ~10 run function quiet_trace:sites/pressure_works/drum
function quiet_trace:sites/pressure_works/bridge
function quiet_trace:sites/pressure_works/quarters
function quiet_trace:sites/pressure_works/descent
function quiet_trace:sites/pressure_works/controls
function quiet_trace:sites/pressure_works/service_gallery
function quiet_trace:sites/pressure_works/valve_room
# Centre on the rail block. Legacy plant markers have no qt_pressure_plant tag.
execute if block ~0 ~2 ~9 minecraft:stone_button if block ~0 ~6 ~-15 minecraft:lime_wool if block ~-48 ~1 ~0 minecraft:rail if block ~48 ~1 ~0 minecraft:rail if block ~25 ~2 ~0 minecraft:iron_bars if block ~0 ~39 ~-33 minecraft:polished_deepslate_stairs align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_pressure_works","qt_pressure_plant"]}
function quiet_trace:exhibit/pressure_works_build
execute as @e[type=minecraft:marker,tag=qt_pressure_works,distance=..2,limit=1] run tag @s add qt_exhibit_pressure_works
execute as @e[type=minecraft:marker,tag=qt_pressure_works,distance=..2,limit=1] run tag @s add qt_exhibit
