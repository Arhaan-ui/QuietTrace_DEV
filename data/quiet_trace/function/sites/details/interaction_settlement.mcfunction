# THE FALSE WINDOW — a low floor key opens the existing sealed duplicate room behind the well's dark glass.
setblock ~0 ~-10 ~-4 minecraft:polished_deepslate
setblock ~0 ~-9 ~-4 minecraft:stone_button[face=floor,facing=north,powered=false]
# The small chamber already exists beyond the glass; its door remains sealed until the key is pressed.
setblock ~0 ~-9 ~-7 minecraft:barrel[facing=up]
item replace block ~0 ~-9 ~-7 container.13 with minecraft:written_book[written_book_content={title:'Reflection Room Slip',author:'Ada Dyer',generation:0,pages:['The room behind the dark pane is not a store-room. It has the same table and the same four marks, but the work surface is on the opposite side.','I pressed the floor key and the glass went clear. The room was already furnished. There was dust on the table, but no dust on the book.','The copy keeps the shape of a place but not its arrangement. The Records House has older copies of the maps.']}] 1
