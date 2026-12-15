# The floors are fixed. Leave anyone aboard free to walk to the stairs or red pad.
scoreboard players set #lift_phase qt 0
scoreboard players set #lift_dirty qt 0
scoreboard players set #lift_hold qt 0
scoreboard players set #lift_away qt 0
execute if block ~18 ~3 ~-13 minecraft:waxed_exposed_copper_bulb run setblock ~18 ~3 ~-13 minecraft:waxed_exposed_copper_bulb[lit=true,powered=false]
execute if block ~18 ~11 ~-13 minecraft:waxed_exposed_copper_bulb run setblock ~18 ~11 ~-13 minecraft:waxed_exposed_copper_bulb[lit=false,powered=false]
execute if block ~18 ~19 ~-13 minecraft:waxed_exposed_copper_bulb run setblock ~18 ~19 ~-13 minecraft:waxed_exposed_copper_bulb[lit=false,powered=false]
