##
## 节奏回响：清理上一场残留并初始化本场
##
schedule clear minecraft:rhythm/over/tp

# 清理场上掉落物与本游戏物品
function minecraft:rhythm/item/kill_drops
function minecraft:rhythm/item/clear_team

# 清理本环节奏回响队伍成员的本模块临时标签与计分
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

# 清理共享数据与临时存储
data modify storage rhythm:state players set value []
data modify storage rhythm:state seq set value []
function minecraft:rhythm/clean_temp
function minecraft:rhythm/reset_board
