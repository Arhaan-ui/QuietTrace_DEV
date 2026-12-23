data modify storage quiet_trace:campaign work.result.branchPort set value {}
scoreboard players operation #cp_portx qt = #cp_x qt
scoreboard players add #cp_portx qt 99
scoreboard players operation #cp_portz qt = #cp_z qt
scoreboard players remove #cp_portz qt 32
scoreboard players operation #cp_porty qt = #cp_y qt
scoreboard players remove #cp_porty qt 1
execute store result storage quiet_trace:campaign work.result.branchPort.x int 1 run scoreboard players get #cp_portx qt
execute store result storage quiet_trace:campaign work.result.branchPort.y int 1 run scoreboard players get #cp_porty qt
execute store result storage quiet_trace:campaign work.result.branchPort.z int 1 run scoreboard players get #cp_portz qt
data modify storage quiet_trace:campaign work.result.branchPort.face set value "north"
