##
## 记忆配对：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score memory.state state matches 100 run return 0
scoreboard players set memory.state state 0
schedule clear minecraft:memory/over/tp

function minecraft:memory/cleanup/world
function minecraft:memory/reset_board
execute in minecraft:overworld run forceload remove -458 232 -446 251

# 先清理仍在记忆配对队伍里的玩家状态（含本场参与者；不触碰已被移入 play.total 的玩家）
function minecraft:memory/cleanup/players
# 结束删除本游戏临时计分项
scoreboard objectives remove memory.sel
scoreboard objectives remove memory.cd

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[team=memory,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家回到本游戏等候区
execute as @a[team=memory,gamemode=!creative] run function minecraft:memory/join
team modify memory friendlyFire false
team modify memory collisionRule never
