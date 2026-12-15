# Persist the actual chosen position so guidance also works when its chunk is unloaded.
execute store result storage quiet_trace:geography cabin.x int 1 run data get entity @s Pos[0] 1
execute store result storage quiet_trace:geography cabin.y int 1 run data get entity @s Pos[1] 1
execute store result storage quiet_trace:geography cabin.z int 1 run data get entity @s Pos[2] 1
