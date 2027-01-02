##
## 采蜜大作战：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score finder.state state matches 100 run return 0
scoreboard players set finder.state state 0
schedule clear minecraft:finder/collect/over/tp

function minecraft:finder/collect/cleanup/world
function minecraft:finder/collect/nodes/reset_all
function minecraft:finder/collect/reset_board
execute in minecraft:overworld run forceload remove 148 519 20 661

# 清理仍在本游戏队伍中的玩家状态（已移至 play.total 队伍者不在 team=finder，不会受影响）
function minecraft:finder/collect/cleanup/players

# 小游戏派对：触发下一局（会把派对玩家移回 play.total 队伍）
execute if entity @a[team=finder,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家回到本游戏等候区（沿用 finder 入口）
execute as @a[team=finder,gamemode=!creative] run function minecraft:finder/join
team modify finder friendlyFire false
