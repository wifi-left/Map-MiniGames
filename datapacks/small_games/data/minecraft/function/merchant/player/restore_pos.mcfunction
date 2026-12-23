## 商贾传奇：把玩家传送回自己保存的棋盘位置（未记录则回起点）
scoreboard players set park.tmp board 0
execute unless score @s park.x matches -10000000.. run scoreboard players set park.tmp board 1
execute if score park.tmp board matches 1 in lobby run tp @s 5 8 -19 -90 0
execute store result storage minecraft:temp tp_pos.x int 1 run scoreboard players get @s park.x
execute store result storage minecraft:temp tp_pos.y int 1 run scoreboard players get @s park.y
execute store result storage minecraft:temp tp_pos.z int 1 run scoreboard players get @s park.z
execute if score park.tmp board matches 0 in lobby run function utils:tp with storage minecraft:temp tp_pos
