# The invisible stand anchors a static, unarmoured model. Dimensions follow the 16-pixel skin scale.
data remove entity @s equipment
execute rotated ~ 0 positioned ^0 ^1.5 ^0 run summon minecraft:block_display ~ ~ ~ {Tags:["qt_watcher_part","qt_watcher_part_new"],block_state:"minecraft:black_concrete",transformation:{translation:[-0.25f,0.0f,-0.25f],left_rotation:[0f,0f,0f,1f],scale:[0.5f,0.5f,0.5f],right_rotation:[0f,0f,0f,1f]}}
data modify entity @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] Rotation set from entity @s Rotation
tag @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] remove qt_watcher_part_new
execute rotated ~ 0 positioned ^0 ^0.75 ^0 run summon minecraft:block_display ~ ~ ~ {Tags:["qt_watcher_part","qt_watcher_part_new"],block_state:"minecraft:black_concrete",transformation:{translation:[-0.25f,0.0f,-0.125f],left_rotation:[0f,0f,0f,1f],scale:[0.5f,0.75f,0.25f],right_rotation:[0f,0f,0f,1f]}}
data modify entity @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] Rotation set from entity @s Rotation
tag @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] remove qt_watcher_part_new
execute rotated ~ 0 positioned ^0.375 ^0.75 ^0 run summon minecraft:block_display ~ ~ ~ {Tags:["qt_watcher_part","qt_watcher_part_new"],block_state:"minecraft:black_concrete",transformation:{translation:[-0.125f,0.0f,-0.125f],left_rotation:[0f,0f,0f,1f],scale:[0.25f,0.75f,0.25f],right_rotation:[0f,0f,0f,1f]}}
data modify entity @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] Rotation set from entity @s Rotation
tag @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] remove qt_watcher_part_new
execute rotated ~ 0 positioned ^-0.375 ^0.75 ^0 run summon minecraft:block_display ~ ~ ~ {Tags:["qt_watcher_part","qt_watcher_part_new"],block_state:"minecraft:black_concrete",transformation:{translation:[-0.125f,0.0f,-0.125f],left_rotation:[0f,0f,0f,1f],scale:[0.25f,0.75f,0.25f],right_rotation:[0f,0f,0f,1f]}}
data modify entity @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] Rotation set from entity @s Rotation
tag @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] remove qt_watcher_part_new
execute rotated ~ 0 positioned ^0.125 ^0 ^0 run summon minecraft:block_display ~ ~ ~ {Tags:["qt_watcher_part","qt_watcher_part_new"],block_state:"minecraft:black_concrete",transformation:{translation:[-0.125f,0.0f,-0.125f],left_rotation:[0f,0f,0f,1f],scale:[0.25f,0.75f,0.25f],right_rotation:[0f,0f,0f,1f]}}
data modify entity @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] Rotation set from entity @s Rotation
tag @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] remove qt_watcher_part_new
execute rotated ~ 0 positioned ^-0.125 ^0 ^0 run summon minecraft:block_display ~ ~ ~ {Tags:["qt_watcher_part","qt_watcher_part_new"],block_state:"minecraft:black_concrete",transformation:{translation:[-0.125f,0.0f,-0.125f],left_rotation:[0f,0f,0f,1f],scale:[0.25f,0.75f,0.25f],right_rotation:[0f,0f,0f,1f]}}
data modify entity @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] Rotation set from entity @s Rotation
tag @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] remove qt_watcher_part_new
execute rotated ~ 0 positioned ^0.125 ^1.6875 ^0.253 run summon minecraft:block_display ~ ~ ~ {Tags:["qt_watcher_part","qt_watcher_part_new"],block_state:"minecraft:white_concrete",transformation:{translation:[-0.0625f,0.0f,-0.00625f],left_rotation:[0f,0f,0f,1f],scale:[0.125f,0.0625f,0.0125f],right_rotation:[0f,0f,0f,1f]},brightness:{block:15,sky:15}}
data modify entity @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] Rotation set from entity @s Rotation
tag @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] remove qt_watcher_part_new
execute rotated ~ 0 positioned ^-0.125 ^1.6875 ^0.253 run summon minecraft:block_display ~ ~ ~ {Tags:["qt_watcher_part","qt_watcher_part_new"],block_state:"minecraft:white_concrete",transformation:{translation:[-0.0625f,0.0f,-0.00625f],left_rotation:[0f,0f,0f,1f],scale:[0.125f,0.0625f,0.0125f],right_rotation:[0f,0f,0f,1f]},brightness:{block:15,sky:15}}
data modify entity @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] Rotation set from entity @s Rotation
tag @e[type=minecraft:block_display,tag=qt_watcher_part_new,limit=1,sort=nearest] remove qt_watcher_part_new
