##
## 节奏回响：整场结算（清理临时状态、计算排名并展示最终成绩，5 秒后回大厅/派对下一局）
##
execute if score rhythm.state state matches 100 run return 0
scoreboard players set rhythm.state state 100
schedule clear minecraft:rhythm/over/tp

# 清理本轮临时状态、物品与掉落物
tag @a[team=rhythm] remove rhythm.alive
tag @a[team=rhythm] remove rhythm.passed
tag @a[team=rhythm] remove rhythm.ordered
tag @a[team=rhythm] remove rhythm.ranked
tag @a[team=rhythm] remove rhythm.rank.new
function minecraft:rhythm/item/kill_drops
function minecraft:rhythm/item/clear_team
function minecraft:rhythm/item/clear_all

# 同步在线参与者档案（含刚淘汰/通关者；离线/离场者保留此前档案）
execute as @a[team=rhythm,scores={rhythm.idx=0..}] run function minecraft:rhythm/state/entry_snapshot

# 结算排名（对全部档案含离线/离场计算竞争名次）
function minecraft:rhythm/rank/calc

# 展示最终排名前 5 名与每位在线参与者自己的成绩
gamemode spectator @a[team=rhythm,gamemode=adventure]
title @a[team=rhythm] clear
title @a[team=rhythm] title {text:"游戏结束!",color:"gold"}
title @a[team=rhythm] subtitle {text:"节奏回响",color:"gold"}
function minecraft:rhythm/over/display

# 小游戏派对积分：按最终名次发放（前 5 名依次 5/4/3/2/1，并列同名次）
execute as @a[team=rhythm,tag=play.total,scores={rhythm.idx=0..,rhythm.rank=1}] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=rhythm,tag=play.total,scores={rhythm.idx=0..,rhythm.rank=2}] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=rhythm,tag=play.total,scores={rhythm.idx=0..,rhythm.rank=3}] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=rhythm,tag=play.total,scores={rhythm.idx=0..,rhythm.rank=4}] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=rhythm,tag=play.total,scores={rhythm.idx=0..,rhythm.rank=5}] run function minecraft:small_games/total/win_score {score:1}
tellraw @a[team=rhythm] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:rhythm/over/tp 5s replace
