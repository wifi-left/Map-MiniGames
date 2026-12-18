
##
## 方块扫雷：在隐藏格插旗（红混凝土）
##
execute unless block ~ ~ ~ pale_oak_log run return 0
setblock ~ ~ ~ red_concrete
tag @s add sweeper.flag
playsound block.wood.place block @a ~ ~ ~ 0.5 0.8
