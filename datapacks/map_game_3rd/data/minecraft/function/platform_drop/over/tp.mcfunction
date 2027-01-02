##
## 掉落：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score platform_drop.state state matches 100 run return 0
scoreboard players set platform_drop.state state 0
schedule clear minecraft:platform_drop/over/tp

function minecraft:platform_drop/cleanup/world
function minecraft:platform_drop/reset_board
execute in minecraft:overworld run forceload remove -383 349 -351 381

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[team=platform_drop,scores={platform_drop.color=1..16},tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 清理仍在队伍中的玩家本模块状态（已移至派对队伍的玩家由派对流程清理）
function minecraft:platform_drop/cleanup/players
scoreboard players set platform_drop.next_color board 1

# 非派对玩家回到本游戏等候区
execute as @a[team=platform_drop,gamemode=!creative] run function minecraft:platform_drop/join
team modify platform_drop friendlyFire false
team modify platform_drop collisionRule never
