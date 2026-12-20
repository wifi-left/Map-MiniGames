##
## 蓝图筑造：根据 @s 的 blueprint.slot(0..15) 计算建造台坐标并写入 storage blueprint:tmp st
## 可作用于玩家或带 blueprint.slot 的档案 marker；只做计分板/存储运算，不依赖维度
## c = slot % 4, r = slot / 4
## 建造区最小角 (-574-34c, -52, 307+23r)；参考区最小角 (-585-34c, -52, 307+23r)
## 玩家站位中心 (-571-34c, -52, 310+23r)
##
scoreboard players set blueprint.tmp.4 board 4
scoreboard players operation blueprint.tmp.c board = @s blueprint.slot
scoreboard players operation blueprint.tmp.c board %= blueprint.tmp.4 board
scoreboard players operation blueprint.tmp.r board = @s blueprint.slot
scoreboard players operation blueprint.tmp.r board /= blueprint.tmp.4 board

scoreboard players set blueprint.tmp.34 board 34
scoreboard players set blueprint.tmp.23 board 23
scoreboard players operation blueprint.tmp.c34 board = blueprint.tmp.c board
scoreboard players operation blueprint.tmp.c34 board *= blueprint.tmp.34 board
scoreboard players operation blueprint.tmp.r23 board = blueprint.tmp.r board
scoreboard players operation blueprint.tmp.r23 board *= blueprint.tmp.23 board
scoreboard players set blueprint.tmp.neg1 board -1

# 建造区最小角 x = -574 - 34c
scoreboard players set blueprint.tmp.574 board 574
scoreboard players operation blueprint.tmp.bx board = blueprint.tmp.574 board
scoreboard players operation blueprint.tmp.bx board += blueprint.tmp.c34 board
scoreboard players operation blueprint.tmp.bx board *= blueprint.tmp.neg1 board

# 参考区最小角 x = -585 - 34c
scoreboard players set blueprint.tmp.585 board 585
scoreboard players operation blueprint.tmp.rx board = blueprint.tmp.585 board
scoreboard players operation blueprint.tmp.rx board += blueprint.tmp.c34 board
scoreboard players operation blueprint.tmp.rx board *= blueprint.tmp.neg1 board

# z = 307 + 23r（建造区与参考区相同）
scoreboard players set blueprint.tmp.307 board 307
scoreboard players operation blueprint.tmp.bz board = blueprint.tmp.307 board
scoreboard players operation blueprint.tmp.bz board += blueprint.tmp.r23 board

# 最大角 = 最小角 + 6
scoreboard players set blueprint.tmp.6 board 6
scoreboard players operation blueprint.tmp.bx2 board = blueprint.tmp.bx board
scoreboard players operation blueprint.tmp.bx2 board += blueprint.tmp.6 board
scoreboard players operation blueprint.tmp.bz2 board = blueprint.tmp.bz board
scoreboard players operation blueprint.tmp.bz2 board += blueprint.tmp.6 board
scoreboard players operation blueprint.tmp.rx2 board = blueprint.tmp.rx board
scoreboard players operation blueprint.tmp.rx2 board += blueprint.tmp.6 board
scoreboard players operation blueprint.tmp.rz board = blueprint.tmp.bz board
scoreboard players operation blueprint.tmp.rz2 board = blueprint.tmp.bz2 board

# 玩家站位中心 = 建造区最小角 + 3（y = -52）
scoreboard players set blueprint.tmp.3 board 3
scoreboard players operation blueprint.tmp.cx board = blueprint.tmp.bx board
scoreboard players operation blueprint.tmp.cx board += blueprint.tmp.3 board
scoreboard players operation blueprint.tmp.cz board = blueprint.tmp.bz board
scoreboard players operation blueprint.tmp.cz board += blueprint.tmp.3 board

execute store result storage blueprint:tmp st.bx int 1 run scoreboard players get blueprint.tmp.bx board
execute store result storage blueprint:tmp st.bx2 int 1 run scoreboard players get blueprint.tmp.bx2 board
execute store result storage blueprint:tmp st.bz int 1 run scoreboard players get blueprint.tmp.bz board
execute store result storage blueprint:tmp st.bz2 int 1 run scoreboard players get blueprint.tmp.bz2 board
execute store result storage blueprint:tmp st.rx int 1 run scoreboard players get blueprint.tmp.rx board
execute store result storage blueprint:tmp st.rx2 int 1 run scoreboard players get blueprint.tmp.rx2 board
execute store result storage blueprint:tmp st.rz int 1 run scoreboard players get blueprint.tmp.rz board
execute store result storage blueprint:tmp st.rz2 int 1 run scoreboard players get blueprint.tmp.rz2 board
execute store result storage blueprint:tmp st.cx int 1 run scoreboard players get blueprint.tmp.cx board
execute store result storage blueprint:tmp st.cz int 1 run scoreboard players get blueprint.tmp.cz board

# 越界清理范围：站体内走道（距站体外墙内缩 1 格，排除建造区与参考区）
scoreboard players set blueprint.tmp.16 board 16
scoreboard players set blueprint.tmp.12 board 12
scoreboard players set blueprint.tmp.11 board 11
scoreboard players set blueprint.tmp.5 board 5
scoreboard players operation blueprint.tmp.ox board = blueprint.tmp.bx board
scoreboard players operation blueprint.tmp.ox board -= blueprint.tmp.16 board
scoreboard players operation blueprint.tmp.wx board = blueprint.tmp.bx board
scoreboard players operation blueprint.tmp.wx board -= blueprint.tmp.12 board
scoreboard players operation blueprint.tmp.e board = blueprint.tmp.bx2 board
scoreboard players add blueprint.tmp.e board 1
scoreboard players operation blueprint.tmp.ox2 board = blueprint.tmp.bx board
scoreboard players operation blueprint.tmp.ox2 board += blueprint.tmp.11 board
scoreboard players operation blueprint.tmp.oz board = blueprint.tmp.bz board
scoreboard players operation blueprint.tmp.oz board -= blueprint.tmp.5 board
scoreboard players operation blueprint.tmp.n board = blueprint.tmp.bz board
scoreboard players remove blueprint.tmp.n board 1
scoreboard players operation blueprint.tmp.s board = blueprint.tmp.bz2 board
scoreboard players add blueprint.tmp.s board 1
scoreboard players operation blueprint.tmp.oz2 board = blueprint.tmp.bz board
scoreboard players operation blueprint.tmp.oz2 board += blueprint.tmp.11 board
scoreboard players operation blueprint.tmp.gx board = blueprint.tmp.rx board
scoreboard players add blueprint.tmp.gx board 7
scoreboard players operation blueprint.tmp.gw board = blueprint.tmp.bx board
scoreboard players remove blueprint.tmp.gw board 1
execute store result storage blueprint:tmp st.ox int 1 run scoreboard players get blueprint.tmp.ox board
execute store result storage blueprint:tmp st.wx int 1 run scoreboard players get blueprint.tmp.wx board
execute store result storage blueprint:tmp st.e int 1 run scoreboard players get blueprint.tmp.e board
execute store result storage blueprint:tmp st.ox2 int 1 run scoreboard players get blueprint.tmp.ox2 board
execute store result storage blueprint:tmp st.oz int 1 run scoreboard players get blueprint.tmp.oz board
execute store result storage blueprint:tmp st.n int 1 run scoreboard players get blueprint.tmp.n board
execute store result storage blueprint:tmp st.s int 1 run scoreboard players get blueprint.tmp.s board
execute store result storage blueprint:tmp st.oz2 int 1 run scoreboard players get blueprint.tmp.oz2 board
execute store result storage blueprint:tmp st.gx int 1 run scoreboard players get blueprint.tmp.gx board
execute store result storage blueprint:tmp st.gw int 1 run scoreboard players get blueprint.tmp.gw board
