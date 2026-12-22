# 计算单个有效玩家球到目标球的水平距离平方，并存到该球自身
execute store result score bowl.sc.x temp run data get entity @s Pos[0] 100
execute store result score bowl.sc.z temp run data get entity @s Pos[2] 100
scoreboard players operation bowl.sc.dx temp = bowl.sc.x temp
scoreboard players operation bowl.sc.dx temp -= bowl.sc.tx temp
scoreboard players operation bowl.sc.dz temp = bowl.sc.z temp
scoreboard players operation bowl.sc.dz temp -= bowl.sc.tz temp
scoreboard players operation bowl.sc.d2 temp = bowl.sc.dx temp
scoreboard players operation bowl.sc.d2 temp *= bowl.sc.dx temp
scoreboard players operation bowl.sc.d3 temp = bowl.sc.dz temp
scoreboard players operation bowl.sc.d3 temp *= bowl.sc.dz temp
scoreboard players operation bowl.sc.d2 temp += bowl.sc.d3 temp
scoreboard players operation @s bowl.dist = bowl.sc.d2 temp
