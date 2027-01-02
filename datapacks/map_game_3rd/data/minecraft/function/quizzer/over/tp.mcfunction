##
## 方块问答王：5 秒后回到等候大厅 / 触发小游戏派对下一局
##
execute unless score quizzer.state state matches 100 run return 0
scoreboard players set quizzer.state state 0

# 小游戏派对：触发下一局（会把 play.total 成员移回 play.total 队伍）
execute if entity @a[team=quizzer,scores={quizzer.idx=0..},tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家与旁观者回到本游戏等候区
execute as @a[team=quizzer,gamemode=!creative] run function minecraft:quizzer/join

# 清理仍在 quizzer 队伍中的玩家本模块状态、展示、档案与共享板值（已移至派对队伍的玩家由派对流程清理）
function minecraft:quizzer/cleanup/all
