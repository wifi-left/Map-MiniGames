##
## 采蜜大作战：整场结算（清理场地、计算个人得分排名并展示，5 秒后回大厅/派对下一局）
##
execute if score finder.state state matches 100 run return 0
scoreboard players set finder.state state 100
team modify finder friendlyFire false
schedule clear minecraft:finder/reset
schedule clear minecraft:finder/collect/over/tp

# 清理场地实体、掉落物与交互点（保留玩家已交付分数）
function minecraft:finder/collect/cleanup/world

# 参与者转旁观并移到旁观位置（保留分数用于排名）
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.dead
scoreboard players reset @a[team=finder,scores={finder.score=-2147483648..}] finder.respawn
gamemode spectator @a[team=finder,scores={finder.score=-2147483648..}]
execute in minecraft:overworld run tp @a[team=finder,scores={finder.score=-2147483648..}] 120 -20 545 180 90

# 恢复蜂巢为空巢状态
function minecraft:finder/collect/nodes/reset_all

# 计算并展示排名（同分并列）
function minecraft:finder/collect/rank/calc

# 小游戏派对积分：按最终名次发放（前 5 名依次 5/4/3/2/1，并列同名次）
execute as @a[team=finder,tag=play.total,scores={finder.rank=1}] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=finder,tag=play.total,scores={finder.rank=2}] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=finder,tag=play.total,scores={finder.rank=3}] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=finder,tag=play.total,scores={finder.rank=4}] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=finder,tag=play.total,scores={finder.rank=5}] run function minecraft:small_games/total/win_score {score:1}
function minecraft:finder/collect/rank/show_all

title @a[team=finder] title {"text":"游戏结束!","color":"gold","bold":true}
title @a[team=finder] subtitle {"color":"yellow","text":"采蜜大作战"}
tellraw @a[team=finder] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:finder/collect/over/tp 5s replace
