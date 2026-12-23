# Opening camp — GenMC revision 8, with field-room interior, verified mounts and entry stair.
# Build uses survey-case-local coordinates. The terrain profile is prepared separately.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_field_camp"]}
function quiet_trace:sites/field_camp/approved_geometry
# Original inventory book retained in the west tent supply barrel.
item replace block ~-12 ~0 ~-28 container.13 with minecraft:written_book[written_book_content={title:'Camp Inventory',author:'Mara Bell',generation:0,pages:['Four bedrolls. Four cups. Four names on the board. The fifth place is not a bedroll, and nobody is to write a name there.','The first recording case is beside the shelter. The line begins at the camp, but the first proper building is not above ground. Look for the tall stone signal pillars along the east-southeast bearing. The compass line is skewed; follow the markers, not due east.']}] 1
