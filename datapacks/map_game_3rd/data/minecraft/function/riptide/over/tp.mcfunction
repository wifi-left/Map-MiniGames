##
## 激流回旋：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score riptide.state state matches 100 run return 0
scoreboard players set riptide.state state 0
schedule clear minecraft:riptide/over/tp

function minecraft:riptide/cleanup/world
function minecraft:riptide/reset_board
execute in parkourworld run forceload remove 640 -1 643 9

# 清理所有玩家本模块状态（在触发派对下一局前清理，此时玩家仍在 team=riptide 内）
function minecraft:riptide/cleanup/players

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[team=riptide,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家回到本游戏等候区
execute as @a[team=riptide,gamemode=!creative] run function minecraft:riptide/join
team modify riptide friendlyFire false
team modify riptide collisionRule never
