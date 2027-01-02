##
## 洞洞墙：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score hole.state state matches 100 run return 0
scoreboard players set hole.state state 0
schedule clear minecraft:hole/over/tp

function minecraft:hole/cleanup/world
function minecraft:hole/reset_board
execute in minecraft:overworld run forceload remove -735 251 -717 288

# 先清理仍在洞洞墙队伍里的玩家状态（不触碰已被移入 play.total 的玩家）
function minecraft:hole/cleanup/players

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[team=hole,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家回到本游戏等候区
execute as @a[team=hole,gamemode=!creative] run function minecraft:hole/join
team modify hole friendlyFire false
team modify hole collisionRule never
