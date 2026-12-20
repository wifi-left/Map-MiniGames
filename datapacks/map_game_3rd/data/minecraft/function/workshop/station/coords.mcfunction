##
## 工坊大师：根据 @s 的 workshop.slot(0..15) 计算玩家站位坐标到 storage workshop:tmp st
## c = slot % 4, r = slot / 4；站位 = (-544-23c, -53, 414+23r)
##
scoreboard players set workshop.tmp.4 board 4
scoreboard players operation workshop.tmp.c board = @s workshop.slot
scoreboard players operation workshop.tmp.c board %= workshop.tmp.4 board
scoreboard players operation workshop.tmp.r board = @s workshop.slot
scoreboard players operation workshop.tmp.r board /= workshop.tmp.4 board

scoreboard players set workshop.tmp.23 board 23
scoreboard players operation workshop.tmp.c23 board = workshop.tmp.c board
scoreboard players operation workshop.tmp.c23 board *= workshop.tmp.23 board
scoreboard players operation workshop.tmp.r23 board = workshop.tmp.r board
scoreboard players operation workshop.tmp.r23 board *= workshop.tmp.23 board
scoreboard players set workshop.tmp.neg1 board -1

scoreboard players set workshop.tmp.544 board 544
scoreboard players operation workshop.tmp.sx board = workshop.tmp.544 board
scoreboard players operation workshop.tmp.sx board += workshop.tmp.c23 board
scoreboard players operation workshop.tmp.sx board *= workshop.tmp.neg1 board

scoreboard players set workshop.tmp.414 board 414
scoreboard players operation workshop.tmp.sz board = workshop.tmp.414 board
scoreboard players operation workshop.tmp.sz board += workshop.tmp.r23 board

execute store result storage workshop:tmp st.sx int 1 run scoreboard players get workshop.tmp.sx board
execute store result storage workshop:tmp st.sz int 1 run scoreboard players get workshop.tmp.sz board
