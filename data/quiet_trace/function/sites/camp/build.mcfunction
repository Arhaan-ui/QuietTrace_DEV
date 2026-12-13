# SITE 08 - THE UPPER SURVEY CAMP
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_camp"]}
fill ~-10 ~-1 ~-9 ~10 ~-1 ~9 minecraft:coarse_dirt
fill ~4 ~0 ~-5 ~9 ~0 ~1 minecraft:spruce_planks
fill ~7 ~1 ~-3 ~7 ~12 ~-3 minecraft:stripped_spruce_log
fill ~-8 ~0 ~-7 ~8 ~0 ~7 minecraft:spruce_planks
fill ~-7 ~1 ~-6 ~1 ~3 ~6 minecraft:spruce_planks hollow
# Clear the hollow shell bottom inside the tent; keep the ground-level plank floor.
fill ~-6 ~1 ~-5 ~0 ~1 ~5 minecraft:air
fill ~-8 ~4 ~-7 ~2 ~4 ~7 minecraft:dark_oak_planks
fill ~-7 ~1 ~-6 ~1 ~1 ~6 minecraft:gray_carpet
setblock ~-5 ~1 ~-2 minecraft:crafting_table
setblock ~-2 ~1 ~3 minecraft:lantern[hanging=false]
fill ~5 ~1 ~-4 ~5 ~12 ~-4 minecraft:stripped_spruce_log
fill ~8 ~1 ~-4 ~8 ~12 ~-4 minecraft:stripped_spruce_log
fill ~5 ~1 ~-1 ~5 ~12 ~-1 minecraft:stripped_spruce_log
fill ~8 ~1 ~-1 ~8 ~12 ~-1 minecraft:stripped_spruce_log
fill ~4 ~6 ~-5 ~9 ~6 ~0 minecraft:spruce_planks
setblock ~5 ~6 ~-4 minecraft:stripped_spruce_log[axis=y]
setblock ~8 ~6 ~-4 minecraft:stripped_spruce_log[axis=y]
setblock ~5 ~6 ~-1 minecraft:stripped_spruce_log[axis=y]
setblock ~8 ~6 ~-1 minecraft:stripped_spruce_log[axis=y]
setblock ~7 ~6 ~-3 minecraft:stripped_spruce_log[axis=y]
fill ~4 ~7 ~-5 ~9 ~7 ~-5 minecraft:spruce_fence
fill ~4 ~7 ~0 ~9 ~7 ~0 minecraft:spruce_fence
fill ~4 ~7 ~-4 ~4 ~7 ~-1 minecraft:spruce_fence
fill ~9 ~7 ~-4 ~9 ~7 ~-1 minecraft:spruce_fence
fill ~4 ~12 ~-5 ~9 ~12 ~0 minecraft:spruce_planks
setblock ~5 ~12 ~-4 minecraft:stripped_spruce_log[axis=y]
setblock ~8 ~12 ~-4 minecraft:stripped_spruce_log[axis=y]
setblock ~5 ~12 ~-1 minecraft:stripped_spruce_log[axis=y]
setblock ~8 ~12 ~-1 minecraft:stripped_spruce_log[axis=y]
setblock ~7 ~12 ~-3 minecraft:stripped_spruce_log[axis=y]
fill ~5 ~13 ~-4 ~8 ~13 ~-1 minecraft:dark_oak_planks
setblock ~6 ~13 ~-3 minecraft:polished_deepslate
setblock ~6 ~13 ~-3 minecraft:polished_deepslate
setblock ~6 ~1 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~2 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~3 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~4 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~5 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~6 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~7 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~8 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~9 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~10 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~11 ~-3 minecraft:ladder[facing=west]
setblock ~6 ~12 ~-3 minecraft:ladder[facing=west]
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/camp
function quiet_trace:sites/details/refine_camp
function quiet_trace:sites/details/patina_camp
function quiet_trace:sites/details/extra_camp
setblock ~-3 ~1 ~-6 minecraft:barrel[facing=north]
function quiet_trace:sites/details/ultra_camp
function quiet_trace:sites/details/interaction_camp
# Signal mast is anchored on the target block; the adjacent maintenance hatch remains clear.
setblock ~7 ~14 ~-3 minecraft:lightning_rod[facing=up,waterlogged=false]
item replace block ~-3 ~1 ~-6 container.13 with minecraft:written_book[written_book_content={title:'The Survey Grid',author:'Ada Dyer',generation:0,pages:['Both copies mark the same first ten survey sites. One shows a pond in an empty square. The other shows bare ground there. The square moves between copies, but the first ten marks do not.','From the platform, I saw four people make four shadows. Then a fifth shadow appeared beside them. It began before the lantern was lit.','Records House lies east and south from this camp. A book there copies both map versions. Read the differences carefully: the empty square changes, but the places do not. Raise the two matching levers beside the upper map deck together; they release the paired shutters.']}] 1
setblock ~8 ~1 ~0 minecraft:barrel[facing=up]
item replace block ~8 ~1 ~0 container.13 with minecraft:written_book[written_book_content={title:'High Platform Notes',author:'Ilyan Rook',generation:0,pages:['I heard steps circle the platform and stop at the ladder. The ladder was empty. The steps continued for three more steps, then stopped at the same place each time.','The fifth shadow stood where the steps stopped. It did not move when I moved. I think the signal follows the map, not a person.','I saw the shape again at the edge of the ridge. It stood like a person, but it did not walk. I took a few steps towards it and found empty ground. The next recording has one quiet footstep after the four of us stop.']}] 1

# Professionally finished architectural detailing.
