##
## 工坊大师：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score workshop.state state matches 100 run return 0
scoreboard players set workshop.state state 0
schedule clear minecraft:workshop/over/tp

# 彻底清理场地、展示实体、档案与玩家状态（此时 forceload 仍在，锚点正常清理）
function workshop/station/reset_all
function workshop/display/kill_all
function workshop/cleanup/all

# 取消强制加载（x -622..-535、z 405..492）
execute in minecraft:overworld run forceload remove -622 405 -535 492

# 小游戏派对：触发下一局（会把 party 玩家移回 play.total 队伍）
execute if entity @a[team=workshop,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家回到本游戏等候大厅
execute as @a[team=workshop,gamemode=!creative] run function workshop/join
