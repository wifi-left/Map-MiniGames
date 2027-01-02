# 以球的水平坐标计算到目标球的水平距离平方并写入当前玩家
execute store result score bowl.acc.x temp run data get entity @s Pos[0] 100
execute store result score bowl.acc.z temp run data get entity @s Pos[2] 100
scoreboard players set bowl.acc.tx temp 68000
scoreboard players set bowl.acc.tz temp -18100
execute store result score bowl.acc.tx temp run data get entity @e[type=sulfur_cube,tag=bowl.target,limit=1] Pos[0] 100
execute store result score bowl.acc.tz temp run data get entity @e[type=sulfur_cube,tag=bowl.target,limit=1] Pos[2] 100
scoreboard players operation bowl.acc.dx temp = bowl.acc.x temp
scoreboard players operation bowl.acc.dx temp -= bowl.acc.tx temp
scoreboard players operation bowl.acc.dz temp = bowl.acc.z temp
scoreboard players operation bowl.acc.dz temp -= bowl.acc.tz temp
scoreboard players operation bowl.acc.d temp = bowl.acc.dx temp
scoreboard players operation bowl.acc.d temp *= bowl.acc.dx temp
scoreboard players operation bowl.acc.d2 temp = bowl.acc.dz temp
scoreboard players operation bowl.acc.d2 temp *= bowl.acc.dz temp
scoreboard players operation bowl.acc.d temp += bowl.acc.d2 temp
execute as @a[team=ballgame,tag=bowl.current] run scoreboard players operation @s bowl.dist = bowl.acc.d temp
