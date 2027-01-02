##
## 幽匿潜行：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score sculk.state state matches 100 run return 0
scoreboard players set sculk.state state 0
schedule clear minecraft:sculk/over/tp

# 再兜底清理一次场地并重置运行时共享计分
function minecraft:sculk/cleanup/world
function minecraft:sculk/shrieker/reset
function minecraft:sculk/reset_board

# 取消强制加载（x -410..-325、z 186..337）
execute in minecraft:overworld run forceload remove -410 186 -325 337

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[team=sculk,scores={sculk.gems=0..},tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 清理所有玩家本模块状态（含已移至派对队伍的玩家）
function minecraft:sculk/cleanup/players

# 非派对玩家回到本游戏等候区
execute as @a[team=sculk,gamemode=!creative] run function minecraft:sculk/join
team modify sculk friendlyFire false
team modify sculk collisionRule never
