# Last Underground Terminus. Origin is the underground rail floor, incoming rail from the west.
# Envelope X -58..58, Y -3..40, Z -23..23. Rail interface X=-48, Z=0, Y=1.
# Central hall has a progressively narrower vault above the platform canopies.
function quiet_trace:sites/last_underground_terminus/foundation_0
function quiet_trace:sites/last_underground_terminus/foundation_1
function quiet_trace:sites/last_underground_terminus/foundation_2
function quiet_trace:sites/last_underground_terminus/foundation_3
fill ~-48 ~ ~-22 ~48 ~ ~22 minecraft:polished_andesite
function quiet_trace:sites/last_underground_terminus/shell_lower_0
function quiet_trace:sites/last_underground_terminus/shell_lower_1
function quiet_trace:sites/last_underground_terminus/shell_lower_2
function quiet_trace:sites/last_underground_terminus/shell_lower_3
function quiet_trace:sites/last_underground_terminus/shell_middle_0
function quiet_trace:sites/last_underground_terminus/shell_middle_1
function quiet_trace:sites/last_underground_terminus/shell_middle_2
function quiet_trace:sites/last_underground_terminus/shell_middle_3
function quiet_trace:sites/last_underground_terminus/shell_upper_0
function quiet_trace:sites/last_underground_terminus/shell_upper_1
function quiet_trace:sites/last_underground_terminus/shell_seams
fill ~-47 ~1 ~-21 ~47 ~1 ~21 minecraft:air
fill ~-47 ~6 ~-17 ~47 ~6 ~17 minecraft:air
fill ~-47 ~12 ~-12 ~47 ~12 ~12 minecraft:air
# Two side platforms. The change in paving gives the main line a clear edge.
fill ~-47 ~ ~-8 ~47 ~ ~-3 minecraft:polished_tuff
fill ~-47 ~ ~3 ~47 ~ ~8 minecraft:polished_tuff
# West portal, east buffer stop and former transfer screen, all on the existing datum.
fill ~-48 ~1 ~-2 ~-47 ~3 ~2 minecraft:air
fill ~-48 ~ ~-3 ~48 ~ ~3 minecraft:polished_deepslate
fill ~-47 ~ ~-3 ~47 ~ ~-3 minecraft:chiseled_tuff
fill ~-47 ~ ~3 ~47 ~ ~3 minecraft:chiseled_tuff
fill ~-48 ~1 ~ ~47 ~1 ~ minecraft:rail[shape=east_west]
setblock ~47 ~1 ~ minecraft:polished_blackstone_bricks
setblock ~47 ~2 ~ minecraft:spruce_fence
fill ~47 ~1 ~-2 ~47 ~3 ~-1 minecraft:stone_bricks
fill ~47 ~1 ~1 ~47 ~3 ~2 minecraft:stone_bricks
fill ~18 ~1 ~-2 ~18 ~3 ~-2 minecraft:iron_bars
fill ~18 ~1 ~2 ~18 ~3 ~2 minecraft:iron_bars
fill ~18 ~1 ~-3 ~18 ~4 ~-3 minecraft:polished_blackstone_bricks
fill ~18 ~1 ~3 ~18 ~4 ~3 minecraft:polished_blackstone_bricks
fill ~18 ~4 ~-3 ~18 ~4 ~3 minecraft:deepslate_tiles
setblock ~-8 ~ ~ minecraft:redstone_block
setblock ~-8 ~1 ~ minecraft:powered_rail[shape=east_west,powered=true]
setblock ~8 ~ ~ minecraft:redstone_block
setblock ~8 ~1 ~ minecraft:powered_rail[shape=east_west,powered=true]
function quiet_trace:sites/last_underground_terminus/trusses
function quiet_trace:sites/last_underground_terminus/rooms
function quiet_trace:sites/last_underground_terminus/circulation
function quiet_trace:sites/last_underground_terminus/controls
execute positioned ~ ~40 ~ run function quiet_trace:sites/last_underground_terminus/surface_transfer
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_last_underground_terminus"]}
