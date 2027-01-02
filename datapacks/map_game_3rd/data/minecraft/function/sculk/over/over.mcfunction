##
## 幽匿潜行：整场结算（清理场地、计算完整排名并展示，5 秒后回大厅/派对下一局）
##
execute if score sculk.state state matches 100 run return 0
scoreboard players set sculk.state state 100
schedule clear minecraft:sculk/try_reset
schedule clear minecraft:sculk/over/tp

# 清理场地实体与掉落物（保留玩家成绩计分）
function minecraft:sculk/cleanup/world

# 全员转为旁观并移动到旁观位置
tag @a[team=sculk,scores={sculk.gems=0..}] remove sculk.dead
scoreboard players reset @a[team=sculk,scores={sculk.gems=0..}] sculk.respawn
scoreboard players reset @a[team=sculk,scores={sculk.gems=0..}] sculk.respawn_sec
gamemode spectator @a[team=sculk,scores={sculk.gems=0..}]
execute in minecraft:overworld run tp @a[team=sculk,scores={sculk.gems=0..}] -359 -30 259 0 0

# 统计人数并计算排名（逃离者按逃离顺序在前，未逃离者按携带宝石数降序，同分并列）
scoreboard players set sculk.pcount board 0
execute as @a[team=sculk,scores={sculk.gems=0..}] run scoreboard players add sculk.pcount board 1
function minecraft:sculk/rank/calc

# 小游戏派对积分：按最终名次发放（前 5 名依次 5/4/3/2/1，并列同名次）
execute as @a[team=sculk,tag=play.total,scores={sculk.rank=1,sculk.gems=0..}] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=sculk,tag=play.total,scores={sculk.rank=2,sculk.gems=0..}] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=sculk,tag=play.total,scores={sculk.rank=3,sculk.gems=0..}] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=sculk,tag=play.total,scores={sculk.rank=4,sculk.gems=0..}] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=sculk,tag=play.total,scores={sculk.rank=5,sculk.gems=0..}] run function minecraft:small_games/total/win_score {score:1}
function minecraft:sculk/rank/show_all

title @a[team=sculk] title {text:"游戏结束!",color:"gold",bold:true}
title @a[team=sculk] subtitle {text:"幽匿潜行",color:"aqua"}
tellraw @a[team=sculk] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:sculk/over/tp 5s replace
