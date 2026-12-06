##
## 密室杀手：小游戏派对计分
## 杀手：获胜 3 + 存活 1 = 4（获胜但阵亡 3；时间到只拿存活 1）
## 平民：获胜 2 + 存活 1 + 关键击杀（击杀过杀手）1 = 4
## 在 over.mcfunction 里、转旁观之前调用；基础分已由 over/killer、over/runner 设好
##
# 最终存活 +1（双方相同）
scoreboard players add @a[team=play.killer,gamemode=adventure] killer.points 1
# 关键击杀 +1（平民/侦探用枪击杀过杀手；只有非杀手能拿到）
scoreboard players add @a[team=play.killer,tag=killer.keykill] killer.points 1
# 按总分一次性发放（0 分不播报，每人每局只播报一次）
execute as @a[team=play.killer,tag=play.total,scores={killer.points=4..}] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=play.killer,tag=play.total,scores={killer.points=3}] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=play.killer,tag=play.total,scores={killer.points=2}] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=play.killer,tag=play.total,scores={killer.points=1}] run function minecraft:small_games/total/win_score {score:1}
