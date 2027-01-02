
##
## 方块扫雷：通用回合结束（归档当前成绩 -> 清理当前玩家 -> 绑定下一位）
## 新回合的雷区重置与生成在 round/start 中进行，过渡阶段保留本回合结束时的棋盘画面。
## 调用前 state 必须为 4；若没有下一位可上场玩家则整场结算。
##
execute unless score sweeper.state state matches 4 run return 0

# 归档累计得分与总用时到当前玩家档案
scoreboard players operation sweeper.cur.time board += sweeper.cur.elapsed board
execute as @e[tag=sweeper.currentmark,limit=1] run scoreboard players operation @s sweeper.total = sweeper.cur.total board
execute as @e[tag=sweeper.currentmark,limit=1] run scoreboard players operation @s sweeper.time = sweeper.cur.time board

# 清理当前玩家物品与身份标签
execute as @a[team=sweeper,tag=sweeper.current] run function minecraft:sweeper/item/clear_self
tag @a[team=sweeper,tag=sweeper.current] remove sweeper.current
tag @e[tag=sweeper.currentmark] remove sweeper.currentmark

# 进入回合间过渡
scoreboard players set sweeper.state state 3
scoreboard players operation sweeper.phase board = sweeper.cfg.transition_ticks board

function minecraft:sweeper/turn/bind_next
execute if score sweeper.turn.ok board matches 0 run return run function minecraft:sweeper/over/over

return run function minecraft:sweeper/turn/show_next
