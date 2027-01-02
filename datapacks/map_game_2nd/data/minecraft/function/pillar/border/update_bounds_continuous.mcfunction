# 水平阶段按时间连续计算逻辑边界（所有坐标×100）
# 初始宽 79 格 → 结束 7 格，中心固定 (-95.5, 613.5)
scoreboard players set c2 temp 2
scoreboard players set c7200 temp 7200
scoreboard players operation tmp.el temp = pillar.horiz.total tick
scoreboard players operation tmp.el temp -= pillar.horiz.remain tick
execute if score tmp.el temp matches ..0 run scoreboard players set tmp.el temp 0
scoreboard players operation tmp.el temp *= c7200 temp
scoreboard players operation tmp.el temp /= pillar.horiz.total tick
scoreboard players set pillar.border.width board 7900
scoreboard players operation pillar.border.width board -= tmp.el temp
scoreboard players operation tmp.half temp = pillar.border.width board
scoreboard players operation tmp.half temp /= c2 temp

# 四边界平面（×100）
scoreboard players set pillar.border.l board -9550
scoreboard players operation pillar.border.l board -= tmp.half temp
scoreboard players set pillar.border.r board -9550
scoreboard players operation pillar.border.r board += tmp.half temp
scoreboard players set pillar.border.zn board 61350
scoreboard players operation pillar.border.zn board -= tmp.half temp
scoreboard players set pillar.border.zf board 61350
scoreboard players operation pillar.border.zf board += tmp.half temp

# TNT 雨分散半径 = 半宽（格）
execute store result storage minecraft:temp pillar_event.radius double 0.005 run scoreboard players get pillar.border.width board
