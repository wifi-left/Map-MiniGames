##
## 记忆配对：开始生成一轮牌面——清空旧数据并从物品池随机选 8 个不重复物品
##
data modify storage memory:round items set value []
data remove storage memory:round cur
scoreboard players set memory.pick.1 board 0
scoreboard players set memory.pick.2 board 0
scoreboard players set memory.pick.3 board 0
scoreboard players set memory.pick.4 board 0
scoreboard players set memory.pick.5 board 0
scoreboard players set memory.pick.6 board 0
scoreboard players set memory.pick.7 board 0
scoreboard players set memory.pick.8 board 0
scoreboard players set memory.cnt.1 board 0
scoreboard players set memory.cnt.2 board 0
scoreboard players set memory.cnt.3 board 0
scoreboard players set memory.cnt.4 board 0
scoreboard players set memory.cnt.5 board 0
scoreboard players set memory.cnt.6 board 0
scoreboard players set memory.cnt.7 board 0
scoreboard players set memory.cnt.8 board 0
scoreboard players set memory.gen.idx board 1
function minecraft:memory/gen/pick
