##
## 蓝图筑造：整场最终结算（清场、归档、排名展示，5 秒后返回大厅/派对下一局）
##
execute if score blueprint.state state matches 100 run return 0
scoreboard players set blueprint.state state 100
schedule clear minecraft:blueprint/over/tp

# 若强制结算时仍有波次玩家：归档并清物品
execute as @a[team=blueprint,scores={blueprint.slot=0..15}] run function blueprint/over/archive_wave

# 所有档案标记为不在场（含此前已离场/掉线的档案）
execute in minecraft:overworld as @e[tag=blueprint.archive] run scoreboard players set @s blueprint.active 0

# 同时清空全部 16 个建造台的建筑区与参考区
function blueprint/station/clear_all
function blueprint/item/kill_drops
function blueprint/item/clear_all

# 同步在线已上场玩家档案（离线/离场档案保留此前成绩）
execute as @a[team=blueprint,scores={blueprint.idx=1..}] run function blueprint/archive/sync_self

# 所有在场玩家转为旁观并移动到旁观矩阵中心
scoreboard players reset @a[team=blueprint] blueprint.slot
scoreboard players reset @a[team=blueprint] blueprint.sample
scoreboard players reset @a[team=blueprint] blueprint.q
gamemode spectator @a[team=blueprint,gamemode=adventure]
execute in minecraft:overworld run tp @a[team=blueprint] -627.5 -30 344.5 0 45

# 最终排名（前 5 名 + 每位玩家自己的名次/完成数/用时）
function blueprint/rank/display_over

# 小游戏派对积分：按最终名次发放（前 5 名依次 5/4/3/2/1，并列同名次）
execute as @a[team=blueprint,tag=play.total,scores={blueprint.rank=1}] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=blueprint,tag=play.total,scores={blueprint.rank=2}] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=blueprint,tag=play.total,scores={blueprint.rank=3}] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=blueprint,tag=play.total,scores={blueprint.rank=4}] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=blueprint,tag=play.total,scores={blueprint.rank=5}] run function minecraft:small_games/total/win_score {score:1}
title @a[team=blueprint] title {"text":"游戏结束!","color":"gold"}
title @a[team=blueprint] subtitle {"text":"蓝图筑造","color":"gold"}
tellraw @a[team=blueprint] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:blueprint/over/tp 5s replace
