
##
## 方块扫雷：首次揭开若会直接清空全部安全格，则保留首格未揭开（执行者为首格 marker，位置=格子中心）
## 避免开局第一下就完成整盘/结束游戏；玩家再点一次该格即可完成。
##
setblock ~ ~ ~ pale_oak_log
tag @s remove sweeper.rev
tag @s remove sweeper.zero
tag @s remove sweeper.exp
scoreboard players remove sweeper.revealed board 1
scoreboard players remove sweeper.cur.round board 1
scoreboard players remove sweeper.cur.total board 1
