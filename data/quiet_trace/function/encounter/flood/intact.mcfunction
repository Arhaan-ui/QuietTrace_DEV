# Compare each floor, shelf and retaining face with buried dark prismarine.
execute unless block ~0 ~-4 ~-12 minecraft:dark_prismarine run return 0
execute unless blocks ~-16 ~-2 ~-5 ~16 ~-2 ~-12 ~-16 ~-4 ~-12 all run return 0
execute unless blocks ~-16 ~-1 ~-5 ~16 ~0 ~-5 ~-16 ~-4 ~-12 all run return 0
execute unless blocks ~-16 ~-1 ~-12 ~16 ~0 ~-12 ~-16 ~-4 ~-12 all run return 0
execute unless blocks ~-16 ~-1 ~-6 ~-16 ~0 ~-11 ~-16 ~-4 ~-12 all run return 0
execute unless blocks ~16 ~-1 ~-6 ~16 ~0 ~-11 ~-16 ~-4 ~-12 all run return 0
execute unless blocks ~-15 ~-1 ~-11 ~15 ~-1 ~-11 ~-16 ~-4 ~-12 all run return 0
execute unless block ~0 ~-4 ~5 minecraft:dark_prismarine run return 0
execute unless blocks ~-16 ~-2 ~5 ~16 ~-2 ~12 ~-16 ~-4 ~5 all run return 0
execute unless blocks ~-16 ~-1 ~5 ~16 ~0 ~5 ~-16 ~-4 ~5 all run return 0
execute unless blocks ~-16 ~-1 ~12 ~16 ~0 ~12 ~-16 ~-4 ~5 all run return 0
execute unless blocks ~-16 ~-1 ~6 ~-16 ~0 ~11 ~-16 ~-4 ~5 all run return 0
execute unless blocks ~16 ~-1 ~6 ~16 ~0 ~11 ~-16 ~-4 ~5 all run return 0
execute unless blocks ~-15 ~-1 ~11 ~15 ~-1 ~11 ~-16 ~-4 ~5 all run return 0
execute unless block ~-12 ~6 ~-15 minecraft:stone_button run return 0
execute unless block ~12 ~6 ~15 minecraft:stone_button run return 0
execute unless block ~12 ~6 ~-15 minecraft:stone_button run return 0
execute unless block ~-12 ~6 ~15 minecraft:stone_button run return 0
execute unless block ~0 ~6 ~15 minecraft:stone_button run return 0
return 1
