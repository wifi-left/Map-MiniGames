##
## 节奏回响：5 秒后回到等候大厅 / 触发小游戏派对下一局
##
execute unless score rhythm.state state matches 100 run return 0
scoreboard players set rhythm.state state 0
schedule clear minecraft:rhythm/over/tp

# 清理掉落物与本游戏物品（仍在 rhythm 队伍的玩家；已移至派对队伍者由派对流程清理）
function minecraft:rhythm/item/kill_drops
function minecraft:rhythm/item/clear_all
execute as @a[team=rhythm,scores={rhythm.idx=0..}] run function minecraft:rhythm/item/clear_self

# 小游戏派对：触发下一局（会把 play.total 成员移回 play.total 队伍）
execute if entity @a[team=rhythm,scores={rhythm.idx=0..},tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家与旁观者回到本游戏等候区
execute as @a[team=rhythm,gamemode=!creative] run function minecraft:rhythm/join

# 清理仍在 rhythm 队伍的玩家本模块标签、计分项，以及共享档案与序列
tag @a[team=rhythm] remove rhythm.alive
tag @a[team=rhythm] remove rhythm.out
tag @a[team=rhythm] remove rhythm.failed
tag @a[team=rhythm] remove rhythm.finished
tag @a[team=rhythm] remove rhythm.passed
tag @a[team=rhythm] remove rhythm.ranked
tag @a[team=rhythm] remove rhythm.rank.new
tag @a[team=rhythm] remove rhythm.ordered
scoreboard players reset @a[team=rhythm] rhythm.reached
scoreboard players reset @a[team=rhythm] rhythm.progress
scoreboard players reset @a[team=rhythm] rhythm.expect
scoreboard players reset @a[team=rhythm] rhythm.finish
scoreboard players reset @a[team=rhythm] rhythm.rank
scoreboard players reset @a[team=rhythm] rhythm.idx
data modify storage rhythm:state players set value []
data modify storage rhythm:state seq set value []
function minecraft:rhythm/clean_temp

# 重置共享板值，保证可再次点击告示牌开始新一场（保留 rhythm.cfg.* 配置）
function minecraft:rhythm/reset_board
team modify rhythm friendlyFire false
team modify rhythm collisionRule never
execute in minecraft:overworld run forceload remove -456 332 -448 345
