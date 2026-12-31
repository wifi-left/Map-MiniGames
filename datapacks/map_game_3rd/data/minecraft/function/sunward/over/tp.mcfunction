##
## 阳光守卫战：5 秒后回到等候大厅 / 触发小游戏派对下一局并彻底清理
##
execute unless score sunward.state state matches 100 run return 0
scoreboard players set sunward.state state 0
bossbar set minecraft:sunward players
schedule clear minecraft:sunward/over/tp
schedule clear minecraft:sunward/round/after_end

function minecraft:sunward/cleanup/world
tag @a[team=sunward] add sunward.play
# 小游戏派对：触发下一局（会把派对玩家移回 play.total 队伍）
execute if entity @a[tag=sunward.play,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 清理所有本游戏玩家状态（含已移至派对队伍的玩家）
execute as @a[tag=sunward.play] run function minecraft:sunward/cleanup/players
scoreboard players set sunward.round board 0
scoreboard players set sunward.time board 0
scoreboard players set sunward.zcount board 0
scoreboard players set sunward.winner board 0
execute in minecraft:overworld run forceload remove -677 31 -619 141

# 非派对玩家回到本游戏等候区
execute as @a[team=sunward,gamemode=!creative] run function minecraft:sunward/join
