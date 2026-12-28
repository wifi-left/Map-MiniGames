##
## 抢尾巴：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score tail_tag.state state matches 100 run return 0
scoreboard players set tail_tag.state state 0
schedule clear minecraft:tail_tag/over/tp

function minecraft:tail_tag/cleanup/world
function minecraft:tail_tag/reset_board
execute in minecraft:overworld run forceload remove 1 -340 53 -288

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[tag=tail_tag.play,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 清理所有玩家本模块状态（含已移至派对队伍的玩家）
function minecraft:tail_tag/cleanup/players

# 非派对玩家回到本游戏等候区
execute as @a[team=tail_tag,gamemode=!creative] run function minecraft:tail_tag/join
team modify tail_tag friendlyFire false
team modify tail_tag collisionRule never
