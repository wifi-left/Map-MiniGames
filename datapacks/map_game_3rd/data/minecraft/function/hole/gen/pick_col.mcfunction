##
## 洞洞墙：按当前 hole.gen.base.w 在中央 7 列（列2..8，平台宽度内）随机选合法左列 hole.gen.base.c1（2..9-w）并写 c2；两侧加宽列1/9恒实心
##
scoreboard players set hole.gen.c8 board 8
scoreboard players operation hole.gen.maxc board = hole.gen.c8 board
scoreboard players operation hole.gen.maxc board -= hole.gen.base.w board
execute store result score hole.gen.tmp board run random value 0..59
scoreboard players operation hole.gen.tmp board %= hole.gen.maxc board
scoreboard players operation hole.gen.base.c1 board = hole.gen.tmp board
scoreboard players add hole.gen.base.c1 board 2
scoreboard players operation hole.gen.base.c2 board = hole.gen.base.c1 board
scoreboard players operation hole.gen.base.c2 board += hole.gen.base.w board
scoreboard players remove hole.gen.base.c2 board 1
