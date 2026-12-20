##
## 兽圈争霸：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score ranch.state state matches 100 run return 0
scoreboard players set ranch.state state 0
schedule clear minecraft:ranch/over/tp
function minecraft:ranch/cleanup/all_entities
execute in minecraft:overworld run forceload remove -575 529 -502 633

## 小游戏派对：触发下一局（会把 play.total 成员移回 play.total 队伍）
execute if entity @a[tag=ranch.play,tag=play.total] run function minecraft:small_games/total/next_game_trigger

## 非派对玩家与旁观者回到本游戏等候区
execute as @a[team=ranch,gamemode=!creative] run function minecraft:ranch/join
execute as @a[team=ranch.red,gamemode=!creative] run function minecraft:ranch/join
execute as @a[team=ranch.blue,gamemode=!creative] run function minecraft:ranch/join

## 清理所有玩家本模块标签、计分项与武器（含已移至派对队伍的玩家）
function minecraft:ranch/cleanup/players

## 重置共享运行时板值（保留配置与告示牌设置）
scoreboard players set ranch.time board 0
scoreboard players set ranch.phase board 0
scoreboard players set ranch.captured.red board 0
scoreboard players set ranch.captured.blue board 0
scoreboard players set ranch.alive.red board 0
scoreboard players set ranch.alive.blue board 0
scoreboard players set ranch.spawn.t board 0
scoreboard players set ranch.provoke.t board 0
scoreboard players set ranch.player_count board 0
scoreboard players set ranch.win.red board 0
scoreboard players set ranch.win.blue board 0
scoreboard players set ranch.win.draw board 0
team modify ranch friendlyFire false
team modify ranch collisionRule never
team modify ranch.red friendlyFire false
team modify ranch.red collisionRule never
team modify ranch.blue friendlyFire false
team modify ranch.blue collisionRule never
