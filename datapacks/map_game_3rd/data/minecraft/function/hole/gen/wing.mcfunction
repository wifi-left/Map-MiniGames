##
## 洞洞墙：随机横向翼展（在主洞某一行的左/右侧扩展 1..2 列，形成 T/L/十字/宽口等）
##
scoreboard players operation hole.gen.span1 board = hole.gen.base.r2 board
scoreboard players operation hole.gen.span1 board -= hole.gen.base.r1 board
scoreboard players add hole.gen.span1 board 1
execute store result score hole.gen.tmp board run random value 0..59
scoreboard players operation hole.gen.tmp board %= hole.gen.span1 board
scoreboard players operation hole.gen.wr board = hole.gen.base.r1 board
scoreboard players operation hole.gen.wr board += hole.gen.tmp board

execute store result score hole.gen.tmp board run random value 0..59
scoreboard players set hole.gen.c3 board 2
scoreboard players operation hole.gen.tmp board %= hole.gen.c3 board
scoreboard players add hole.gen.tmp board 1
scoreboard players operation hole.gen.wlen board = hole.gen.tmp board

execute store result score hole.gen.side board run random value 1..100
# 左翼
execute if score hole.gen.side board matches ..50 run scoreboard players operation hole.gen.c2 board = hole.gen.base.c1 board
execute if score hole.gen.side board matches ..50 run scoreboard players remove hole.gen.c2 board 1
execute if score hole.gen.side board matches ..50 run scoreboard players operation hole.gen.c1 board = hole.gen.c2 board
execute if score hole.gen.side board matches ..50 run scoreboard players operation hole.gen.c1 board -= hole.gen.wlen board
execute if score hole.gen.side board matches ..50 run scoreboard players add hole.gen.c1 board 1
# 右翼
execute if score hole.gen.side board matches 51.. run scoreboard players operation hole.gen.c1 board = hole.gen.base.c2 board
execute if score hole.gen.side board matches 51.. run scoreboard players add hole.gen.c1 board 1
execute if score hole.gen.side board matches 51.. run scoreboard players operation hole.gen.c2 board = hole.gen.c1 board
execute if score hole.gen.side board matches 51.. run scoreboard players operation hole.gen.c2 board += hole.gen.wlen board
execute if score hole.gen.side board matches 51.. run scoreboard players remove hole.gen.c2 board 1
# 夹到中央 7 列 2..8（两侧加宽列恒实心，不生成洞）
execute if score hole.gen.c1 board matches ..1 run scoreboard players set hole.gen.c1 board 2
execute if score hole.gen.c2 board matches 9.. run scoreboard players set hole.gen.c2 board 8
scoreboard players operation hole.gen.r1 board = hole.gen.wr board
scoreboard players operation hole.gen.r2 board = hole.gen.wr board
execute if score hole.gen.c1 board <= hole.gen.c2 board run function minecraft:hole/gen/carve_rect
