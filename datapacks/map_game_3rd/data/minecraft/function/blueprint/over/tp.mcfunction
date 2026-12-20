##
## 蓝图筑造：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score blueprint.state state matches 100 run return 0
scoreboard players set blueprint.state state 0
schedule clear minecraft:blueprint/over/tp

# 彻底清理场地、玩家本游戏物品、档案与玩家状态（此时 forceload 仍在，档案 marker 正常清理）
function blueprint/station/clear_all
function blueprint/item/kill_drops
function blueprint/cleanup/all

# 取消强制加载（x -693..-562、z 301..388）
execute in minecraft:overworld run forceload remove -693 301 -562 388

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[team=blueprint,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家回到本游戏等候大厅
execute as @a[team=blueprint,gamemode=!creative] run function blueprint/join
