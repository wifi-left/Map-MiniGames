
##
## 方块扫雷：计算执行者格子的周围雷数（位置=格子中心）
##
scoreboard players set @s sweeper.adj 0
execute store result score @s sweeper.adj run execute if entity @e[tag=sweeper.cell,tag=sweeper.mine,distance=..1.5]
