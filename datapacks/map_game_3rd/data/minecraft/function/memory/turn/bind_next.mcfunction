##
## 记忆配对：选择下一位可上场玩家（在线、仍有剩余轮数、本轮循环未出场；无则重置循环再选）
## 结果写入 memory.turn.ok（1 成功 / 0 无可上场玩家）
##
tag @a[team=memory] remove memory.current
scoreboard players set memory.turn.ok board 0

# 优先从仍有剩余轮数且本轮循环未出场的在线参与者中随机选一位
execute as @a[team=memory,tag=memory.hasleft,tag=!memory.cycle,sort=random,limit=1] run tag @s add memory.current
# 本轮所有人都已出场过：清空循环标记后重新选择
execute unless entity @a[team=memory,tag=memory.current] run tag @a[team=memory] remove memory.cycle
execute unless entity @a[team=memory,tag=memory.current] as @a[team=memory,tag=memory.hasleft,tag=!memory.cycle,sort=random,limit=1] run tag @s add memory.current
execute unless entity @a[team=memory,tag=memory.current] run return 0

tag @a[team=memory,tag=memory.current] add memory.cycle
scoreboard players set memory.turn.ok board 1

# 全员旁观并在玩家位置集合，仅当前玩家恢复冒险模式
execute in minecraft:overworld run gamemode spectator @a[team=memory]
execute in minecraft:overworld run tp @a[team=memory] -452 -61 232 0 0
gamemode adventure @a[team=memory,tag=memory.current]
execute as @a[team=memory,tag=memory.current] run function player:full_health
scoreboard players set @a[team=memory] memory.sel 0
scoreboard players set @a[team=memory] memory.cd 0
