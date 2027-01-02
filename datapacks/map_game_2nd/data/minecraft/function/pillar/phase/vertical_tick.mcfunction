# 竖直缩圈阶段（phase 4）每 tick 推进，顶界从 38.00 连续平滑下降到 -58.00
scoreboard players remove pillar.vert.remain tick 1
execute if score pillar.vert.remain tick matches ..0 run return run function minecraft:pillar/phase/enter_countdown

# h100 = 3800 - floor((已过 tick / 总 tick) * 9600)
scoreboard players operation tmp.elapsed temp = pillar.vert.total tick
scoreboard players operation tmp.elapsed temp -= pillar.vert.remain tick
scoreboard players set c9600 temp 9600
scoreboard players operation tmp.elapsed temp *= c9600 temp
scoreboard players operation tmp.elapsed temp /= pillar.vert.total tick
scoreboard players set pillar.vert.h100 board 3800
scoreboard players operation pillar.vert.h100 board -= tmp.elapsed temp
