##
## 节奏回响：清理上一场残留并初始化本场
##
schedule clear minecraft:rhythm/over/tp

# 清理场上掉落物与本游戏物品
function minecraft:rhythm/item/kill_drops
function minecraft:rhythm/item/clear_team

# 清理玩家本模块临时标签与计分（保留 start 打上的 rhythm.play）
tag @a remove rhythm.alive
tag @a remove rhythm.out
tag @a remove rhythm.failed
tag @a remove rhythm.finished
tag @a remove rhythm.passed
tag @a remove rhythm.ranked
tag @a remove rhythm.rank.new
tag @a remove rhythm.ordered
scoreboard players reset @a rhythm.reached
scoreboard players reset @a rhythm.progress
scoreboard players reset @a rhythm.expect
scoreboard players reset @a rhythm.finish
scoreboard players reset @a rhythm.rank
scoreboard players reset @a rhythm.idx

# 清理共享数据与临时存储
data modify storage rhythm:state players set value []
data modify storage rhythm:state seq set value []
function minecraft:rhythm/clean_temp
function minecraft:rhythm/reset_board

function minecraft:rhythm/resetover
