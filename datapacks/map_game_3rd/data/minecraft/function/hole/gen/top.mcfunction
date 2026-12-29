##
## 洞洞墙：随机顶部凸起（在主洞上方紧邻一行取局部宽度加宽，形成阶梯/倒 T 等）
##
execute store result score hole.gen.tmp board run random value 0..59
scoreboard players operation hole.gen.tmp board %= hole.gen.base.w board
scoreboard players add hole.gen.tmp board 1
scoreboard players operation hole.gen.nw board = hole.gen.tmp board

scoreboard players operation hole.gen.maxc board = hole.gen.base.w board
scoreboard players operation hole.gen.maxc board -= hole.gen.nw board
scoreboard players add hole.gen.maxc board 1
execute store result score hole.gen.tmp board run random value 0..59
scoreboard players operation hole.gen.tmp board %= hole.gen.maxc board
scoreboard players operation hole.gen.c1 board = hole.gen.base.c1 board
scoreboard players operation hole.gen.c1 board += hole.gen.tmp board
scoreboard players operation hole.gen.c2 board = hole.gen.c1 board
scoreboard players operation hole.gen.c2 board += hole.gen.nw board
scoreboard players remove hole.gen.c2 board 1

scoreboard players operation hole.gen.r1 board = hole.gen.base.r2 board
scoreboard players add hole.gen.r1 board 1
scoreboard players operation hole.gen.r2 board = hole.gen.r1 board
function minecraft:hole/gen/carve_rect
