##
## 节日游戏：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score festival.state state matches 100 run return 0
scoreboard players set festival.state state 0
schedule clear minecraft:festival/over/tp

function minecraft:festival/cleanup/world
function minecraft:festival/reset_board
execute in minecraft:overworld run forceload remove 1 -401 53 -349

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[tag=festival.play,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 清理所有玩家本模块状态（含已移至派对队伍的玩家）
function minecraft:festival/cleanup/players

# 非派对玩家回到本游戏等候区
execute as @a[team=festival,gamemode=!creative] run function minecraft:festival/join
team modify festival friendlyFire false
team modify festival collisionRule never
