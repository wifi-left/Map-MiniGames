##
## 记忆配对：当前玩家回合结束（全部配对 / 限时到 / 当前玩家离场）
## 扣减当前玩家剩余轮数 -> 解除当前玩家身份 -> 绑定下一位并进入过渡；无人可上场则整场结算
##
execute unless score memory.state state matches 4..5 run return 0

# 播报本回合结束（当前玩家在线时）
execute as @a[team=memory,tag=memory.current] run tellraw @a[team=memory] [{"selector":"@s"},"§e 的回合结束！累计总分 ",{"score":{"name":"@s","objective":"number"},"color":"gold"},"§e 分。"]

# 扣减当前玩家剩余轮数（按 .1 -> 完成、.2 -> .1、.3 -> .2 升序处理，避免同 tick 连锁）
execute as @a[team=memory,tag=memory.current,tag=memory.left.1] run tag @s remove memory.hasleft
execute as @a[team=memory,tag=memory.current,tag=memory.left.1] run tag @s remove memory.left.1
execute as @a[team=memory,tag=memory.current,tag=memory.left.2] run tag @s add memory.left.1
execute as @a[team=memory,tag=memory.current,tag=memory.left.2] run tag @s remove memory.left.2
execute as @a[team=memory,tag=memory.current,tag=memory.left.3] run tag @s add memory.left.2
execute as @a[team=memory,tag=memory.current,tag=memory.left.3] run tag @s remove memory.left.3

tag @a[team=memory] remove memory.current
# 当前玩家行动结束：仍有剩余轮数的在线参与者时公告当前前 3 名
execute if entity @a[team=memory,tag=memory.hasleft] run function minecraft:memory/show_rank
return run function minecraft:memory/turn/next_turn
