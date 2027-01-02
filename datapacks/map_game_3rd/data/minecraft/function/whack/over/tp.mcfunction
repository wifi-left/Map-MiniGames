##
## 打地鼠：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score whack.state state matches 100 run return 0
scoreboard players set whack.state state 0
schedule clear minecraft:whack/over/tp

function minecraft:whack/cleanup/world
function minecraft:whack/reset_board
execute in minecraft:overworld run forceload remove -471 185 -433 223

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[team=whack,scores={whack.cd=0..},tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 清理仍在 whack 队伍中的玩家本模块状态（已移至派对队伍的玩家由派对流程清理）
function minecraft:whack/cleanup/players
# 结束删除本游戏临时计分项
scoreboard objectives remove whack.cd

# 非派对玩家回到本游戏等候区
execute as @a[team=whack,gamemode=!creative] run function minecraft:whack/join
team modify whack friendlyFire false
team modify whack collisionRule never
