# The two gate towers contain accessible service levels.
execute positioned ~-30 ~0 ~17 run function quiet_trace:sites/last_survey_gate/tower_core
execute positioned ~30 ~0 ~17 run function quiet_trace:sites/last_survey_gate/tower_core
# Back the ladder against the outside wall of each tower.
fill ~-34 ~1 ~10 ~-34 ~23 ~10 minecraft:polished_basalt[axis=y]
fill ~-33 ~1 ~10 ~-33 ~22 ~10 minecraft:ladder[facing=east]
fill ~34 ~1 ~10 ~34 ~23 ~10 minecraft:polished_basalt[axis=y]
fill ~33 ~1 ~10 ~33 ~22 ~10 minecraft:ladder[facing=west]
fill ~-26 ~1 ~15 ~-26 ~3 ~16 minecraft:air
fill ~26 ~1 ~15 ~26 ~3 ~16 minecraft:air
fill ~-26 ~0 ~15 ~-26 ~0 ~16 minecraft:polished_deepslate
fill ~26 ~0 ~15 ~26 ~0 ~16 minecraft:polished_deepslate
fill ~-34 ~8 ~19 ~-34 ~10 ~22 minecraft:glass_pane
fill ~34 ~8 ~19 ~34 ~10 ~22 minecraft:glass_pane
fill ~-34 ~20 ~19 ~-34 ~22 ~22 minecraft:glass_pane
fill ~34 ~20 ~19 ~34 ~22 ~22 minecraft:glass_pane
