##
## 工坊大师：整场最终结算（清场、归档、排名展示，5 秒后返回大厅/派对下一局）
##
execute if score workshop.state state matches 100 run return 0
scoreboard players set workshop.state state 100
schedule clear minecraft:workshop/over/tp

# 若强制结算时仍有波次玩家：归档并清物品
execute as @a[tag=workshop.wave] run function workshop/over/archive_wave

# 所有档案标记为不在场（含此前已离场/掉线的档案）
execute in minecraft:overworld as @e[tag=workshop.archive] run scoreboard players set @s workshop.active 0

# 清理全部 16 间工坊并重置展示实体
function workshop/station/reset_all
function workshop/display/spawn_all

# 同步在线已上场玩家档案（离线/离场档案保留此前成绩）
execute as @a[tag=workshop.played] run function workshop/archive/sync_self

# 所有在场玩家转为旁观并移动到旁观矩阵中心
tag @a remove workshop.wave
tag @a remove workshop.queued
scoreboard players reset @a workshop.slot
scoreboard players reset @a workshop.q
scoreboard players reset @a workshop.cd
gamemode spectator @a[team=workshop,gamemode=adventure]
execute in minecraft:overworld run tp @a[team=workshop] -578.5 -30 448.5 0 45

# 最终排名（前 5 名 + 每位玩家自己的名次/完成数/用时）
function workshop/rank/display_over

# 小游戏派对积分：按最终名次发放（前 5 名依次 5/4/3/2/1，并列同名次）
execute as @a[tag=workshop.played,tag=play.total,scores={workshop.rank=1}] run function minecraft:small_games/total/win_score {score:5}
execute as @a[tag=workshop.played,tag=play.total,scores={workshop.rank=2}] run function minecraft:small_games/total/win_score {score:4}
execute as @a[tag=workshop.played,tag=play.total,scores={workshop.rank=3}] run function minecraft:small_games/total/win_score {score:3}
execute as @a[tag=workshop.played,tag=play.total,scores={workshop.rank=4}] run function minecraft:small_games/total/win_score {score:2}
execute as @a[tag=workshop.played,tag=play.total,scores={workshop.rank=5}] run function minecraft:small_games/total/win_score {score:1}
title @a[team=workshop] title {"text":"游戏结束!","color":"gold"}
title @a[team=workshop] subtitle {"text":"工坊大师","color":"gold"}
tellraw @a[team=workshop] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:workshop/over/tp 5s replace
