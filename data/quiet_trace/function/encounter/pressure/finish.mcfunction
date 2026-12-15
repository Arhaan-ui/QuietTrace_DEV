# Clear only the plant grille. The rail below it has remained intact.
fill ~25 ~2 ~-2 ~25 ~3 ~2 minecraft:air replace minecraft:iron_bars
fill ~-4 ~9 ~-17 ~-4 ~9 ~-17 minecraft:verdant_froglight replace minecraft:shroomlight
fill ~4 ~9 ~-17 ~4 ~9 ~-17 minecraft:verdant_froglight replace minecraft:shroomlight
scoreboard players set @s qt_echo 0
scoreboard players set @s qt 0
function quiet_trace:story/visit/pressure_works
tellraw @a[gamemode=survival,distance=..32] {text:"The rail stops shaking. Behind the empty case the pen still moves. The east gate opens to the Copy Vault.",color:"gray"}
