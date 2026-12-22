# 蹴鞠：开局初始化（由 ballgame/start 在 type=3 时调用）
function minecraft:ballgame/cuju/cleanup/all
# 蹴鞠允许队内友伤/击退
team modify ballgame friendlyFire true
execute in overworld run forceload add 971 -225 999 -121
# 标记本局参赛者
tag @a[team=ballgame,gamemode=adventure] add cuju.player
# 召唤六只固定球门铁傀儡
function minecraft:ballgame/cuju/goals/summon
# 重置比分、计时与球权状态
scoreboard players set ball.score.a board 0
scoreboard players set ball.score.b board 0
scoreboard players set ball.time board 0
scoreboard players set cuju.countdown board 6
scoreboard players set cuju.tackle board 0
scoreboard players set cuju.lastteam board 0
scoreboard players set ballgame.state state 3
# 回各自出生点准备
function minecraft:ballgame/cuju/teleport_spawns
# 发放队伍衣服（队伍A蓝、队伍B红）
execute as @a[team=ballgame,gamemode=adventure,tag=cuju.player] run function minecraft:ballgame/actions/football/give_team_clothes
# 准备倒计时期间旁观，开始后恢复冒险
gamemode spectator @a[team=ballgame,tag=cuju.player,gamemode=!creative]
# 规则提示
tellraw @a[team=ballgame] ["\n\u00a76\u00a7l蹴鞠：\n\u00a7a触碰场上的自由球即可获得持弓与箭。\n\u00a7d射箭命中任意玩家＝传球；箭落地会变成新的自由球；射中对方三只铁傀儡球门得 1 分。\n\u00a7d空手左键可击退，队友可以帮忙加速；敌方连续左键命中持球者 3 次可抢断。\n\u00a7c持弓时左键攻击会掉球！\n"]
title @a[team=ballgame] title ["\u00a76蹴鞠"]
title @a[team=ballgame] subtitle ["\u00a7e比赛将在\u00a7c5s\u00a7e后开始"]