# Stage 25. The stair crosses above the line and lands on the recorder gallery.
execute if entity @e[type=minecraft:marker,tag=qt_flood_gauge_hall,distance=..2] run return 0
function quiet_trace:sites/flood_gauge_hall/vault_foundation_0
function quiet_trace:sites/flood_gauge_hall/vault_foundation_1
function quiet_trace:sites/flood_gauge_hall/vault_shell_0
function quiet_trace:sites/flood_gauge_hall/vault_shell_1
function quiet_trace:sites/flood_gauge_hall/vault_shell_2
function quiet_trace:sites/flood_gauge_hall/vault_shell_3
function quiet_trace:sites/flood_gauge_hall/vault_shell_4
function quiet_trace:sites/flood_gauge_hall/vault_shell_seams_0
function quiet_trace:sites/flood_gauge_hall/vault_shell_seams_1
function quiet_trace:sites/flood_gauge_hall/vault
function quiet_trace:sites/flood_gauge_hall/rail
function quiet_trace:sites/flood_gauge_hall/flumes
function quiet_trace:sites/flood_gauge_hall/gallery
function quiet_trace:sites/flood_gauge_hall/descent
function quiet_trace:sites/flood_gauge_hall/instruments
function quiet_trace:sites/flood_gauge_hall/office
function quiet_trace:sites/flood_gauge_hall/inspection_bay
function quiet_trace:sites/flood_gauge_hall/sample_room

# Reject a partial build before publishing the marker. The installer owns all chunk tickets.
execute unless function quiet_trace:encounter/flood/intact run return 0
execute unless block ~-48 ~1 ~0 minecraft:rail unless block ~-48 ~1 ~0 minecraft:powered_rail run return 0
execute unless block ~48 ~1 ~0 minecraft:rail unless block ~48 ~1 ~0 minecraft:powered_rail run return 0
execute unless block ~0 ~39 ~-33 minecraft:polished_deepslate_stairs run return 0
execute align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_flood_gauge_hall","qt_flood_works"]}
execute if entity @e[type=minecraft:marker,tag=qt_flood_gauge_hall,distance=..2,limit=1] run function quiet_trace:exhibit/flood_gauge_hall_build
execute as @e[type=minecraft:marker,tag=qt_flood_gauge_hall,distance=..2,limit=1] run tag @s add qt_exhibit_flood_gauge_hall
execute as @e[type=minecraft:marker,tag=qt_flood_gauge_hall,distance=..2,limit=1] run tag @s add qt_exhibit
