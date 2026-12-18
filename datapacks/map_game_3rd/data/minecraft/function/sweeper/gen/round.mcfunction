
##
## 方块扫雷：按当前档位重置整盘、建立雷区格子并随机布置地雷
##
# 读取档位配置
execute if score sweeper.level board matches 1 run scoreboard players operation sweeper.size board = sweeper.cfg.l1.size board
execute if score sweeper.level board matches 1 run scoreboard players operation sweeper.mines board = sweeper.cfg.l1.mines board
execute if score sweeper.level board matches 1 run scoreboard players operation sweeper.limit board = sweeper.cfg.l1.limit board
execute if score sweeper.level board matches 2 run scoreboard players operation sweeper.size board = sweeper.cfg.l2.size board
execute if score sweeper.level board matches 2 run scoreboard players operation sweeper.mines board = sweeper.cfg.l2.mines board
execute if score sweeper.level board matches 2 run scoreboard players operation sweeper.limit board = sweeper.cfg.l2.limit board
execute if score sweeper.level board matches 3 run scoreboard players operation sweeper.size board = sweeper.cfg.l3.size board
execute if score sweeper.level board matches 3 run scoreboard players operation sweeper.mines board = sweeper.cfg.l3.mines board
execute if score sweeper.level board matches 3 run scoreboard players operation sweeper.limit board = sweeper.cfg.l3.limit board

# 安全格总数 = size × size - mines
scoreboard players operation sweeper.safe_total board = sweeper.size board
scoreboard players operation sweeper.safe_total board *= sweeper.size board
scoreboard players operation sweeper.safe_total board -= sweeper.mines board

# 清理整盘并召唤本档位的雷区格子
function minecraft:sweeper/board/clear
execute in minecraft:overworld if score sweeper.level board matches 1 run function minecraft:sweeper/board/l1
execute in minecraft:overworld if score sweeper.level board matches 2 run function minecraft:sweeper/board/l2
execute in minecraft:overworld if score sweeper.level board matches 3 run function minecraft:sweeper/board/l3

# 重置本回合状态
scoreboard players set sweeper.first board 1
scoreboard players set sweeper.revealed board 0
scoreboard players set sweeper.cur.round board 0
scoreboard players set sweeper.cur.elapsed board 0

# 随机布雷（每颗雷从尚未是雷的格子中随机取一个，天然不重复）
execute in minecraft:overworld run function minecraft:sweeper/gen/mines
