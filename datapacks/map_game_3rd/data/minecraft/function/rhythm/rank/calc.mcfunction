##
## 节奏回响：对全部玩家档案（含离线/离场）计算竞争名次并写回 players[i].rank
## 规则：通关者按 time 升序（用时相同并列）排在未通关者前；未通关按 reached 降序（同轮并列）
## 竞争排名：1,2,2,4；同时在 storage rhythm:temp order 生成按名次排序的档案下标列表
##
execute unless score rhythm.state state matches 100 run return 0

# 先同步在线参与者当前成绩
execute as @a[team=rhythm,scores={rhythm.idx=0..}] run function minecraft:rhythm/state/entry_snapshot

# 初始化遍历与顺序表，清空所有档案名次
data modify storage rhythm:temp order set value []
scoreboard players operation rhythm.rank.n board = rhythm.pcount board
scoreboard players set rhythm.rank.i board 0
function minecraft:rhythm/rank/clear_loop

# 从名次 1 开始逐组分配名次
scoreboard players set rhythm.rank.pos board 1
scoreboard players operation rhythm.rank.left board = rhythm.rank.n board
function minecraft:rhythm/rank/step
