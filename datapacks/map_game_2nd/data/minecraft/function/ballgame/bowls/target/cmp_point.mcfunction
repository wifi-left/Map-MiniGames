# 计算目标球与当前位置到候选固定点的距离平方
scoreboard players operation bowl.snap.dx temp = bowl.snap.x temp
scoreboard players operation bowl.snap.dx temp -= bowl.snap.ax temp
scoreboard players operation bowl.snap.dz temp = bowl.snap.z temp
scoreboard players operation bowl.snap.dz temp -= bowl.snap.az temp
scoreboard players operation bowl.snap.d temp = bowl.snap.dx temp
scoreboard players operation bowl.snap.d temp *= bowl.snap.dx temp
scoreboard players operation bowl.snap.d2 temp = bowl.snap.dz temp
scoreboard players operation bowl.snap.d2 temp *= bowl.snap.dz temp
scoreboard players operation bowl.snap.d temp += bowl.snap.d2 temp
execute if score bowl.snap.d temp < bowl.snap.best temp run function minecraft:ballgame/bowls/target/take_point
