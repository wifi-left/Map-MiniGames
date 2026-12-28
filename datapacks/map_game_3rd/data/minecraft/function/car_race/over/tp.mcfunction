##
## 赛车：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score car.state state matches 100 run return 0
scoreboard players set car.state state 0
schedule clear minecraft:car_race/over/tp

function minecraft:car_race/cleanup/world
function minecraft:car_race/reset_board
execute in parkourworld run forceload remove 514 -236 769 19
execute in parkourworld run forceload remove 637 -113 646 -104
execute in parkourworld run forceload remove 683 -92 685 -86
execute in parkourworld run forceload remove 558 -144 568 -142
execute in parkourworld run forceload remove 593 -61 599 -55
execute in parkourworld run forceload remove 631 -177 631 -169
execute in parkourworld run forceload remove 609 -111 611 -111
execute in parkourworld run forceload remove 618 -59 624 -59
execute in parkourworld run forceload remove 652 -30 652 -24

# 清理所有玩家本模块状态（在触发派对下一局前清理，此时玩家仍在 team=car.play 内）
function minecraft:car_race/cleanup/players

# 小游戏派对：触发下一局（会把派对玩家移回 play.total 队伍）
execute if entity @a[team=car.play,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家回到本游戏等候区
execute as @a[team=car.play,gamemode=!creative] run function minecraft:car_race/join
team modify car.play friendlyFire false
team modify car.play collisionRule never
