
##
## 方块扫雷：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score sweeper.state state matches 100 run return 0
scoreboard players set sweeper.state state 0
schedule clear minecraft:sweeper/over/tp

# 小游戏派对：触发下一局
execute if entity @a[team=sweeper,scores={sweeper.idx=0..},tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家回本游戏等候区
execute as @a[team=sweeper,gamemode=!creative] run function minecraft:sweeper/join

# 彻底清理
function minecraft:sweeper/cleanup/cleanup_all
