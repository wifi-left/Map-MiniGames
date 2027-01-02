
##
## 方块扫雷：整场结算（归档、排名、展示，5 秒后回大厅/派对下一局）
##
execute if score sweeper.state state matches 100 run return 0

# 若在回合进行中被直接结算（调试/异常），先归档当前回合成绩
execute if score sweeper.state state matches 4 run scoreboard players operation sweeper.cur.time board += sweeper.cur.elapsed board
execute if score sweeper.state state matches 4 as @e[tag=sweeper.currentmark,limit=1] run scoreboard players operation @s sweeper.total = sweeper.cur.total board
execute if score sweeper.state state matches 4 as @e[tag=sweeper.currentmark,limit=1] run scoreboard players operation @s sweeper.time = sweeper.cur.time board

scoreboard players set sweeper.state state 100
schedule clear minecraft:sweeper/over/tp

# 清理当前玩家身份/物品与交互 marker
function minecraft:sweeper/item/clear_all
tag @a[team=sweeper] remove sweeper.current
tag @e[tag=sweeper.currentmark] remove sweeper.currentmark
execute in minecraft:overworld run kill @e[tag=sweeper.op.reveal]
execute in minecraft:overworld run kill @e[tag=sweeper.op.flag]
gamemode spectator @a[team=sweeper,gamemode=adventure]

# 计算并展示排名
function minecraft:sweeper/rank/calc
title @a[team=sweeper] clear
title @a[team=sweeper] title {text:"游戏结束!",color:"gold"}
title @a[team=sweeper] subtitle {text:"方块扫雷",color:"gold"}
function minecraft:sweeper/over/display

# 小游戏派对积分：按最终名次发放（前 5 名依次 5/4/3/2/1，并列同名次）
execute as @a[team=sweeper,scores={sweeper.idx=0..,sweeper.rank=1},tag=play.total] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=sweeper,scores={sweeper.idx=0..,sweeper.rank=2},tag=play.total] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=sweeper,scores={sweeper.idx=0..,sweeper.rank=3},tag=play.total] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=sweeper,scores={sweeper.idx=0..,sweeper.rank=4},tag=play.total] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=sweeper,scores={sweeper.idx=0..,sweeper.rank=5},tag=play.total] run function minecraft:small_games/total/win_score {score:1}
tellraw @a[team=sweeper] ["\u00a7e你将在 \u00a7c5s \u00a7e后返回等候大厅。"]
schedule function minecraft:sweeper/over/tp 5s replace
