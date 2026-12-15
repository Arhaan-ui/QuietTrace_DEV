# South instrument bench and chart. The red trace starts above the physical spillway.
fill ~-10 ~5 ~16 ~-6 ~5 ~16 minecraft:spruce_planks
fill ~-10 ~6 ~17 ~-6 ~8 ~17 minecraft:calcite
fill ~-10 ~6 ~17 ~-6 ~6 ~17 minecraft:blue_terracotta
fill ~-10 ~7 ~17 ~-8 ~7 ~17 minecraft:red_terracotta
fill ~-7 ~8 ~17 ~-6 ~8 ~17 minecraft:red_terracotta
setblock ~-8 ~6 ~16 minecraft:barrel[facing=up]
item replace block ~-8 ~6 ~16 container.13 with minecraft:written_book[written_book_content={title:"Crest line",author:"E. Vale",generation:0,pages:["Both spillways run into the same drain. Neither can hold water above the blue brick. I struck out the red line and sent Bell a clean sheet.","She sent it back, asking why I had struck out her initials. Under the pencil mark I found the top of an M. I had drawn the line through empty paper.","I have put the sheet away uncorrected. I will make no further changes to the register."]}] 1
setblock ~-10 ~6 ~16 minecraft:lantern
setblock ~-6 ~6 ~16 minecraft:cartography_table
fill ~6 ~5 ~-16 ~10 ~5 ~-16 minecraft:spruce_planks
setblock ~6 ~6 ~-16 minecraft:lantern
setblock ~8 ~6 ~-16 minecraft:barrel[facing=up]
item replace block ~8 ~6 ~-16 container.13 with minecraft:written_book[written_book_content={title:"Valve trials",author:"Mara Bell",generation:0,pages:["Stay on the yellow walk. Two white valves start the test. When the water reaches the blue mark, close the two blue valves. Use the gold key on the south walk once both beds are dry.","I signed the chart after the trial. Vale says he saw my mark before I came up the stairs. I told him to look for the loop in my M.","He knew about the loop. I only started making it today, to tell the sheets apart."]}] 1
setblock ~10 ~6 ~-16 minecraft:water_cauldron[level=1]
# Ground service galleries. The north bench faces a line of sealed dry outlets opposite.
fill ~-15 ~1 ~-18 ~-9 ~1 ~-17 minecraft:spruce_planks
setblock ~-15 ~2 ~-17 minecraft:lantern
setblock ~-13 ~2 ~-17 minecraft:grindstone[face=floor,facing=south]
setblock ~-11 ~2 ~-17 minecraft:smithing_table
setblock ~-9 ~2 ~-17 minecraft:barrel[facing=south]
fill ~6 ~1 ~16 ~6 ~3 ~16 minecraft:waxed_weathered_cut_copper
setblock ~6 ~1 ~15 minecraft:chiseled_copper
setblock ~6 ~2 ~15 minecraft:copper_grate
fill ~10 ~1 ~16 ~10 ~3 ~16 minecraft:waxed_weathered_cut_copper
setblock ~10 ~1 ~15 minecraft:chiseled_copper
setblock ~10 ~2 ~15 minecraft:copper_grate
fill ~14 ~1 ~16 ~14 ~3 ~16 minecraft:waxed_weathered_cut_copper
setblock ~14 ~1 ~15 minecraft:chiseled_copper
setblock ~14 ~2 ~15 minecraft:copper_grate
fill ~-22 ~1 ~14 ~-25 ~2 ~16 minecraft:waxed_weathered_copper
fill ~-23 ~3 ~15 ~-24 ~7 ~15 minecraft:waxed_cut_copper
fill ~-23 ~8 ~15 ~-27 ~8 ~15 minecraft:waxed_weathered_cut_copper
setblock ~-24 ~3 ~14 minecraft:lantern
fill ~22 ~1 ~14 ~25 ~2 ~16 minecraft:waxed_weathered_copper
fill ~23 ~3 ~15 ~24 ~7 ~15 minecraft:waxed_cut_copper
fill ~23 ~8 ~15 ~27 ~8 ~15 minecraft:waxed_weathered_cut_copper
setblock ~24 ~3 ~14 minecraft:lantern
